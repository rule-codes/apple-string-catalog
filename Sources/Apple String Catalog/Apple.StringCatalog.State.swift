extension Apple.StringCatalog {
    public enum State: String, Sendable, Hashable, CaseIterable {
        case new
        case translated
        case needsReview = "needs_review"
        case stale
    }
}
