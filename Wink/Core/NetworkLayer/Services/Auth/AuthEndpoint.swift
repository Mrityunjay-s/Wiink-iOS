//
//  AuthEndpoint.swift
//  Wink
//
//  Created by Yokogawa on 05/03/26.
//

import Foundation

// MARK: - Auth Endpoints
enum AuthEndpoint: APIEndpoint {
    case login(email: String, password: String)
    case register(email: String, password: String, confirmPassword: String, name: String, username: String)
    case refreshToken(token: String)
    case logout

    var path: String {
        switch self {
        case .login:        return "/auth/login"
        case .register:     return "/auth/register"
        case .refreshToken: return "/auth/refresh"
        case .logout:       return "/auth/logout"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .login, .register, .refreshToken: return .POST
        case .logout:                          return .POST
        }
    }

    var requiresAuth: Bool {
        switch self {
        case .login, .register, .refreshToken: return false
        default:                               return true
        }
    }

    var body: Encodable? {
        switch self {
        case .login(let email, let password):
            return LoginRequest(email: email, password: password)
        case .register(let email, let password, let confirmPassword, let name, let username):
            return RegisterRequest(
                email: email,
                password: password,
                confirmPassword: confirmPassword,
                name: name,
                username: username
            )
        case .refreshToken(let token):
            return RefreshTokenRequest(refreshToken: token)
        case .logout:
            return nil
        }
    }
}
