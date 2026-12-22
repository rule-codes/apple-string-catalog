public import IETF_RFC_8259

extension Apple.StringCatalog {
    public struct Unit: Sendable, Hashable {
        public var state: State

        public var value: String

        public init(_ value: String, state: State = .translated) {
            self.value = value
            self.state = state
        }
    }
}

extension Apple.StringCatalog.Unit {
    public var json: IETF.RFC.`8259`.Value {
        ["state": .string(state.rawValue), "value": .string(value)]
    }
}
