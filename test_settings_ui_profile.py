#!/usr/bin/env python3
import json, unittest
from pathlib import Path
p=json.loads(Path(__file__).with_name('SETTINGS_UI_PROFILE.json').read_text())
def ordered_subset(actual, expected):
    return len(actual)==len(set(actual)) and all(x in expected for x in actual) and [x for x in expected if x in actual]==actual
class SettingsProfileTests(unittest.TestCase):
    def test_pilot(self): self.assertTrue(ordered_subset(['application','features','updates','helpInformation'],p['order']))
    def test_wrong_groups(self): self.assertFalse(ordered_subset(['updates','application'],p['order']))
    def test_omitted_group(self): self.assertTrue(ordered_subset(['application','helpInformation'],p['order']))
    def test_language_first(self): self.assertTrue(ordered_subset(['language','appearance','haptics'],p['items']['application'])); self.assertFalse(ordered_subset(['appearance','language'],p['items']['application']))
    def test_appearance(self): self.assertTrue(ordered_subset(['displayMode','theme','buttonColor','appIcon','resetAppearance'],p['items']['appearance'])); self.assertFalse(ordered_subset(['resetAppearance','displayMode'],p['items']['appearance']))
    def test_help(self): self.assertTrue(ordered_subset(['news','contact','about'],p['items']['helpInformation'])); self.assertFalse(ordered_subset(['contact','news','about'],p['items']['helpInformation']))
    def test_no_duplicate(self): self.assertFalse(ordered_subset(['about','about'],p['items']['helpInformation']))
    def test_no_unsupported_role(self): self.assertFalse(ordered_subset(['developerTools'],p['order']))
    def test_catalog(self):
        rules=json.loads(Path(__file__).with_name('CONFORMANCE_CATALOG.json').read_text())['rules']
        self.assertEqual(len(rules),138)
        self.assertEqual(len({r['id'] for r in rules}),138)
if __name__=='__main__': unittest.main()
