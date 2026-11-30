#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
python3 - <<'PY_INNER'
from pathlib import Path
import json, sys
r=Path('.')
errors=[]
version=(r/'STANDARD_VERSION').read_text().strip()
meta=json.loads((r/'standard.json').read_text())
cat=json.loads((r/'CONFORMANCE_CATALOG.json').read_text())

# standard.json / STANDARD_VERSION describe the proposed 1.9.1 patch promotion
# publication state on this isolated promotion branch; main remains unchanged.
if version!='1.9.1': errors.append('STANDARD_VERSION != 1.9.1')
if meta.get('version')!='1.9.1': errors.append('standard.json version != 1.9.1')
if meta.get('status')!='active': errors.append('standard.json status != active')
if meta.get('candidate') is not None: errors.append('standard.json candidate must be null')
if meta.get('stableAuthority')!='1.9.1': errors.append('stableAuthority != 1.9.1')
if meta.get('ruleCount')!=138: errors.append('stable ruleCount != 138')
if meta.get('source',{}).get('releaseTag')!='standard-v1.9.1': errors.append('stable releaseTag != standard-v1.9.1')

required=['IBAJURAJ_APPLICATION_STANDARD.md','DESIGN_TOKENS.md','REFERENCE_PATTERNS.md','TEST_MATRIX_1.9.1.md','RELEASE_CHECKLIST_1.9.1.md','MIGRATION_1.9.1.md','CONFORMANCE_CATALOG.json','STANDARD_CONFORMANCE_TEMPLATE.json','STANDARD_CONFORMANCE.schema.json','RELEASE_NOTES_1.9.1.md','RC1_INTEGRATION_GAP_AUDIT.md','RC2_STATIC_AUDIT.md']
for f in required:
    if not (r/f).is_file(): errors.append(f'missing {f}')
for k in ['testMatrix','releaseChecklist','migration','releaseNotes','integrationGapAudit']:
    p=meta.get('documents',{}).get(k)
    if not p or not (r/p).is_file(): errors.append(f'document pointer {k} invalid: {p}')

# Stable 1.9.1 is active here. A future candidate branch may keep this
# stable authority while adding a higher-version candidate catalog.
if cat.get('status')=='active':
    if cat.get('candidate') is not None:
        errors.append('active catalog candidate must be null')
    if cat.get('standardVersion') != version:
        errors.append('active catalog version must equal stable version')
elif cat.get('status')!='candidate':
    errors.append('catalog must be active or candidate')
if cat.get('status')=='candidate':
    candidate=cat.get('candidate')
    candidate_version=cat.get('standardVersion')
    if not candidate or not candidate_version:
        errors.append('candidate catalog metadata incomplete')
    else:
        candidate_docs=[
            f'MIGRATION_{candidate_version}_{candidate}.md',
            f'RELEASE_NOTES_{candidate_version}_{candidate}.md',
            f'TEST_MATRIX_{candidate_version}_{candidate}.md',
            f'RELEASE_CHECKLIST_{candidate_version}_{candidate}.md',
        ]
        for f in candidate_docs:
            if not (r/f).is_file(): errors.append(f'missing {f}')
    if cat.get('stableAuthority') != meta.get('version'):
        errors.append('candidate stableAuthority must match standard.json stable version')

for p in r.rglob('*'):
    if p.name=='.DS_Store' or 'xcuserdata' in p.parts or '__pycache__' in p.parts or p.suffix=='.pyc': errors.append(f'hygiene: {p}')
if errors:
    print('FAIL – standard package')
    [print(' -',e) for e in errors]
    sys.exit(1)

if cat.get('status')=='candidate':
    print(f"PASS – Stable {meta.get('version')} authority + candidate {cat.get('standardVersion')} {cat.get('candidate')} package metadata")
else:
    print(f"PASS – Standard {meta.get('version')} stable metadata and required files")
PY_INNER
python3 Checks/validate-conformance-catalog.py
python3 Checks/verify-checksums.py
