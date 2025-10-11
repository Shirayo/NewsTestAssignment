//
//  NetworkError.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import SwiftUI

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(statusCode: Int, description: String)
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
        case .serverError(let statusCode, let description):
            return "Error\(statusCode): \(description)"
        }
    }
}
