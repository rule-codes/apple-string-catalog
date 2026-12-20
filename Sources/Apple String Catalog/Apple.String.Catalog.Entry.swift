public import IETF_BCP_47
public import IETF_RFC_8259

extension Apple.String.Catalog {
    public struct Entry: Sendable, Hashable {
        public var comment: Swift::String?

        public var extraction: Extraction?

        public var localizations: [IETF.BCP.`47`.Tag: Localization]

        public init(
            comment: Swift::String? = nil,
            extraction: Extraction? = nil,
            localizations: [IETF.BCP.`47`.Tag: Localization] = [:]
        ) {
            self.comment = comment
            self.extraction = extraction
            self.localizations = localizations
        }
    }
}

extension Apple.String.Catalog.Entry {
    public var json: IETF.RFC.`8259`.Value {
        var object = IETF.RFC.`8259`.Object()
        if let comment { object["comment"] = .string(comment) }
        if let extraction { object["extractionState"] = .string(extraction.rawValue) }
        if !localizations.isEmpty {
            object["localizations"] = .object(
                IETF.RFC.`8259`.Object(localizations.map { (key: $0.key.value, value: $0.value.json) })
            )
        }
        return .object(object)
    }
}
