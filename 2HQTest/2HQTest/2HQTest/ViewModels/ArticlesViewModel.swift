//
//  ArticlesViewModel.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import Foundation
import Combine

class ArticlesViewModel: ObservableObject {
    
    @Published var articles: [ArticleApp] = []
    @Published var users: [User] = []
    
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    private let fetchArticlesUseCase: FetchArticlesUseCase
    private let fetchUsersUseCase: FetchUsersUseCase
    let fetchCommentsUseCase: FetchCommentsUseCase
    
    init(fetchArticlesUseCase: FetchArticlesUseCase, fetchUsersUseCase: FetchUsersUseCase, fetchCommentsUseCase: FetchCommentsUseCase) {
        self.fetchArticlesUseCase = fetchArticlesUseCase
        self.fetchUsersUseCase = fetchUsersUseCase
        self.fetchCommentsUseCase = fetchCommentsUseCase
    }
    
    
    @MainActor // Ensures UI updates are on the main thread
    func loadArticles() async {
        isLoading = true
        errorMessage = nil
        do {
            let articlesTmp: [Article] = try await fetchArticlesUseCase.execute()
            for article in articlesTmp {
                articles.append(ArticleApp(article: article))
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func loadUsers() async {
        isLoading = true
        errorMessage = nil
        do {
            users = try await fetchUsersUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func loadData() async {
        await loadUsers()
        await loadArticles()
    }
    
    func authorName(forUserId userId: Int) -> String {
        users.first(where: { $0.id == userId })?.name ?? ""
    }
    
    func getAuthor(forUserId userId: Int) -> User? {
        users.first(where: { $0.id == userId })
    }
}
