import CircuiteFoundation
import LogicEngineCore

public struct LogicDatabaseActualCellArtifacts: Sendable, Hashable, Codable {
    public let schemaVersion: Int
    public let receipt: LogicArtifactBinding
    public init(receipt: LogicArtifactBinding) { schemaVersion = 1; self.receipt = receipt }
    public func validate() throws(LogicDatabaseSchemaError) {
        guard schemaVersion == 1, receipt.descriptor.format == .json else {
            throw .decodingFailed(facet: .actualCellArtifacts, reason: "Unsupported actual-cell artifact envelope")
        }
    }
}
