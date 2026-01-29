//
//  ArticleDetailViewModel.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import Foundation
import Combine

class ArticleDetailViewModel: ObservableObject {
    
    @Published var article: ArticleApp
    @Published var user: User?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var comments: [Comment] = []
    private let fetchCommentsUseCase: FetchCommentsUseCase
    
    init(article: ArticleApp, user: User?, fetchCommentsUseCase: FetchCommentsUseCase) {
        self.article = article
        self.user = user
        self.fetchCommentsUseCase = fetchCommentsUseCase
    }
    
    @MainActor // Ensures UI updates are on the main thread
    func loadComments() async {
        isLoading = true
        errorMessage = nil
        do {
            comments = try await fetchCommentsUseCase.execute(postId: article.id)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
