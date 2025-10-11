//
//  NewsStorage.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import Foundation

protocol NewsStorageProtocol {
    func toggleFavourite(_ article: Article)
    func toggleBlocked(_ article: Article)
    
    func getFavourites() -> [Article]
    func getBlocked() -> [Article]
    
    func isFavourite(_ id: String) -> Bool
    func isBlocked(_ id: String) -> Bool
}

class NewsStorage: NewsStorageProtocol {
    private let favouritesFile = "favorites.json"
    private let blockedFile = "blocked.json"
    private var favourites: [Article] = []
    private var blocked: [Article] = []
    
    init() {
        favourites = load(from: favouritesFile)
        blocked = load(from: blockedFile)
    }
    
    func toggleFavourite(_ article: Article) {
        if let index = favourites.firstIndex(where: { $0.id == article.id }) {
            favourites.remove(at: index)
        } else {
            var copy = article
            copy.isFavourite = true
            favourites.append(copy)
        }
        save(favourites, to: favouritesFile)
    }
    
    func toggleBlocked(_ article: Article) {
        var copy = article
        if let index = blocked.firstIndex(where: { $0.id == article.id}) {
            blocked.remove(at: index)
            copy.isBlocked = false
            if isFavourite(copy.id), let favIndex = favourites.firstIndex(where: { $0.id == article.id}) {
                favourites[favIndex] = copy
            }
        } else {
            var copy = article
            copy.isBlocked = true
            if isFavourite(copy.id), let favIndex = favourites.firstIndex(where: { $0.id == article.id}) {
                favourites[favIndex] = copy
            }
            blocked.append(copy)
        }
        
        save(blocked, to: blockedFile)
    }
    
    func getFavourites() -> [Article] {
        favourites
    }
    
    func getBlocked() -> [Article] {
        blocked
    }
    
    func isFavourite(_ id: String) -> Bool {
        favourites.contains(where: { $0.id == id })
    }
    
    func isBlocked(_ id: String) -> Bool {
        blocked.contains(where: { $0.id == id })
    }
    
    
    private func fileURL(for fileName: String) -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent(fileName)
    }
    
    private func load(from fileName: String) -> [Article] {
        let url = self.fileURL(for: fileName)
        guard let data = try? Data(contentsOf: url) else { return [] }
        return (try? JSONDecoder().decode([Article].self, from: data)) ?? []
    }
    
    private func save(_ items: [Article], to fileName: String) {
        let url = fileURL(for: fileName)
        if let data = try? JSONEncoder().encode(items) {
            try? data.write(to: url)
        }
    }
}
