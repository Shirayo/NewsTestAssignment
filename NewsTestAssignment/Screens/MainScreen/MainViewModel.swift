//
//  MainViewModel.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 09/10/2025.
//

import Foundation
import Combine
import SwiftUI

final class MainViewModel: ObservableObject {
    @Published var items: [FeedItem] = []
    @Published var blocked: [Article] = []
    @Published var favourites: [Article] = []
    @Published var isLoading: Bool = true
    var page = 1
    var newsService: NewsServiceProtocol
    var adsService: AdSserviceProtocol
    var storageService: NewsStorageProtocol
    var alertManager: AlertManagerProtocol
    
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
    
    init(
        newsService: NewsServiceProtocol = NewsService(),
        adsService: AdSserviceProtocol = AdsService(),
        storageService: NewsStorageProtocol = NewsStorage(),
        alertManager: AlertManagerProtocol
    ) {
        self.newsService = newsService
        self.adsService = adsService
        self.storageService = storageService
        self.alertManager = alertManager
        self.favourites = storageService.getFavourites()
        self.blocked = storageService.getBlocked()
        
    }
    
    func fetchCells(showLoading: Bool = false) async {
        if showLoading {
            changeLoadingState(to: true)
            resetFeed()
        } else {
            resetPage()
        }
        do {
            async let newsTask = newsService.fetchNews(page: page)
            async let adsTask = adsService.fetchAds()
            let (news, ads) = try await (newsTask, adsTask)

            let filterdNews = syncNewsWithClient(news: news.response.results)
            distributeFeed(news: filterdNews, ads: ads.results)
            
            changeLoadingState(to: false)
        } catch(let error as NetworkError) {
            alertManager.showAlert(.init(title: "Error", message: error.errorDescription))
        }
        catch {
            alertManager.showAlert(.init(title: "Error", message: LocalizedStringKey(error.localizedDescription)))
        }
    }
    
    func changeLoadingState(to value: Bool) {
        withAnimation {
            isLoading = value
        }
    }
    
    func toggleFavourite(_ article: Article) {
        storageService.toggleFavourite(article)
        if let index = items.firstIndex(where: { $0.id == article.id}) {
            var copy = article
            copy.isFavourite = storageService.isFavourite(article.id)
            withAnimation {
                items[index] = .article(copy)
            }
        }
        withAnimation {
            favourites = storageService.getFavourites()
            blocked = storageService.getBlocked()
        }
    }
    
    func toggleBlock(_ article: Article) {
        storageService.toggleBlocked(article)
        if let index = items.firstIndex(where: { $0.id == article.id}) {
            var copy = article
            copy.isBlocked = storageService.isBlocked(article.id)
            withAnimation {
                items[index] = .article(copy)
            }
        }
        withAnimation {
            favourites = storageService.getFavourites()
            blocked = storageService.getBlocked()
        }
    }
    
    private func resetFeed() {
        items = []
        resetPage()
    }
    
    private func resetPage() {
        page = 1
    }
        
    func fetchNextPage() async {
        guard !items.isEmpty else { return }
        page += 1
        print("loading page \(page)")
        do {
            let news = try await newsService.fetchNews(page: page)
            let filterdNews = syncNewsWithClient(news: news.response.results)
            filterdNews.forEach { article in
                if !items.contains(where: { $0.id == article.id }) {
                    items.append(.article(article))
                }
            }
        } catch(let error as NetworkError) {
            alertManager.showAlert(.init(title: "Error", message: error.errorDescription))
        } catch {
            alertManager.showAlert(.init(title: "Error", message: LocalizedStringKey(error.localizedDescription)))
        }
    }
    
    func showBlockAlert(article: Article) {
        alertManager.showBlockAlert(isBlock: !article.isBlocked) { [weak self] in
            self?.toggleBlock(article)
        }
    }
    
    func openLink(_ webUrl: String) {
        guard let url = URL(string: webUrl) else {
            return
        }
        UIApplication.shared.open(url) { [weak self] succeed in
            if !succeed {
                self?.alertManager.showBrokenLinkAlert()
            }
        }
    }
    
    private func syncNewsWithClient(news: [Article]) -> [Article] {
        return news
            .map {
                var copy = $0
                copy.isFavourite = storageService.isFavourite($0.id)
                copy.isBlocked = storageService.isBlocked($0.id)
                return copy
            }
    }
    
    private func distributeFeed(news: [Article], ads: [AdItem]) {
        var adIndex = 0
        var itemsToAppend: [FeedItem] = []
        for index in 0..<news.count {
            if index % 3 == 2, adIndex < ads.count  {
                itemsToAppend.append(.ad(ads[adIndex]))
                adIndex += 1
            } else {
                itemsToAppend.append(.article(news[index]))
            }
        }
        withAnimation {
            items = itemsToAppend
        }
    }
}
