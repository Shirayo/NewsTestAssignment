//
//  AdService.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

protocol AdSserviceProtocol {
    func fetchAds() async throws -> AdResponseModel
}

class AdsService: AdSserviceProtocol, NetworkDecoding {
    func fetchAds() async throws -> AdResponseModel {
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
        
        if let errorResponse: ErrorResponseModel = decode(data, as: ErrorResponseModel.self) {
            throw NetworkError.serverError(statusCode: errorResponse.error.statusCode, description: errorResponse.error.reason)
        }
        
        guard let ads: AdResponseModel = decode(data, as: AdResponseModel.self) else {
            throw NetworkError.decodingError
        }
        
        print("Ads fetched successfully")
        return ads
    }
}
