//
//  _HQTestApp.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import SwiftUI

@main
struct HQTestApp: App {
    var body: some Scene {
        WindowGroup {
            let articleRepository = ArticleRepositoryImpl()
            let userRepository = UserRepositoryImpl()
            let articleUseCase = FetchArticlesUseCaseImpl(repository: articleRepository)
            let userUseCase = FetchUsersUseCaseImpl(repository: userRepository)
            let commentRepository = CommentRepositoryImpl()
            let commentUseCase = FetchCommentsUseCaseImpl(repository: commentRepository)
            
            let viewModel = ArticlesViewModel(fetchArticlesUseCase: articleUseCase, fetchUsersUseCase: userUseCase, fetchCommentsUseCase: commentUseCase)
            ArticlesView(viewModel: viewModel)
        }
    }
}
