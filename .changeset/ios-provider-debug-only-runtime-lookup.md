---
'expo-modules-autolinking': patch
---

[iOS] The generated modules provider finds the classes of debug-only packages, such as `expo-dev-launcher`, by name at runtime instead of importing their Swift modules, so a Release build with Swift Package Manager links when the debug-only packages are empty. In Debug, the provider logs a warning when it cannot find a debug-only class by name.
 If an app links a debug-only pod, such as `expo-dev-menu`, in a Release configuration, the provider now registers it there too. Add `:configurations => ['Debug']` to that `pod` line to keep it out of Release.
