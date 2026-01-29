//
//  FetchArticlesUseCase.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//

import Foundation

protocol FetchArticlesUseCase {
    func execute() async throws -> [Article]
}

class FetchArticlesUseCaseImpl: FetchArticlesUseCase {
    private let repository: ArticleRepository

    init(repository: ArticleRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Article] {
        // Apply business rules if any
        return try await repository.fetchArticles()
    }
}
