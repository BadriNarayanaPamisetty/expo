---
'expo-modules-jsi': major
---

[iOS] `JavaScriptUnownedValue` is renamed to `JavaScriptBorrowedValue`. The methods that lend one are renamed too: `JavaScriptValuesBuffer.borrowedValue(at:)`, `JavaScriptValue.withBorrowedValue(in:_:)`, `JavaScriptObject.withBorrowedProperty(_:_:)` and `JavaScriptArray.mapBorrowed(_:)`. The old names of the type and of the first three methods stay, because the code that `expo-modules-macros` generates uses them. `JavaScriptArray.mapUnowned(_:)` is removed.
