//
//  AdResponse.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

struct AdResponseModel: Codable {
    var results: [AdItem]
}

struct AdItem: Codable, Identifiable, Equatable, Hashable {
    let id: Int
    let title: String
    let titleSymbol: String?
    let subtitle: String?
    let buttonTitle: String
    let buttonSymbol: String?
    let navigation: NavigationType
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case title = "title"
        case titleSymbol = "title_symbol"
        case subtitle = "subtitle"
        case buttonTitle = "button_title"
        case buttonSymbol = "button_symbol"
        case navigation = "navigation"
    }
}

enum NavigationType: String, Codable {
    case push
    case modal
    case fullScreen = "full_screen"
}
