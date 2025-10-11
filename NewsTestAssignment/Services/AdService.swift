//
//  AdService.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

protocol AdSserviceProtocol {
    func fetchAds() async throws -> AdResponse
}

class AdsService: AdSserviceProtocol, NetworkDecoding {
    func fetchAds() async throws -> AdResponse {
        guard let request = try RequestBuilder(path: "navigation")
            .header(["authorization" : "Vasili-Mordus"])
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
        
        guard let ads: AdResponse = decode(data, as: AdResponse.self) else {
            throw NetworkError.decodingError
        }
        
        print("Ads fetched successfully")
        return ads
    }
}
