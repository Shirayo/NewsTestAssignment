//
//  NewsService.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 09/10/2025.
//

import Foundation
import SwiftUI

protocol NewsServiceProtocol {
    func fetchNews(page: Int) async throws -> NewsModel
}

class NewsService: NewsServiceProtocol, NetworkDecoding {
    func fetchNews(page: Int = 1) async throws -> NewsModel {
        do {
            guard let request = try RequestBuilder(path: "guardian")
                .header(["authorization" : "test-test1"])
                .httpMethod(.get)
                .queryItem(name: "page", value: "\(page)")
                .makeRequest(baseUrl: API.baseURL)
            else {
                throw NetworkError.invalidURL
            }
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw NetworkError.invalidResponse
            }
            
            if let news: NewsModel = decode(data, as: NewsModel.self) {
                print("news fetched successfully")
                return news
            } else if let errorResponse: ErrorResponse = decode(data, as: ErrorResponse.self) {
                throw errorResponse
            } else {
                throw NetworkError.serverError(statusCode: httpResponse.statusCode)
            }
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}

protocol NetworkDecoding {
    func decode<T: Decodable>(_ data: Data, as type: T.Type) -> T?
}

extension NetworkDecoding {
    func decode<T: Decodable>(_ data: Data, as type: T.Type) -> T? {
        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode(type, from: data)
        } catch {
            print("❌ Decode error:", error)
            return nil
        }
    }
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
    case serverError(statusCode: Int)
}

extension NetworkError {
    var errorDescription: LocalizedStringKey {
        switch self {
        case .invalidURL:
            return "The URL provided was invalid."
        case .invalidResponse:
            return "The server returned an invalid response."
        case .decodingError:
            return "Failed to decode the response"
        case .serverError(let statusCode):
            return "Server returned an error with status code \(statusCode)."
        }
    }
}

struct ErrorResponse: Codable, Error {
    var error: ErrorBody
}

struct ErrorBody: Codable {
    var statusCode: Int
    var reason: String
}

enum API {
    static let baseURL: URL? = URL(string: "https://us-central1-server-side-functions.cloudfunctions.net")
}

enum HTTPMethod: String, Codable {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
