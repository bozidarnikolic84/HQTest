//
//  ArticlesView.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import SwiftUI

struct ArticlesView: View {
    
    @StateObject private var viewModel: ArticlesViewModel
    @State private var searchText = ""
    @State private var isBookmarked = false
    
    var filteredArticles: [ArticleApp] {
        if searchText.isEmpty {
            if isBookmarked {
                return viewModel.articles.filter{$0.isBookmarked == isBookmarked}
            } else {
                return viewModel.articles
            }
        } else {
            if isBookmarked {
                return viewModel.articles.filter{$0.title.localizedStandardContains(searchText) || $0.body.localizedStandardContains(searchText)}
                    .filter{$0.isBookmarked == isBookmarked}
            } else {
                return viewModel.articles.filter {$0.title.localizedStandardContains(searchText) || $0.body.localizedStandardContains(searchText)}
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                if viewModel.isLoading {
                    ProgressView("Loading Article...")
                } else if let errorMessage = viewModel.errorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                } else {
                    ForEach(filteredArticles) { article in
                        NavigationLink(destination: ArticleDetailsView(article: article, user: viewModel.getAuthor(forUserId: article.userId), fetchCommentsUseCase: viewModel.fetchCommentsUseCase)) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(article.title)
                                        .font(.headline)
                                    Text(viewModel.authorName(forUserId: article.userId))
                                        .font(.subheadline)
                                }
                                Spacer()
                                VStack {
                                    Image(systemName: article.isBookmarked ? "bookmark.fill" : "bookmark")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Articles")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search for a article")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        isBookmarked = !isBookmarked
                    }) {
                        Label("Bookmark", systemImage: isBookmarked ? "bookmark.fill" : "bookmark")
                    }
                }
            }
            
        }
        .task { // This task is automatically cancelled when the view disappears
            await viewModel.loadData()
        }
    }
    
    init(viewModel: ArticlesViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
}

#Preview {
    let articleRepository = ArticleRepositoryImpl()
    let userRepository = UserRepositoryImpl()
    let articleUseCase = FetchArticlesUseCaseImpl(repository: articleRepository)
    let userUseCase = FetchUsersUseCaseImpl(repository: userRepository)
    let commentRepository = CommentRepositoryImpl()
    let commentUseCase = FetchCommentsUseCaseImpl(repository: commentRepository)
    
    let viewModel = ArticlesViewModel(fetchArticlesUseCase: articleUseCase, fetchUsersUseCase: userUseCase, fetchCommentsUseCase: commentUseCase)
    
    ArticlesView(viewModel: viewModel)
}
