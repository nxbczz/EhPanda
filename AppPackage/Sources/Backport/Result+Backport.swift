extension Result {
    /// The asynchronous `Result(catching:)` of the Swift 6.4 standard library, for the Swift 6.3 toolchain that
    /// builds the iOS 18 backport.
    public nonisolated(nonsending) static func backportCatching(
        _ body: nonisolated(nonsending) () async throws(Failure) -> Success
    ) async -> Self {
        do {
            return .success(try await body())
        } catch {
            return .failure(error)
        }
    }
}
