extension Apple.StringCatalog {
    public enum Extraction: String, Sendable, Hashable, CaseIterable {
        case manual
        case extractedWithValue
        case migrated
        case stale
    }
}
