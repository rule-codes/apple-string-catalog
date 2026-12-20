public import IETF_RFC_8259

extension Apple.String.Catalog {
    public struct Unit: Sendable, Hashable {
        public var state: State

        public var value: Swift::String

        public init(_ value: Swift::String, state: State = .translated) {
            self.value = value
            self.state = state
        }
    }
}

extension Apple.String.Catalog.Unit {
    public var json: IETF.RFC.`8259`.Value {
        ["state": .string(state.rawValue), "value": .string(value)]
    }
}
