# apple-string-catalog

Apple's String Catalog file format (.xcstrings): its type and writer

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/apple-string-catalog", branch: "main")`
- `.product(name: "Apple String Catalog", package: "apple-string-catalog")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Apple String Catalog` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Apple_String_Catalog

- `Apple.StringCatalog` (struct)
- `Apple.StringCatalog.Entry` (struct)
- `Apple.StringCatalog.Extraction` (enum)
- `Apple.StringCatalog.Localization` (enum)
- `Apple.StringCatalog.State` (enum)
- `Apple.StringCatalog.Unit` (struct)
