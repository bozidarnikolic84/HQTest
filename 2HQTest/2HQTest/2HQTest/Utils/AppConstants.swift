//
//  AppConstants.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import Foundation
import SwiftUI

struct AppConstants {
    
    struct API {
        static let baseURL: String =  "https://jsonplaceholder.typicode.com"
        static let postsURL: String = baseURL + "/posts"
        static let usersURL: String = baseURL + "/users"
        
        static func commentsURL(postId: String) -> String {
            "\(baseURL)/comments?postId=\(postId)"
        }
    }
}

