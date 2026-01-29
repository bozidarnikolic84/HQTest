//
//  CommentRepositoryImpl.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//
import Foundation

struct CommentRepositoryImpl: CommentRepository {

    func fetchComments(postId: Int) async throws -> [Comment] {
        return try await NetworkManager.shared.fetchData(from: AppConstants.API.commentsURL(postId: "\(postId)"))
    }
}
