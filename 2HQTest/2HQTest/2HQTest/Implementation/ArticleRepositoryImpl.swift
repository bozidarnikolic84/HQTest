//
//  ArticleImple.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//

import Foundation

struct ArticleRepositoryImpl: ArticleRepository {

    func fetchArticles() async throws -> [Article] {
        return try await NetworkManager.shared.fetchData(from: AppConstants.API.postsURL)
    }
}
