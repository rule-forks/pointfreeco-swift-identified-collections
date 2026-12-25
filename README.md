# pointfreeco-swift-identified-collections

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `pointfreeco/swift-identified-collections`. Not affiliated with `pointfreeco`.

The API of Point-Free's [swift-identified-collections](https://github.com/pointfreeco/swift-identified-collections) 1.1.1, over rule.codes' ordered dictionary and ordered set.

Code that is written against Point-Free's library builds against this one when its manifest changes the lines below. The module is still `IdentifiedCollections`, and Point-Free's own tests pass against it, unchanged.

| Point-Free's name | What gives it here |
|---|---|
| The storage of `IdentifiedArray`, and its `ids` | `OrderedDictionary` and `OrderedSet` of the fork [apple-swift-collections](https://github.com/rule-forks/apple-swift-collections), which stand on rule.codes' [set](https://github.com/rule-codes/set) and [hash-table](https://github.com/rule-codes/hash-table). `ids` is that fork's `OrderedSet`, so it is the type that your other code has |
| `IdentifiedArray`, `IdentifiedArrayOf` and their conformances | Point-Free's code: a wrapper that reads each element's key from the element |
| `move(fromOffsets:toOffset:)` and `remove(atOffsets:)` | Apple's code of the SE-0270 preview package, as in the original |
| `Identified`, `_IdentifiedCollection` and `_MutableIdentifiedCollection` | Point-Free's code: they are names of its own |

```swift
// Point-Free's package
.package(url: "https://github.com/pointfreeco/swift-identified-collections", from: "1.1.1")
.product(name: "IdentifiedCollections", package: "swift-identified-collections")

// This fork
.package(url: "https://github.com/rule-forks/pointfreeco-swift-identified-collections", branch: "main")
.product(name: "IdentifiedCollections", package: "pointfreeco-swift-identified-collections")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/pointfreeco/swift-identified-collections` or `https://github.com/apple/swift-collections`, the root package also sets a mirror for it, and SwiftPM fetches the fork in its place. SwiftPM reads the address with `.git` at its end as another one, so write the address as the other dependency writes it:

```sh
swift package config set-mirror --original https://github.com/pointfreeco/swift-identified-collections --mirror https://github.com/rule-forks/pointfreeco-swift-identified-collections
swift package config set-mirror --original https://github.com/apple/swift-collections --mirror https://github.com/rule-forks/apple-swift-collections
```

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4.

The original's benchmark program is not here.

`Tests/Same Input` gives the original and this fork the same edits from a seed and compares what comes out: `rule codes fork input` runs it.

No rule.codes package depends on this one.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, documentation, tests and the code marked above as Point-Free's are Point-Free's, under the MIT licence in `LICENSE-MIT`. The code marked as Apple's is Apple's and the Swift project authors', under the Apache 2.0 licence with Runtime Library Exception in `LICENSE-APACHE`. Each file that comes from the upstream keeps its header.
