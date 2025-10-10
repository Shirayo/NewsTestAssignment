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
        do {
            guard let request = try RequestBuilder(path: "navigation")
                .header(["authorization" : "test-test1"])
                .makeRequest(baseUrl: API.baseURL)
            else {
                throw NetworkError.invalidURL
            }
            
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw NetworkError.invalidResponse
            }
            
            if let ads: AdResponse = decode(data, as: AdResponse.self) {
                print("ads fetched successfully")
                return ads
            } else if let errorResponse: ErrorResponse = decode(data, as: ErrorResponse.self) {
                print("decoded error response")
                throw errorResponse
            } else {
                print("uknown error response")
                throw NetworkError.serverError(statusCode: httpResponse.statusCode)
            }
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
