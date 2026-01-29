//
//  ArticleDetailsView.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 28. 1. 2026..
//

import SwiftUI

struct ArticleDetailsView: View {
    @StateObject private var viewModel: ArticleDetailViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text(viewModel.article.title)
                        .font(.headline)
                }.padding(20)
                
                HStack {
                    Spacer()
                    Text("Author: \(viewModel.user?.name ?? "")")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .padding(.trailing)
                }
                
                HStack {
                    Spacer()
                    Text("Email: \(viewModel.user?.name ?? "")")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .padding(.trailing)
                }
                
                HStack {
                    Spacer()
                    Text("Company: \(viewModel.user?.company.name ?? "")")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .padding(.trailing)
                }
                
                HStack {
                    Text(viewModel.article.body)
                        .font(.footnote)
                        .padding(.leading)
                    Spacer()
                }.padding(5)
                
                List {
                    if viewModel.isLoading {
                        ProgressView("Loading Comments...")
                    } else if let errorMessage = viewModel.errorMessage {
                        Text("Error: \(errorMessage)")
                            .foregroundColor(.red)
                    } else {
                        Section("Comments: \(viewModel.comments.count)") {
                            ForEach(viewModel.comments) { comment in
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(comment.name)
                                            .font(.headline)
                                        Text(comment.email)
                                            .font(.subheadline)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        viewModel.article.isBookmarked = !viewModel.article.isBookmarked
                    }) {
                        Label("Bookmark", systemImage: viewModel.article.isBookmarked ? "bookmark.fill" : "bookmark")
                    }
                }
            }
            
        }
        .task { // This task is automatically cancelled when the view disappears
            await viewModel.loadComments()
        }
    }
    
    init(article: ArticleApp, user: User?, fetchCommentsUseCase: FetchCommentsUseCase) {
        _viewModel = StateObject(wrappedValue: ArticleDetailViewModel(article: article, user: user, fetchCommentsUseCase: fetchCommentsUseCase))
    }
}

#Preview {
    let article = ArticleApp(article: Article(id: 1, userId: 1, title: "Hello", body: "World"))
    let user = User(id: 1, name: "bozidar", username: "boza", email: "bozidar@gmail.com", address: Address(street: "Milutina bojica 1", suite: "23", city: "Nis", zipcode: "18000", geo: Geo(lat: "31.3123", lng: "21.4232")), phone: "+385123456789", company: Company(name: "Example Company", catchPhrase: "Example", bs: "tst"))
    
    let commentRepository = CommentRepositoryImpl()
    let commentUseCase = FetchCommentsUseCaseImpl(repository: commentRepository)
    
    ArticleDetailsView(article: article, user: user, fetchCommentsUseCase: commentUseCase)
}
