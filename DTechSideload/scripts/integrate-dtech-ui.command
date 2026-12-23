#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
UPSTREAM="$ROOT/Vendor/AltStore-Upstream"
TAB="$UPSTREAM/AltStore/TabBarController.swift"
BRAND="$ROOT/Shared/Brand.swift"
STORE="$ROOT/iOS/SourceStoreView.swift"

[ -f "$TAB" ] || { echo "ERROR: AltStore TabBarController.swift not found."; exit 1; }
[ -f "$BRAND" ] || { echo "ERROR: DTech Brand.swift not found."; exit 1; }
[ -f "$STORE" ] || { echo "ERROR: DTech SourceStoreView.swift not found."; exit 1; }

python3 - "$TAB" "$BRAND" "$STORE" <<'PY'
from pathlib import Path
import sys

tab_path, brand_path, store_path = map(Path, sys.argv[1:])
tab = tab_path.read_text()
marker = "// BEGIN DTECH SIDeload UI"
if marker in tab:
    print("DTech UI integration already applied.")
    raise SystemExit(0)

needle = "self.sourcesViewController = sourcesNavigationController.viewControllers.first as? SourcesViewController"
if tab.count(needle) != 1:
    raise SystemExit("ERROR: Could not safely locate the AltStore tab setup point.")

tab_addition = """
        
        // DTECH SIDeload: native catalog tab. The actual installer remains AltStore/AltServer.
        if #available(iOS 17.0, *)
        {
            let dtechStoreController = UIHostingController(rootView: SourceStoreView())
            dtechStoreController.tabBarItem = UITabBarItem(title: "DTech Store", image: UIImage(systemName: "square.grid.2x2.fill"), tag: 5)
            self.viewControllers = (self.viewControllers ?? []) + [dtechStoreController]
        }
"""
tab = tab.replace(needle, needle + tab_addition, 1)

brand = brand_path.read_text()
store = store_path.read_text()
brand = "\n".join(line for line in brand.splitlines() if line.strip() != "import SwiftUI")
store = "\n".join(line for line in store.splitlines() if line.strip() != "import SwiftUI")

tab += "\n\n" + marker + "\n" + brand + "\n\n" + store + "\n// END DTECH SIDeload UI\n"
tab_path.write_text(tab)
print("Integrated DTech Store as a native AltStore tab (iOS 17+).")
PY
