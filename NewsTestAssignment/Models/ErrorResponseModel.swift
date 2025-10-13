//
//  ErrorResponse.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 13/10/2025.
//


struct ErrorResponseModel: Codable, Error {
    var error: ErrorBody
}

struct ErrorBody: Codable {
    var statusCode: Int
    var reason: String
}
