"""Text helpers for DRE article texts: numbered paragraphs (n.º), alíneas and subalíneas."""
import re

NUM_LINE = re.compile(r"^(\d+)(?:(?:\.º)?\s*(?:[-–—.]|\))\s+|\.?\s*º\s*[-–—]?\s*(?=[A-ZÀ-Ú])|\s*[-–—]\s*(?=[A-ZÀ-Ú(]))")
LET_LINE = re.compile(r"^([a-z]{1,2})(?:\.\d+)?\)\s+")
ROMAN = {"i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii", "xviii", "xix", "xx"}
NEXT_ROMAN = {"i": "ii", "ii": "iii", "iii": "iv", "iv": "v", "v": "vi", "vi": "vii", "vii": "viii", "viii": "ix", "ix": "x",
              "x": "xi", "xi": "xii", "xii": "xiii", "xiii": "xiv", "xiv": "xv", "xv": "xvi", "xvi": "xvii"}


def subdivisions(text):
    subs, n, a, last_roman = [], None, None, None
    for line in strip_quoted(text).split("\n"):
        m = NUM_LINE.match(line)
        if m:
            n, a, last_roman = int(m.group(1)), None, None
            subs.append(f"n{n}")
            line = line[m.end():]
        m = LET_LINE.match(line)
        if m:
            x = m.group(1)
            is_roman = x in ROMAN and a is not None and (
                (x == "i" and last_roman is None and a != "h") or (last_roman is not None and NEXT_ROMAN.get(last_roman) == x))
            if is_roman:
                last_roman = x
                subs.append((f"n{n}/" if n else "") + f"{a}/{x}")
            else:
                a, last_roman = x, None
                subs.append((f"n{n}/" if n else "") + x)
    seen, out = set(), []
    for s in subs:
        if s not in seen:
            seen.add(s)
            out.append(s)
    return out


def strip_quoted(t):
    """Remove «…» spans (nested-safe, unbalanced tail removed)."""
    out, depth = [], 0
    for ch in t:
        if ch == "«":
            depth += 1
        elif ch == "»":
            depth = max(0, depth - 1)
        elif depth == 0:
            out.append(ch)
    return "".join(out)


