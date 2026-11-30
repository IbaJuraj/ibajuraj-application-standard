#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
python3 - "$ROOT" <<'PY_INNER'
from pathlib import Path
import json,sys
root=Path(sys.argv[1]); version=(root/'STANDARD_VERSION').read_text().strip(); m=json.loads((root/'standard.json').read_text())
tag='standard-v'+version
if not (m.get('version')==version and m.get('status')=='active' and m.get('candidate') is None and m.get('stableAuthority')==version and m.get('source',{}).get('releaseTag')==tag):
    print('FAIL – stable version/tag mismatch');sys.exit(1)
print('PASS – local stable Standard '+version+' (ruleCount='+str(m.get('ruleCount'))+')')
print('Stable tag target: '+tag)
PY_INNER
