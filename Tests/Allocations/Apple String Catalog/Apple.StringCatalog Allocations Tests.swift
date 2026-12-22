#if (os(macOS) || os(Linux)) && !DEBUG
    import Apple_String_Catalog
    import Benchmark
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
    }
#endif
