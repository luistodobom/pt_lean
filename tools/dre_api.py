#!/usr/bin/env python3
"""Download consolidated Portuguese legislation from the Diário da República.

The catalog is the official sitemap named in
https://diariodarepublica.pt/dr/robots.txt. Each diploma's current text comes
from the same JSON calls the consolidated-legislation page makes. A few
diplomas are fetched at once, with requests spaced a quarter of a second apart.

Examples:
  python scrape.py catalog
  python scrape.py fetch --limit 2
  python scrape.py fetch --url https://diariodarepublica.pt/dr/legislacao-consolidada/lei/7-2009-602073
"""

from __future__ import annotations

import argparse
import http.cookiejar
import json
import queue
import re
import sys
import threading
import time
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from html.parser import HTMLParser
from pathlib import Path

BASE = "https://diariodarepublica.pt/dr"
SITEMAP = "https://files.diariodarepublica.pt/sitemap/legislacao-consolidada-sitemap-1.xml"
USER_AGENT = "dr-consolidada/0.1 (public legislation archive; 2 requests/second)"
ROOT = Path(__file__).resolve().parent
DATA = ROOT.parent / "data" / "dre_api"
CATALOG = DATA / "catalog.jsonl"

_CALL = re.compile(
    r'callDataAction\s*\(\s*"([^"]+)"\s*,\s*(?:"[0-9a-f-]{36}"\s*,\s*)?"([^"]+)"\s*,\s*"([^"]+)"'
)
_CSRF = re.compile(r'AnonymousCSRFToken\s*=\s*"([^"]+)"')
_LOC = re.compile(r"<loc>([^<]+)</loc>\s*<lastmod>([^<]*)</lastmod>")
_KEY = re.compile(r"/legislacao-consolidada/([^/]+)/(\d{4})-(\d+)/?$")

_EMPTY_SEARCH = {
    "tipoConteudo": {"List": [], "EmptyListItem": ""},
    "serie": {"List": [], "EmptyListItem": ""},
    "numero": "",
    "ano": "0",
    "suplemento": "0",
    "dataPublicacao": "",
    "dataPublicacaoDe": "1900-01-01",
    "dataPublicacaoAte": "1900-01-01",
    "parte": "",
    "apendice": "",
    "fasciculo": "",
    "tipo": {"List": [], "EmptyListItem": ""},
    "emissor": {"List": [], "EmptyListItem": ""},
    "texto": "",
    "sumario": "",
    "entidadeProponente": {"List": [], "EmptyListItem": ""},
    "numeroDR": "",
    "paginaInicial": "0",
    "paginaFinal": "0",
    "dataAssinatura": "",
    "dataDistribuicao": "",
    "entidadePrincipal": {"List": [], "EmptyListItem": ""},
    "entidadeEmitente": {"List": [], "EmptyListItem": ""},
    "docType": "",
    "proferido": "",
    "processo": "",
    "assunto": "",
    "recorrente": "",
    "recorrido": "",
    "relator": "",
    "empresa": "",
    "concelho": "",
    "nif": "",
    "anuncio": "",
    "numeroDoc": "",
    "DataAssinaturaDe": "1900-01-01",
    "DataAssinaturaAte": "1900-01-01",
    "DataDistribuicaoDe": "1900-01-01",
    "DataDistribuicaoAte": "1900-01-01",
    "semestre": "",
    "IsLegConsolidadaSelected": False,
    "IsFromData": False,
    "DescritorList": {"List": [], "EmptyListItem": ""},
}


