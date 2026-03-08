import Foundation

struct LoginRequest: Encodable {
    let email: String
    let password: String
}

struct RegisterRequest: Encodable {
    let email: String
    let password: String
    let confirmPassword: String
    let name: String
    let username: String
}

struct RegisterResponse: Decodable {
    let email: String
    let name: String
    let username: String
    let active: Bool
}

struct RefreshTokenRequest: Encodable {
    let refreshToken: String
}

struct AuthResponse: Decodable {
    let accessToken: String
    let refreshToken: String
    let expireIn: Int
    let tokenType: String
    let user: RegisterResponse
}

struct APIResponse<T: Decodable>: Decodable {
    let success: Bool
    let data: T?
    let message: String?
}

struct APIErrorResponse: Decodable {
    let status: Int?
    let error: String?
    let message: String?
    let timestamp: String?
}
