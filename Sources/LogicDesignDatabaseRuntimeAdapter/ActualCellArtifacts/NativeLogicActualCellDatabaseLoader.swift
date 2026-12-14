import LogicDesignDatabaseSchema
import LogicEngineRuntime

public struct NativeLogicActualCellDatabaseLoader: LogicActualCellDatabaseLoading {
    private let loader: any LogicSynthesisArtifactLoading
    private let limits: LogicRuntimeLimits
    public init(loader: any LogicSynthesisArtifactLoading, limits: LogicRuntimeLimits) {
        self.loader = loader; self.limits = limits
    }
    public func load(_ artifacts: LogicDatabaseActualCellArtifacts) async throws -> LogicVerifiedSynthesis {
        try artifacts.validate()
        return try await loader.load(artifacts.receipt, limits: limits)
    }
}
