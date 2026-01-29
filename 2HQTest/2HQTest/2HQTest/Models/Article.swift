//
//  Post.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import Foundation

struct Article: Codable {
    let id : Int
    let userId : Int
    let title : String
    let body : String
}

struct ArticleApp: Identifiable {
    var id: Int
    var userId: Int
    var title: String
    var body: String
    var isBookmarked: Bool = false
    
    init(article: Article) {
        self.id = article.id
        self.userId = article.userId
        self.title = article.title
        self.body = article.body
    }
}
