# PAGMVungleAdapter

PAGMVungleAdapter package for Swift Package Manager.

## Integration

Enable `-ObjC` in the app target: Build Settings -> Other Linker Flags -> add `-ObjC`.

### Add the package in Xcode

Choose File -> Add Package Dependencies... and enter:

```text
git@github.com:bytedance/PAGMVungleAdapterPackage.git
```

Select an available tag. The following examples illustrate version syntax; they do not assert that a tag has been published.

Binary version `7.8.0.0` maps to SPM tag `7.8.0-release.0`.

Choose the product `PAGMVungleAdapter`.

The package declares its exact third-party ADN dependency.
The host selects and links PangleSDK and Mediation separately; this Adapter does not pin a Pangle aggregation version.
The `PAGMVungleAdapterCustom` product contains only the Adapter binary; the host links the ADN separately.
SwiftPM still resolves the package-level exact ADN requirement when Custom is selected, so Custom cannot select a conflicting ADN version in this shared package.
Select either the Standard or Custom product for this Adapter.

### Add the package in Package.swift

```swift
dependencies: [
    .package(url: "git@github.com:bytedance/PAGMVungleAdapterPackage.git", exact: "7.8.0-release.0")
]

targets: [
    .target(
        name: "YourTarget",
        dependencies: [.product(name: "PAGMVungleAdapter", package: "pagmvungleadapterpackage")]
    )
]
```

Import the SDK modules:

```swift
import PAGMVungleAdapter
```

For the full integration guide, see the [official Pangle documentation](https://www.pangleglobal.com/integration/integrate-pangle-sdk-for-ios).
