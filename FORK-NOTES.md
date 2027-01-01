# Earshot fork

Fork of v0.3.0 for use by [Earshot](https://github.com/sulasen/earshot) (issue #1126). One change:

- `Vendor/CTinyASR.xcframework` no longer declares `HeadersPath` in its `Info.plist`, and the C
  headers moved to a normal target (`Sources/CTinyASR/include`, binary `CTinyASRBinary` below it).

Why: `xcodebuild` fails with "Multiple commands produce .../include/module.modulemap" when two
packages in the same app both ship an xcframework with headers. Earshot already depends on
sherpa-onnx's xcframework, so this package's headers collided with it. The symbols and the Swift
API are unchanged.

Upstream can take this as-is: the Swift target still depends on a target named `CTinyASR`, so no
source changes are needed.