class TextExtractor(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._parts: list[str] = []

    def handle_data(self, data: str) -> None:
        self._parts.append(data)

    def text(self) -> str:
        return re.sub(r"[ \t]+\n", "\n", re.sub(r"\n{3,}", "\n\n", "".join(self._parts))).strip()


def html_to_text(value: str) -> str:
    parser = TextExtractor()
    parser.feed(value or "")
    parser.close()
    return parser.text()


class DREError(RuntimeError):
    pass


class Unpublished(DREError):
    """DRE lists the diploma in its sitemap but serves no consolidation for it (IsPublished = false,
    diploma id 0, no fragments). Its own site shows "A página não se encontra disponível" for the URL.
    Nothing can be fetched until DRE publishes it, so it is recorded and re-checked on later runs."""


class RateLimiter:
    """Spaces request starts across every worker that shares it."""

    def __init__(self, pace: float) -> None:
        self.pace = pace
        self._lock = threading.Lock()
        self._next = 0.0

    def wait(self) -> None:
        with self._lock:
            now = time.monotonic()
            slot = max(now, self._next)
            self._next = slot + self.pace
            delay = slot - now
        if delay > 0:
            time.sleep(delay)


class Client:
    def __init__(self, pace: float = 0.25, limiter: RateLimiter | None = None) -> None:
        self.limiter = limiter or RateLimiter(pace)
        self.jar = http.cookiejar.CookieJar()
        self.opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(self.jar))
        self.csrf = ""
        self.module_version = ""
        self.actions: dict[str, tuple[str, str]] = {}

    def spawn(self) -> Client:
        """Another session with the same tokens, cookies, and rate limit."""
        child = Client(limiter=self.limiter)
        child.csrf = self.csrf
        child.module_version = self.module_version
        child.actions = dict(self.actions)
        for cookie in self.jar:
            child.jar.set_cookie(cookie)
        return child

    def _wait(self) -> None:
        self.limiter.wait()

    def _request(self, url: str, data: bytes | None = None, headers: dict | None = None) -> tuple[str, str]:
        self._wait()
        req = urllib.request.Request(url, data=data, headers={"User-Agent": USER_AGENT, **(headers or {})})
        try:
            with self.opener.open(req, timeout=120) as response:
                body = response.read()
                charset = response.headers.get_content_charset() or "utf-8"
                content_type = response.headers.get("Content-Type", "")
        except urllib.error.HTTPError as exc:
            detail = exc.read()[:300]
            raise DREError(f"HTTP {exc.code} for {url}: {detail!r}") from exc
        return body.decode(charset, "replace"), content_type

    def handshake(self) -> None:
        script, _ = self._request(f"{BASE}/scripts/OutSystems.js")
        match = _CSRF.search(script)
        if not match:
            raise DREError("CSRF token not found in OutSystems.js")
        self.csrf = match.group(1)
        version_body, _ = self._request(f"{BASE}/moduleservices/moduleversioninfo")
        version = json.loads(version_body)
        if isinstance(version, list):
            version = version[0]
        self.module_version = version.get("versionToken", "")
        if not self.module_version:
            raise DREError(f"No versionToken in moduleversioninfo: {version!r}")
        screen, _ = self._request(f"{BASE}/scripts/dr.LegislacaoConsolidada.LegCons_Detalhe.mvc.js")
        self.actions = {name: (path, api) for name, path, api in _CALL.findall(screen)}
        needed = (
            "DataActionGetDiplomaFragByIdAndApplicationSetting",
            "DataActionGetData",
        )
        missing = [name for name in needed if name not in self.actions]
        if missing:
            raise DREError(f"Screen actions renamed. Missing {missing}. Found {sorted(self.actions)}")

    def call(self, action: str, variables: dict) -> dict:
        path, api_version = self.actions[action]
        body = json.dumps(
            {
                "versionInfo": {"moduleVersion": self.module_version, "apiVersion": api_version},
                "viewName": "LegislacaoConsolidada.LegCons_Detalhe",
                "screenData": {"variables": variables},
                "clientVariables": {},
            }
        ).encode()
        text, content_type = self._request(
            f"{BASE}/{path.lstrip('/')}",
            data=body,
            headers={"X-CSRFToken": self.csrf, "Content-Type": "application/json; charset=UTF-8"},
        )
        if "json" not in content_type:
            raise DREError(f"{action} returned {content_type}: {text[:200]!r}")
        payload = json.loads(text)
        if payload.get("exception"):
            info = payload["exception"]
            raise DREError(f"{action}: {info.get('message', info)}")
        return payload.get("data") or {}


def screen_vars(tipo: str, key: str, ano: int, legis_id: str, frag_id: str, when: str, header: dict | None) -> dict:
    return {
        "HasJurisprudenciaAssociadaVar": True,
        "DiplomaLegisId": legis_id,
        "IsRended": True,
        "ShowFragAlteracoes": False,
        "ShowFragDiferencas": False,
        "DiplomaFragId": frag_id,
        "DataSelecionada": when,
        "FragmentoVersaoId": "0",
        "ELI_HTML": "",
        "hasFragIdLink": False,
        "Ano": ano,
        "DataAux": when,
        "Mensagem": {"Texto": "", "IsActive": False, "AlertId": ""},
        "TituloComFragmento": "",
        "Description": "",
        "ShowRevogados": True,
        "LoadFiltro": False,
        "FragVersaoIndice": "0",
        "ShowZoom": False,
        "CurrentZoom": "1",
        "IsPageTracked": True,
        "FragmentoVersaoIdAux": "0",
        "IndexLinhaToScrollId": "",
        "IsShowConteudoRelacionado": True,
        "ShowZoomButtons": True,
        "TituloAux": "",
        "TipoConteudosBools": {
            "AcordaosSTA": False,
            "Atos1": False,
            "Atos2": False,
            "AtosSocietarios": False,
            "DGAP": False,
            "DGODOUT": False,
            "DiarioRepublica": False,
            "Jurisprudencia": False,
            "Legacor": False,
            "REGTRAB": False,
        },
        "EmissorVar": "",
        "PesquisaAvancada_Struct": _EMPTY_SEARCH,
        "IsPrint": False,
        "IsLoadingPDFConsolidacao": False,
        "Comes": "",
        "WithConteudoRevogado": True,
        "ModificanteFragId": "0",
        "IndiceList": {"List": [], "EmptyListItem": {}},
        "IsFiltrar": False,
        "WithAlteracoes": True,
        "SumarioAux": "",
        "Tipo": tipo,
        "_tipoInDataFetchStatus": 1,
        "Key": key,
        "_keyInDataFetchStatus": 1,
        "GetDiplomaFragByIdAndApplicationSetting": header or {},
    }


