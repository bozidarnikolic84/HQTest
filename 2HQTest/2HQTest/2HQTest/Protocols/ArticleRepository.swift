//
//  Article.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//
import Foundation

protocol ArticleRepository {
    func fetchArticles() async throws -> [Article]
}
