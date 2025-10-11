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
        guard let request = try RequestBuilder(path: "guardian")
            .header(["authorization" : "Vasili-Mordus"])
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
        
        if let errorResponse: ErrorResponse = decode(data, as: ErrorResponse.self) {
            throw NetworkError.serverError(statusCode: errorResponse.error.statusCode, description: errorResponse.error.reason)
        }
        
        guard let news: NewsModel = decode(data, as: NewsModel.self) else {
            print("Decoding error")
            throw NetworkError.decodingError
        }
        
        print("News fetched successfully (page \(page))")
        return news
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
