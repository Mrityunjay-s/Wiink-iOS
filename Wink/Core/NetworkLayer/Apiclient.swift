
import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case encodingFailed
    case decodingFailed(Error)
    case unauthorized
    case serverError(statusCode: Int, message: String?)
    case networkError(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
            case .invalidURL: return "Invalid URL."
            case .encodingFailed: return "Failed to encode request body."
            case .decodingFailed(let e): return "Failed to decode response: \(e.localizedDescription)"
            case .unauthorized: return "Session expired. Please log in again."
            case .serverError(let code, let msg): return "Server error \(code): \(msg ?? "Unknown error")"
            case .networkError(let e): return "Network error: \(e.localizedDescription)"
            case .unknown: return "An unknown error occurred."
        }
    }
}

final class APIClient {
    static let shared = APIClient()
    private init() {}
    
    private let session: URLSession = {
            let config = URLSessionConfiguration.default
            config.timeoutIntervalForRequest  = 30
            config.timeoutIntervalForResource = 60
            return URLSession(configuration: config)
    }()
    
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .iso8601
        return d
    }()
    
    
    func request<T: Decodable>(_ endpoint: any APIEndpoint) async throws -> T {
        if endpoint.requiresAuth && AuthManager.shared.isTokenExpired {
            try await AuthManager.shared.refreshAccessToken()
        }
        
        var urlRequest = try endpoint.asURLRequest()

        if endpoint.requiresAuth, let token = AuthManager.shared.accessToken {
            urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        return try await performRequest(urlRequest, endpoint: endpoint, retryOnUnauthorized: true)
    }
    
    private func performRequest<T: Decodable>(
            _ urlRequest: URLRequest,
            endpoint: any APIEndpoint,
            retryOnUnauthorized: Bool
        ) async throws -> T {
            let (data, response): (Data, URLResponse)

            do {
                (data, response) = try await session.data(for: urlRequest)
            } catch {
                throw APIError.networkError(error)
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.unknown
            }

            switch httpResponse.statusCode {
            case 200...299:
                do {
                    return try decoder.decode(T.self, from: data)
                } catch {
                    throw APIError.decodingFailed(error)
                }

//            case 401:
//                guard retryOnUnauthorized && endpoint.requiresAuth else {
//                    AuthManager.shared.logout()
//                    throw APIError.unauthorized
//                }

                // 2. Retry: let interceptor handle the refresh (queues concurrent 401s)
//                try await TokenInterceptor.shared.retry()

                // Re-adapt the request with the new token and retry once
//                var retryRequest = try endpoint.asURLRequest()
//                retryRequest = TokenInterceptor.shared.adapt(retryRequest)
//                return try await performRequest(retryRequest, endpoint: endpoint, retryOnUnauthorized: false)

            default:
                let errorMessage = parseErrorMessage(from: data)
                throw APIError.serverError(statusCode: httpResponse.statusCode, message: errorMessage)
            }
        }
    
    func requestVoid(_ endpoint: any APIEndpoint) async throws {
            let _: EmptyResponse = try await request(endpoint)
        }
    
    private func parseErrorMessage(from data: Data) -> String? {
            let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data)
            return errorResponse?.message ?? errorResponse?.error
        }
}

private struct EmptyResponse: Decodable {}
