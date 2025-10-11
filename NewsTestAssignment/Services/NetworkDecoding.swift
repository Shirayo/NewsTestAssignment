//
//  NetworkDecoding.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

protocol NetworkDecoding {
    func decode<T: Decodable>(_ data: Data, as type: T.Type) -> T?
}

extension NetworkDecoding {
    func decode<T: Decodable>(_ data: Data, as type: T.Type) -> T? {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(type, from: data)
    }
}
