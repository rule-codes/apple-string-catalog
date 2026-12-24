#if (os(macOS) || os(Linux)) && !DEBUG
    import Apple_String_Catalog
    import Benchmark
    import IETF_BCP_47
    import IETF_RFC_8259
    import Testing

    extension Allocations {
        @Test
        func `The JSON of a unit`() {
            let unit = Apple.StringCatalog.Unit("Hello")
            // CEILING: the object of two members that the result holds.
            Self.record("Apple.StringCatalog.Unit.json", expected: 1) {
                Benchmark.consume(unit.json)
            }
        }

        @Test
        func `The JSON of a localization of one unit`() {
            let localization = Apple.StringCatalog.Localization.unit(.init("Hello"))
            // CEILING: the object the result holds and the unit's object inside it.
            Self.record("Apple.StringCatalog.Localization.json", expected: 2) {
                Benchmark.consume(localization.json)
            }
        }

        @Test
        func `The JSON of an empty catalog`() throws {
            let catalog = Apple.StringCatalog(source: try IETF.BCP.`47`.Tag("en"))
            // CEILING: the object of three members that the result holds.
            Self.record("Apple.StringCatalog.json", expected: 1) {
                Benchmark.consume(catalog.json)
            }
        }

        @Test
        func `The bytes of an empty catalog`() throws {
            let catalog = Apple.StringCatalog(source: try IETF.BCP.`47`.Tag("en"))
            // CEILING: the JSON object, the bytes of the result, and three that the encoder of rule-codes/ietf-rfc-8259 makes to indent and sort them.
            Self.record("Apple.StringCatalog.bytes", expected: 5) {
                Benchmark.consume(catalog.bytes)
            }
        }
    }
#endif
