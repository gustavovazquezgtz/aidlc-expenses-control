# aidlc-expenses-control

## Build and test

Requires Xcode 15 or later (iOS 17 SDK). Native SwiftUI + SwiftData app, local data only.

```sh
xcodebuild test -project ExpensesControl.xcodeproj -scheme ExpensesControl \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -derivedDataPath build/DerivedData
```

Use `build` instead of `test` to only compile. To install on a physical device,
set your own bundle identifier (placeholder: `com.example.ExpensesControl`) and
signing team in the `ExpensesControl` target settings.