def parse_url(url: str) -> tuple[str, int, str]:
    match = _KEY.search(url)
    if not match:
        raise DREError(f"Unrecognised consolidated URL: {url}")
    return match.group(1), int(match.group(2)), match.group(3)


def load_catalog() -> list[dict]:
    if not CATALOG.exists():
        raise DREError(f"No catalog at {CATALOG}. Run: python scrape.py catalog")
    rows = []
    for line in CATALOG.read_text(encoding="utf-8").splitlines():
        if line.strip():
            rows.append(json.loads(line))
    return rows


def write_catalog() -> int:
    client = Client()
    xml, _ = client._request(SITEMAP)
    rows = []
    for url, lastmod in _LOC.findall(xml):
        try:
            tipo, ano, frag_id = parse_url(url)
        except DREError:
            continue
        rows.append({"url": url, "lastmod": lastmod, "tipo": tipo, "ano": ano, "frag_id": frag_id})
    rows.sort(key=lambda row: (row["lastmod"], row["url"]))
    DATA.mkdir(parents=True, exist_ok=True)
    with CATALOG.open("w", encoding="utf-8") as handle:
        for row in rows:
            handle.write(json.dumps(row, ensure_ascii=False) + "\n")
    return len(rows)


def fetch_diploma(client: Client, url: str, when: str) -> dict:
    tipo, ano, frag_id = parse_url(url)
    key = f"{ano}-{frag_id}"
    header = client.call(
        "DataActionGetDiplomaFragByIdAndApplicationSetting",
        screen_vars(tipo, key, ano, "0", frag_id, when, None),
    )
    detail = header.get("ConsolidadaConteudoDetalhe") or {}
    legis = (detail.get("DiplomaLegis") or {})
    frag = (detail.get("DiplomaFrag") or {})
    legis_id = str(legis.get("Id") or "")
    if not legis_id or legis_id == "0":
        if header.get("IsPublished") is False:
            raise Unpublished(f"DRE has not published the consolidation at {url}")
        raise DREError(f"No diploma id for {url}: {list(header)[:12]}")
    snapshot = client.call(
        "DataActionGetData",
        screen_vars(tipo, key, ano, legis_id, frag_id, when, header),
    )
    fragments = (snapshot.get("LegConsBase") or {}).get("List") or []
    pieces = []
    vigor = []
    for item in fragments:
        version = item.get("FragmentoVersao") or {}
        name = (item.get("ConsolidacaoFragmento") or {}).get("Name") or ""
        text = html_to_text(version.get("Texto") or "")
        if version.get("DataEntradaVigor"):
            vigor.append(version["DataEntradaVigor"][:10])
        if name or text:
            pieces.append(f"{name}\n{text}".strip() if name else text)
    title = frag.get("FormattedTitle") or frag.get("Titulo") or ""
    return {
        "url": url,
        "tipo": tipo,
        "ano": ano,
        "frag_id": frag_id,
        "legis_id": legis_id,
        "title": title,
        "eli": frag.get("ELI") or "",
        "as_of": when,
        "latest_vigor": max(vigor) if vigor else "",
        "n_fragments": len(fragments),
        "text": "\n\n".join(piece for piece in pieces if piece),
        "fragments": fragments,  # raw DRE fragment records (epigraphs, revoked flags, dates, HTML)
    }


def cmd_catalog(_: argparse.Namespace) -> None:
    count = write_catalog()
    print(f"Wrote {count} consolidated diplomas to {CATALOG}")


