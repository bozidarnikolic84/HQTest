//
//  Comment.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import Foundation

struct Comment: Codable, Identifiable {
    var id: Int
    var postId: Int
    var name: String
    var email: String
    var body: String
}
