import UIKit

final class ImageManager {
    
    static let shared = ImageManager()
    
    private let folderName = "SavedImages"
    private let fileManager = FileManager.default
    private let storageURL: URL
    
    private init() {
        let documents = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        storageURL = documents.appendingPathComponent(folderName, isDirectory: true)
        createFolderIfNeeded()
    }
    
    private func createFolderIfNeeded() {
        var isDir: ObjCBool = false
        if !fileManager.fileExists(atPath: storageURL.path, isDirectory: &isDir) || !isDir.boolValue {
            do {
                try fileManager.createDirectory(at: storageURL, withIntermediateDirectories: true)
            } catch {
                print("📁❌ Failed to create folder: \(error.localizedDescription)")
            }
        }
    }
    
    private func fileURL(for id: UUID) -> URL {
        storageURL.appendingPathComponent("\(id.uuidString).png")
    }
    
    private func fileURL(named name: String) -> URL {
        storageURL.appendingPathComponent(name)
    }
}

// MARK: - Public API
extension ImageManager {
    
    @discardableResult
    func store(_ image: UIImage, for id: UUID) async -> String? {
        let url = fileURL(for: id)
        guard let data = image.pngData() else {
            print("📷❌ Could not convert image to PNG")
            return nil
        }
        do {
            try data.write(to: url, options: .atomic)
            return url.lastPathComponent
        } catch {
            print("💾❌ Failed to save image: \(error.localizedDescription)")
            return nil
        }
    }
    
    func retrieve(named name: String) async -> UIImage? {
        let url = fileURL(named: name)
        return UIImage(contentsOfFile: url.path)
    }
    
    func remove(for id: UUID) async {
        let url = fileURL(for: id)
        guard fileManager.fileExists(atPath: url.path) else { return }
        do {
            try fileManager.removeItem(at: url)
        } catch {
            print("🗑️❌ Failed to delete image: \(error.localizedDescription)")
        }
    }
}
