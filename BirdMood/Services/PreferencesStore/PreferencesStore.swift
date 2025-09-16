import Foundation

final class PreferencesStore {
    
    static let shared = PreferencesStore()
    
    private let storage: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    private init(storage: UserDefaults = .standard) {
        self.storage = storage
    }
    
    func save<T: Codable>(_ value: T, as key: PreferencesKey) {
        do {
            let encoded = try encoder.encode(value)
            storage.set(encoded, forKey: key.rawValue)
        } catch {
            print("⚠️ Encode error for \(T.self): \(error.localizedDescription)")
        }
    }
    
    func load<T: Codable>(_ type: T.Type, from key: PreferencesKey) -> T? {
        guard let data = storage.data(forKey: key.rawValue) else { return nil }
        
        do {
            return try decoder.decode(type, from: data)
        } catch {
            print("⚠️ Decode error for \(T.self): \(error.localizedDescription)")
            return nil
        }
    }
    
    func clear(_ key: PreferencesKey) {
        storage.removeObject(forKey: key.rawValue)
    }
}

