import Apple
import Apple_String_Catalog
import IETF_BCP_47
import Testing
import Unicode_CLDR

@Suite
struct `Apple.StringCatalog Tests` {
    static func catalog() throws -> Apple.StringCatalog {
        let english = try IETF.BCP.`47`.Tag("en")
        let dutch = try IETF.BCP.`47`.Tag("nl")
        return Apple.StringCatalog(
            source: english,
            strings: [
                "welcome": Apple.StringCatalog.Entry(
                    comment: "The title of the first screen.",
                    extraction: .manual,
                    localizations: [
                        english: .unit(Apple.StringCatalog.Unit("Welcome")),
                        dutch: .unit(Apple.StringCatalog.Unit("Welkom")),
                    ]
                ),
                "%lld items": Apple.StringCatalog.Entry(
                    extraction: .manual,
                    localizations: [
                        english: .plural([
                            .one: Apple.StringCatalog.Unit("%lld item"),
                            .other: Apple.StringCatalog.Unit("%lld items"),
                        ]),
                        dutch: .plural([
                            .one: Apple.StringCatalog.Unit("%lld onderdeel"),
                            .other: Apple.StringCatalog.Unit("%lld onderdelen", state: .needsReview),
                        ]),
                    ]
                ),
            ]
        )
    }

    static let file = """
        {
          "sourceLanguage": "en",
          "strings": {
            "%lld items": {
              "extractionState": "manual",
              "localizations": {
                "en": {
                  "variations": {
                    "plural": {
                      "one": {
                        "stringUnit": {
                          "state": "translated",
                          "value": "%lld item"
                        }
                      },
                      "other": {
                        "stringUnit": {
                          "state": "translated",
                          "value": "%lld items"
                        }
                      }
                    }
                  }
                },
                "nl": {
                  "variations": {
                    "plural": {
                      "one": {
                        "stringUnit": {
                          "state": "translated",
                          "value": "%lld onderdeel"
                        }
                      },
                      "other": {
                        "stringUnit": {
                          "state": "needs_review",
                          "value": "%lld onderdelen"
                        }
                      }
                    }
                  }
                }
              }
            },
            "welcome": {
              "comment": "The title of the first screen.",
              "extractionState": "manual",
              "localizations": {
                "en": {
                  "stringUnit": {
                    "state": "translated",
                    "value": "Welcome"
                  }
                },
                "nl": {
                  "stringUnit": {
                    "state": "translated",
                    "value": "Welkom"
                  }
                }
              }
            }
          },
          "version": "1.0"
        }
        """

    @Test
    func `a catalog with a plain and a plural text in two languages writes the file`() throws {
        #expect(try Self.catalog().bytes == [Byte](utf8: Self.file))
    }

    @Test
    func `the same catalog writes the same bytes`() throws {
        let catalog = try Self.catalog()
        var reordered = Apple.StringCatalog(source: catalog.source)
        for key in catalog.strings.keys.sorted().reversed() {
            reordered.strings[key] = catalog.strings[key]
        }
        #expect(reordered.bytes == catalog.bytes)
    }

    @Test
    func `a text with quotes, slashes and a line break is escaped as JSON`() throws {
        let english = try IETF.BCP.`47`.Tag("en")
        let catalog = Apple.StringCatalog(
            source: english,
            strings: [
                "path": Apple.StringCatalog.Entry(
                    localizations: [english: .unit(Apple.StringCatalog.Unit("a/b \"c\"\nd", state: .new))]
                )
            ]
        )
        let text = String(decoding: catalog.bytes, as: UTF8.self)
        #expect(text.contains(#""value": "a/b \"c\"\nd""#))
        #expect(text.contains(#""state": "new""#))
    }

    @Test(
        arguments: [
            (.zero, "zero"), (.one, "one"), (.two, "two"), (.few, "few"), (.many, "many"), (.other, "other"),
        ] as [(Unicode.CLDR.Plural.Category, String)]
    )
    func `each plural category is written under its CLDR name`(category: Unicode.CLDR.Plural.Category, name: String) throws {
        let english = try IETF.BCP.`47`.Tag("en")
        let units = [category: Apple.StringCatalog.Unit("a")]
        let catalog = Apple.StringCatalog(
            source: english,
            strings: ["key": Apple.StringCatalog.Entry(localizations: [english: .plural(units)])]
        )
        let text = String(decoding: catalog.bytes, as: UTF8.self)
        #expect(text.contains("\"plural\": {\n              \"\(name)\": {"))
    }
}
