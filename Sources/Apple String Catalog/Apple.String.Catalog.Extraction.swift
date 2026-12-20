extension Apple.String.Catalog {
    public enum Extraction: Swift::String, Sendable, Hashable, CaseIterable {
        case manual
        case extractedWithValue
        case migrated
        case stale
    }
}
