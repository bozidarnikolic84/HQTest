//
//  UserRepositoryImpl.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//
import Foundation

struct UserRepositoryImpl: UserRepository {

    func fetchUsers() async throws -> [User] {
        return try await NetworkManager.shared.fetchData(from: AppConstants.API.usersURL)
    }
}
