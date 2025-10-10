//
//  NewsModel.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

struct NewsModel: Codable {
    var response: NewsResponse
}

struct NewsResponse: Codable {
    let status: String
    let currentPage: Int
    let results: [Article]
}

struct Article: Codable, Identifiable {
    let id: String
    let webUrl: String
    let sectionName: String
    let pillarName: String
    let webTitle: String
    let webPublicationDate: String
    var date: String {
        let formatter = ISO8601DateFormatter()
        let fo = DateFormatter()
        fo.dateFormat = "MMM d, yyyy"
        if let date = formatter.date(from: webPublicationDate) {
            return fo.string(from: date)
        } else {
            return "ERROR"
        }
    }
}
