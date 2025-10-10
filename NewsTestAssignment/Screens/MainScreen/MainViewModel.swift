//
//  MainViewModel.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 09/10/2025.
//

import Foundation
import Combine

final class MainViewModel: ObservableObject {
    @Published var items: [FeedItem] = []
    var page = 1
    var newsService = NewsService()
    var adsService = AdsService()
    
    enum FeedItem: Identifiable {
        case article(Article)
        case ad(AdItem)
        
        var id: String {
            switch self {
            case .ad(let item):
                return String(item.id)
            case .article(let item):
                return item.id
            }
        }
    }
    
    func fetchCells() async {
        do {
            let news = try await newsService.fetchNews()
            var ads = try await adsService.fetchAds()
            distributeFeed(news: news.response.results, ads: &ads.results)
        } catch(_ as NetworkError) {
            
        } catch {
            
        }
    }
    
    func resetFeed() {
        items = []
        page = 1
    }
    
    func loadMore() async {
        guard !items.isEmpty else { return }
        page += 1
        print("loading page \(page)")
        do {
            let news = try await newsService.fetchNews(page: page)
            news.response.results.forEach { items.append(.article($0)) }
        } catch(_ as NetworkError) {
            
        } catch {
            
        }    }
    
    private func distributeFeed(news: [Article], ads: inout [AdItem]) {
        for index in 0..<news.count {
            if index % 3 == 2, let ad = ads.first  {
                items.append(.ad(ad))
                ads.removeFirst()
            } else {
                items.append(.article(news[index]))
            }
        }
    }
}
