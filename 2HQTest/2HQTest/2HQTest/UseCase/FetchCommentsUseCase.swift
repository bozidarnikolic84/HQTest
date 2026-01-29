//
//  FetchCommentsUseCase.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//

import Foundation

protocol FetchCommentsUseCase {
    func execute(postId: Int) async throws -> [Comment]
}

class FetchCommentsUseCaseImpl: FetchCommentsUseCase {
    private let repository: CommentRepository

    init(repository: CommentRepository) {
        self.repository = repository
    }

    func execute(postId: Int) async throws -> [Comment] {
        // Apply business rules if any
        return try await repository.fetchComments(postId: postId)
    }
}
