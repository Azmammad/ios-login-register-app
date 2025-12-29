//
//  AuthStorageManager.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 19.12.25.
//

import Foundation

final class AuthStorageManager {
    static let shared = AuthStorageManager()
    private init() {
        loadUsers()
    }
    
    private(set) var users: [User] = []
    
    private var fileURL: URL? {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent("users.json")
    }
    
    func registerUser(email: String, password: String) -> Bool {
        if users.contains(where: { $0.email == email.lowercased()}) {
            return false
        }
        
        let newUser = User(email: email, password: password)
        users.append(newUser)
        saveUsers()
        return true
    }
    
    func loginUser(email: String, password: String) -> Bool {
        return users.contains(where: { $0.email == email.lowercased() && $0.password == password})
    }
    
    func loadUsers() {
        guard let url = fileURL,
              FileManager.default.fileExists(atPath: url.path) else {
            print("LOG: Users file not found")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            users = try JSONDecoder().decode([User].self, from: data)
            print("LOG: Loaded \(users.count) users")
        } catch {
            print("LOG: Load error: \(error)")
        }
    }
    
    private func saveUsers() {
        guard let url = fileURL else {
            print("LOG: URL not found")
            return
        }
        
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            let data = try encoder.encode(users)
            try data.write(to: url)
            print("LOG: Saved \(users.count) users")
        } catch {
            print("LOG: Save error: \(error)")
        }
    }
}
