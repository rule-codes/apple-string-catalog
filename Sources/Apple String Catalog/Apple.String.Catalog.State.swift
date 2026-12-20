extension Apple.String.Catalog {
    public enum State: Swift::String, Sendable, Hashable, CaseIterable {
        case new
        case translated
        case needsReview = "needs_review"
        case stale
    }
}
