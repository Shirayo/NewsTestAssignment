//
//  NewsService.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 09/10/2025.
//

import Foundation
import SwiftUI

protocol NewsServiceProtocol {
    func fetchNews(page: Int) async throws -> NewsResponseModel
}

class NewsService: NewsServiceProtocol, NetworkDecoding {
    func fetchNews(page: Int = 1) async throws -> NewsResponseModel {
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
        
        if let errorResponse: ErrorResponseModel = decode(data, as: ErrorResponseModel.self) {
            throw NetworkError.serverError(statusCode: errorResponse.error.statusCode, description: errorResponse.error.reason)
        }
        
        guard let news: NewsResponseModel = decode(data, as: NewsResponseModel.self) else {
            print("Decoding error")
            throw NetworkError.decodingError
        }
        
        print("News fetched successfully (page \(page))")
        return news
    }
}
