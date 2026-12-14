import LogicDesignDatabaseSchema
import LogicEngineRuntime

public protocol LogicActualCellDatabaseLoading: Sendable {
    func load(_ artifacts: LogicDatabaseActualCellArtifacts) async throws -> LogicVerifiedSynthesis
}
