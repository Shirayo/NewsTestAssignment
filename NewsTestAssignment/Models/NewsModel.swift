//
//  NewsModel.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

struct NewsResponseModel: Codable {
    var response: NewsModel
}

struct NewsModel: Codable {
    let status: String
    let currentPage: Int
    var results: [Article]
}

struct Article: Codable, Identifiable {
    let id: String
    let webUrl: String
    let sectionName: String
    let pillarName: String?
    let webTitle: String
    let webPublicationDate: String
    var isFavourite: Bool = false
    var isBlocked: Bool = false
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
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        webUrl = try container.decode(String.self, forKey: .webUrl)
        sectionName = try container.decode(String.self, forKey: .sectionName)
        pillarName = try container.decodeIfPresent(String.self, forKey: .pillarName)
        webTitle = try container.decode(String.self, forKey: .webTitle)
        webPublicationDate = try container.decode(String.self, forKey: .webPublicationDate)
        isFavourite = try container.decodeIfPresent(Bool.self, forKey: .isFavourite) ?? false
        isBlocked = try container.decodeIfPresent(Bool.self, forKey: .isBlocked) ?? false
    }
}
