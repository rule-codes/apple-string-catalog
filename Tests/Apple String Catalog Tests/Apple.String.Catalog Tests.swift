import Apple
import Apple_String_Catalog
import IETF_BCP_47
import Testing
import Unicode_CLDR

@Suite
struct `Apple.String.Catalog Tests` {
    static func catalog() throws -> Apple.String.Catalog {
        let english = try IETF.BCP.`47`.Tag("en")
        let dutch = try IETF.BCP.`47`.Tag("nl")
        return Apple.String.Catalog(
            source: english,
            strings: [
                "welcome": Apple.String.Catalog.Entry(
                    comment: "The title of the first screen.",
                    extraction: .manual,
                    localizations: [
                        english: .unit(Apple.String.Catalog.Unit("Welcome")),
                        dutch: .unit(Apple.String.Catalog.Unit("Welkom")),
                    ]
                ),
                "%lld items": Apple.String.Catalog.Entry(
                    extraction: .manual,
                    localizations: [
                        english: .plural([
                            .one: Apple.String.Catalog.Unit("%lld item"),
                            .other: Apple.String.Catalog.Unit("%lld items"),
                        ]),
                        dutch: .plural([
                            .one: Apple.String.Catalog.Unit("%lld onderdeel"),
                            .other: Apple.String.Catalog.Unit("%lld onderdelen", state: .needsReview),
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
        #expect(try Self.catalog().bytes == Array(Self.file.utf8))
    }

    @Test
    func `the same catalog writes the same bytes`() throws {
        let catalog = try Self.catalog()
        var reordered = Apple.String.Catalog(source: catalog.source)
        for key in catalog.strings.keys.sorted().reversed() {
            reordered.strings[key] = catalog.strings[key]
        }
        #expect(reordered.bytes == catalog.bytes)
    }

    @Test
    func `a text with quotes, slashes and a line break is escaped as JSON`() throws {
        let english = try IETF.BCP.`47`.Tag("en")
        let catalog = Apple.String.Catalog(
            source: english,
            strings: [
                "path": Apple.String.Catalog.Entry(
                    localizations: [english: .unit(Apple.String.Catalog.Unit("a/b \"c\"\nd", state: .new))]
                )
            ]
        )
        let text = String(decoding: catalog.bytes, as: UTF8.self)
        #expect(text.contains(#""value": "a/b \"c\"\nd""#))
        #expect(text.contains(#""state": "new""#))
    }
}
