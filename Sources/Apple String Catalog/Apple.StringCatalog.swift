public import Apple
public import IETF_BCP_47
public import IETF_RFC_8259

extension Apple {
    public struct StringCatalog: Sendable, Hashable {
        public var source: IETF.BCP.`47`.Tag

        public var strings: [String: Entry]

        public init(source: IETF.BCP.`47`.Tag, strings: [String: Entry] = [:]) {
            self.source = source
            self.strings = strings
        }
    }
}

extension Apple.StringCatalog {
    public var json: IETF.RFC.`8259`.Value {
        var root = IETF.RFC.`8259`.Object()
        root["sourceLanguage"] = .string(source.value)
        root["strings"] = .object(
            IETF.RFC.`8259`.Object(strings.map { (key: $0.key, value: $0.value.json) })
        )
        root["version"] = "1.0"
        return .object(root)
    }

    public var bytes: [UInt8] {
        IETF.RFC.`8259`.Encode.encode(
            json,
            options: IETF.RFC.`8259`.Encode.Options(prettyPrint: true, sortKeys: true)
        )
    }
}
