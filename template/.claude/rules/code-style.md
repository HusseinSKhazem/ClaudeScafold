---
description: Universal code style — applies everywhere
---
# Code style
- Match the existing style of the file you're editing; consistency beats preference.
- Functions ≤ 40 lines; extract when logic branches twice on the same concern.
- Explicit names over comments. Comment only the "why", never the "what".
- No dead code, no commented-out blocks left behind.
- Errors: fail loud at boundaries, handle gracefully at edges. Never swallow exceptions silently.