def diploma_path(url: str) -> Path:
    tipo, ano, frag_id = parse_url(url)
    safe = re.sub(r"[^a-z0-9-]+", "-", f"{tipo}-{ano}-{frag_id}")
    return DATA / "diplomas" / f"{safe}.json"


def save_record(record: dict) -> Path:
    path = diploma_path(record["url"])
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(record, ensure_ascii=False, indent=2), encoding="utf-8")
    return path


def cmd_fetch(args: argparse.Namespace) -> None:
    if args.url:
        targets = [{"url": args.url, "lastmod": ""}]
    else:
        catalog = load_catalog()
        catalog.sort(key=lambda row: row["lastmod"], reverse=True)
        targets = catalog if args.missing else catalog[: args.limit]
    if not targets:
        raise DREError("Nothing to fetch")
    pending = targets if args.force else [row for row in targets if not diploma_path(row["url"]).exists()]
    skipped = len(targets) - len(pending)
    if skipped:
        print(f"Skipping {skipped} already downloaded")
    if not pending:
        return
    client = Client(pace=args.pace)
    client.handshake()
    workers = max(1, min(args.workers, len(pending)))
    slots: queue.Queue[Client] = queue.Queue()
    slots.put(client)
    for _ in range(workers - 1):
        slots.put(client.spawn())

    def work(row: dict) -> dict:
        worker = slots.get()
        try:
            for attempt in range(args.retries + 1):
                try:
                    return fetch_diploma(worker, row["url"], args.as_of)
                except Unpublished:
                    raise
                except Exception:
                    # transient errors (timeouts, HTTP 5xx, expired CSRF): back off, refresh the session, retry
                    if attempt == args.retries:
                        raise
                    time.sleep(2.0 * 2 ** attempt)
                    try:
                        worker.handshake()
                    except Exception:
                        pass
        finally:
            slots.put(worker)

    failures = 0
    unpublished: list[dict] = []
    failed: list[dict] = []
    started = time.monotonic()
    with ThreadPoolExecutor(max_workers=workers) as pool:
        futures = {pool.submit(work, row): row for row in pending}
        for future in as_completed(futures):
            row = futures[future]
            try:
                record = future.result()
            except Unpublished as exc:
                unpublished.append({"url": row["url"], "lastmod": row.get("lastmod", ""), "checked": time.strftime("%Y-%m-%d")})
                print(f"unpublished {row['url']}: {exc}", file=sys.stderr)
                continue
            except Exception as exc:
                failures += 1
                failed.append({"url": row["url"], "lastmod": row.get("lastmod", ""), "error": str(exc)[:300]})
                print(f"failed {row['url']}: {exc}", file=sys.stderr)
                continue
            path = save_record(record)
            preview = re.sub(r"\s+", " ", record["text"])[:180]
            print(
                f"{record['title'] or record['url']}\n"
                f"  fragments={record['n_fragments']} chars={len(record['text'])} "
                f"latest_vigor={record['latest_vigor']} eli={record['eli']}\n"
                f"  {path}\n"
                f"  {preview}"
            )
    elapsed = time.monotonic() - started
    if not args.url:
        # what is still missing after this run, and why; rerun "fetch --missing" to re-check
        for name, rows in (("unpublished.jsonl", unpublished), ("failed.jsonl", failed)):
            path = DATA / name
            if rows:
                path.write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in sorted(rows, key=lambda r: r["url"])), encoding="utf-8")
            elif path.exists():
                path.unlink()
    print(f"Fetched {len(pending) - failures - len(unpublished)} in {elapsed:.1f}s with {workers} workers; "
          f"{len(unpublished)} not published by DRE; {failures} failed")
    if failures:
        raise DREError(f"{failures} diploma(s) failed")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("catalog", help="Save the official consolidated-legislation sitemap")
    fetch = sub.add_parser("fetch", help="Download consolidated text for catalog entries")
    fetch.add_argument("--limit", type=int, default=2)
    fetch.add_argument("--url", help="Fetch one consolidated URL instead of the catalog head")
    fetch.add_argument("--as-of", default="2100-01-01", help="Consolidation date sent to the server")
    fetch.add_argument("--pace", type=float, default=0.25, help="Minimum seconds between requests")
    fetch.add_argument("--workers", type=int, default=4, help="Diplomas fetched at the same time")
    fetch.add_argument("--force", action="store_true", help="Download again even if the file exists")
    fetch.add_argument("--missing", action="store_true", help="Every catalog entry not downloaded yet (ignores --limit)")
    fetch.add_argument("--retries", type=int, default=3, help="Retries per diploma for transient errors")
    args = parser.parse_args()
    try:
        {"catalog": cmd_catalog, "fetch": cmd_fetch}[args.command](args)
    except DREError as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
