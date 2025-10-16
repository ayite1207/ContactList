//
//  ContactsCacheManager.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 04/08/2025.
//

import Foundation

protocol ContactsCacheProtocol {
    func saveContacts<T: Encodable>(data: T, cacheKey: CacheKey)
    func loadCached<T: Codable>(typeData: T.Type, cacheKey: CacheKey) -> Encodable?
    func hasCached<T: Codable>(type: T.Type, cacheKey: CacheKey) -> Bool
    func clearCache(cacheKey: CacheKey)
}

class CacheManager: ContactsCacheProtocol {
    private let userDefaults = UserDefaults.standard
    private let cacheKey = "cached_contacts"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    func saveContacts<T: Encodable>(data: T, cacheKey: CacheKey) {
        do {
            let data = try encoder.encode(data)
            userDefaults.set(data, forKey: cacheKey.rawValue)
            print("💾 Successfully saved cache")
        } catch {
            print("❌ Error saving cache: \(error)")
        }
    }
    
    func loadCached<T: Codable>(typeData: T.Type, cacheKey: CacheKey) -> Encodable? {
        guard let data = userDefaults.data(forKey: cacheKey.rawValue) else {
            print("💾 No cache found")
            return nil
        }
        
        do {
            let contacts = try decoder.decode(typeData, from: data)
            print("💾 Successfully loaded cache")
            return contacts
        } catch {
            print("❌ Error loading cache: \(error)")
            return nil
        }
    }
    
    func hasCached<T: Codable>(type: T.Type, cacheKey: CacheKey) -> Bool {
        guard let _ = loadCached(typeData: type, cacheKey: cacheKey) else {
            return false
        }
        return true
    }
    
    func clearCache(cacheKey: CacheKey) {
        userDefaults.removeObject(forKey: cacheKey.rawValue)
        print("💾 Cache cleared")
    }
}
