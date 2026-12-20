public import IETF_RFC_8259
public import Unicode_CLDR

extension Apple.String.Catalog {
    public enum Localization: Sendable, Hashable {
        case unit(Unit)
        case plural([Unicode.CLDR.Plural.Category: Unit])
    }
}

extension Apple.String.Catalog.Localization {
    public var json: IETF.RFC.`8259`.Value {
        switch self {
        case .unit(let unit):
            return ["stringUnit": unit.json]

        case .plural(let units):
            let cases = IETF.RFC.`8259`.Object(
                units.map { (key: Self.key(of: $0.key), value: ["stringUnit": $0.value.json]) }
            )
            return ["variations": ["plural": .object(cases)]]
        }
    }

    static func key(of category: Unicode.CLDR.Plural.Category) -> Swift::String {
        switch category {
        case .zero: "zero"
        case .one: "one"
        case .two: "two"
        case .few: "few"
        case .many: "many"
        case .other: "other"
        }
    }
}
