import XCTest

@testable import FluidAudio

final class StorageDirectoryOverrideTests: XCTestCase {

    override func tearDown() {
        FluidAudio.modelsDirectoryOverride = nil
        super.tearDown()
    }

    func testModelsDirectoryOverrideDrivesCoreModelDefaults() {
        let root = FileManager.default.temporaryDirectory
            .appendingPathComponent("fluidaudio-storage-override-\(UUID().uuidString)", isDirectory: true)
        FluidAudio.modelsDirectoryOverride = root

        XCTAssertEqual(MLModelConfigurationUtils.defaultModelsDirectory(), root)
        XCTAssertEqual(
            MLModelConfigurationUtils.defaultModelsDirectory(for: .kokoro),
            root.appendingPathComponent(Repo.kokoro.folderName, isDirectory: true)
        )
    }

    func testModelsDirectoryOverrideDrivesTtsModelDefaults() throws {
        let root = FileManager.default.temporaryDirectory
            .appendingPathComponent("fluidaudio-tts-override-\(UUID().uuidString)", isDirectory: true)
        FluidAudio.modelsDirectoryOverride = root

        let directory = try TtsCacheDirectory.modelsDirectory()

        XCTAssertEqual(directory, root)
        XCTAssertTrue(FileManager.default.fileExists(atPath: root.path))
        try? FileManager.default.removeItem(at: root)
    }
}
