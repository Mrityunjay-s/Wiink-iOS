import Foundation

// MARK: - Base Configuration
enum APIConfig {
    static let baseURL = "http://192.168.40.68:8089"
    static let apiVersion = "/api/v1"
    static var fullBase: String { baseURL + apiVersion }
}

// MARK: - HTTP Method
enum HTTPMethod: String {
    case GET, POST, PUT, DELETE, PATCH
}

// MARK: - API Endpoint Protocol
protocol APIEndpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var body: Encodable? { get }
    var requiresAuth: Bool { get }
}

extension APIEndpoint {
    var requiresAuth: Bool { true }
    var headers: [String: String]? { nil }
    var body: Encodable? { nil }

    func asURLRequest() throws -> URLRequest {
        guard let url = URL(string: APIConfig.fullBase + path) else {
            throw APIError.invalidURL
        }
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        // Merge custom headers
        headers?.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        // Encode body
        if let body = body {
            request.httpBody = try JSONEncoder().encode(body)
        }
        return request
    }
}
