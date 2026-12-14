import CircuiteFoundation
import CircuiteFoundationCrypto
import Foundation
import LogicEngineCore
import LogicEngineRuntime
import LogicKernelCore

struct ActualCellDatabaseTestSupport {
    static let liberty = """
    library(L){cell(AND){area:2;pin(B){direction:input;}pin(Z){direction:output;function:"A B";}pin(A){direction:input;}}
    cell(INV){area:1;pin(Z){direction:output;function:"!A";}pin(A){direction:input;}}
    cell(FF){area:3;ff(S,SN){next_state:"D";clocked_on:"C";clear:"!RN";}pin(Q){direction:output;function:"S";}
    pin(D){direction:input;}pin(C){direction:input;}pin(RN){direction:input;}}
    cell(LATCH){area:3;latch(S,SN){data_in:"D";enable:"G";}pin(Q){direction:output;function:"S";}pin(D){direction:input;}pin(G){direction:input;}}}
    """
    func limits(work: UInt64 = 1_000_000_000, output: UInt64 = 10_000_000, timeout: UInt64 = 10_000_000_000) -> LogicRuntimeLimits {
        var maximums = Dictionary(uniqueKeysWithValues: LogicResource.allCases.map { ($0.rawValue, UInt64(1_000_000_000)) })
        maximums[LogicResource.workUnits.rawValue] = work
        return .init(kernelMaximums: maximums, maximumInputBytes: 50_000_000, maximumOutputBytes: output,
            timeoutNanoseconds: timeout, maximumTokens: 10_000, maximumTableEntries: 500,
            maximumNesting: 64, maximumCutInputs: 3, maximumCellInputs: 4, maximumCutsPerNode: 8,
            firstLibraryEntityID: 100_000, firstMappedEntityID: 1_000_000)
    }
    func input(_ data: Data, name: String, format: ArtifactFormat, root: URL) throws -> LogicArtifactBinding {
        let url = root.appending(path: name); try data.write(to: url)
        return try .local(reference: .init(digest: SHA256ContentDigester().digest(data: data, using: .sha256),
            byteCount: UInt64(data.count), descriptor: .init(role: .input, kind: .rtl, format: format)), fileURL: url)
    }
    func request(root: URL, source: String = "module top(input [7:0] a,b,output [7:0] y);assign y=a&b;endmodule",
                 limits: LogicRuntimeLimits? = nil, constraints: LogicSynthesisConstraints = .init()) throws -> LogicEngineRuntime.LogicSynthesisRequest {
        let source = try input(Data(source.utf8), name: "top.sv", format: .systemVerilog, root: root)
        let library = try input(Data(Self.liberty.utf8), name: "cells.lib", format: .liberty, root: root)
        return .init(runID: "actual-runtime", sources: [.init(logicalName: "top.sv", artifact: source)],
            roots: ["top.sv"], top: "top", library: library, limits: limits ?? self.limits(), constraints: constraints)
    }
    func temporary() throws -> URL {
        let root = FileManager.default.temporaryDirectory.appending(path: "logic-runtime-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        return root
    }
}
