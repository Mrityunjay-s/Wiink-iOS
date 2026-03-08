import Foundation
import Security

// MARK: - AuthManager
// Handles token storage in Keychain and automatic refresh logic

final class AuthManager {
    static let shared = AuthManager()
    private init() {}

    // MARK: - Notification Names
    static let userDidLogoutNotification = Notification.Name("com.wiinkco.Wiink.userDidLogout")

    // Keychain keys
    private let accessTokenKey  = "com.wiinkco.Wiink.accessToken"
    private let refreshTokenKey = "com.wiinkco.Wiink.refreshToken"
    private let expiryKey       = "com.wiinkco.Wiink.tokenExpiry"

    // MARK: - Token Access

    var accessToken: String? {
        get { KeychainHelper.read(key: accessTokenKey) }
        set {
            if let token = newValue { KeychainHelper.save(key: accessTokenKey, value: token) }
            else { KeychainHelper.delete(key: accessTokenKey) }
        }
    }

    var refreshToken: String? {
        get { KeychainHelper.read(key: refreshTokenKey) }
        set {
            if let token = newValue { KeychainHelper.save(key: refreshTokenKey, value: token) }
            else { KeychainHelper.delete(key: refreshTokenKey) }
        }
    }

    var tokenExpiry: Date? {
        get {
            guard let str = KeychainHelper.read(key: expiryKey),
                  let interval = Double(str) else { return nil }
            return Date(timeIntervalSince1970: interval)
        }
        set {
            if let date = newValue {
                KeychainHelper.save(key: expiryKey, value: String(date.timeIntervalSince1970))
            } else {
                KeychainHelper.delete(key: expiryKey)
            }
        }
    }

    var isLoggedIn: Bool {
        accessToken != nil
    }

    var isTokenExpired: Bool {
        guard let expiry = tokenExpiry else { return true }
        // Refresh 60 seconds before actual expiry
        return Date().addingTimeInterval(60) >= expiry
    }

    // MARK: - Save Auth Response

    func saveTokens(from response: AuthResponse) {
        accessToken  = response.accessToken
        refreshToken = response.refreshToken
        tokenExpiry  = Date().addingTimeInterval(TimeInterval(response.expireIn))
    }

    // MARK: - Refresh Token

    func refreshAccessToken() async throws {
        guard let refresh = refreshToken else {
            throw APIError.unauthorized
        }

        let endpoint = AuthEndpoint.refreshToken(token: refresh)
        let response: AuthResponse = try await APIClient.shared.request(endpoint)
        saveTokens(from: response)
    }

    // MARK: - Logout

    func logout() {
        accessToken  = nil
        refreshToken = nil
        tokenExpiry  = nil

        // Post notification so UI can react
        NotificationCenter.default.post(name: AuthManager.userDidLogoutNotification, object: nil)
    }
}

// MARK: - Keychain Helper

enum KeychainHelper {
    static func save(key: String, value: String) {
        let data = Data(value.utf8)
        let query: [String: Any] = [
            kSecClass as String:       kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String:   data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }

    static func read(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String:       kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String:  true,
            kSecMatchLimit as String:  kSecMatchLimitOne
        ]
        var result: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &result)
        guard let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    static func delete(key: String) {
        let query: [String: Any] = [
            kSecClass as String:       kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        SecItemDelete(query as CFDictionary)
    }
}
