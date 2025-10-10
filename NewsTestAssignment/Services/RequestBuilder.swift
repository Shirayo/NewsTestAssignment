//
//  RequestBuilder.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import SwiftUI

struct RequestBuilder {
    private var urlComponents: URLComponents
    private var httpMethod: HTTPMethod = .get
    private var header: [String: String] = [:]
    private var body: Data? = nil
    
    init(path: String) {
        var components = URLComponents()
        components.path = path
        self.urlComponents = components
    }
}

extension RequestBuilder {
    
    func httpMethod(_ method: HTTPMethod) -> RequestBuilder {
        var copy = self
        copy.httpMethod = method
        return copy
    }
    
    func header(_ header: [String: String]) -> RequestBuilder {
        var copy = self
        copy.header = header
        return copy
    }
    
    func body<T: Encodable>(_ encodable: T) -> RequestBuilder {
        var copy = self
        copy.body = try? JSONEncoder().encode(encodable)
        return copy
    }
    
    func queryItem(name: String, value: String) -> RequestBuilder {
        var copy = self
        var items = urlComponents.queryItems ?? []
        items.append(.init(name: name, value: value))
        copy.urlComponents.queryItems = items
        return copy
    }
    
    func makeRequest(baseUrl: URL?) throws -> URLRequest? {
        guard let baseUrl, let finalUrl = urlComponents.url(relativeTo: baseUrl) else {
            return nil
        }
        
        var request = URLRequest(url: finalUrl)
        request.httpMethod = httpMethod.rawValue
        header.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        request.httpBody = body
        
        return request
    }
}
