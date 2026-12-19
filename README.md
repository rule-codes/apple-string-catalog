# apple-string-catalog

Use this package when you write an Apple String Catalog (an `.xcstrings` file) from typed values: a source language, keys, and per language a text with its state, or one text per CLDR plural category.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/apple-string-catalog", branch: "main")`
- `.product(name: "Apple String Catalog", package: "apple-string-catalog")`

## Products

- `Apple String Catalog` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Laws

- A catalog is version 1.0 of the format: `sourceLanguage`, `strings` and `version`. A language is an `IETF.BCP.47.Tag`; a plural category is a `Unicode.CLDR.Plural.Category`.
- A key's text in one language is a `stringUnit` with its `state` and `value`, or `variations.plural` with a `stringUnit` per category.
- `bytes` is the same for the same catalog: keys in the order of their UTF-8 bytes, two spaces of indentation, a colon followed by one space, and slashes not escaped. It is written by `IETF RFC 8259`, without Foundation. Xcode writes a space before the colon too, so a catalog that Xcode saves again differs from `bytes` in that space only.
