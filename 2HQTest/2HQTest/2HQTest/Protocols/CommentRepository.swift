//
//  CommentRepository.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//
import Foundation

protocol CommentRepository {
    func fetchComments(postId: Int) async throws -> [Comment]
}
