//
//  FetchUsersUseCase.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//

import Foundation

protocol FetchUsersUseCase {
    func execute() async throws -> [User]
}

class FetchUsersUseCaseImpl: FetchUsersUseCase {
    private let repository: UserRepository

    init(repository: UserRepository) {
        self.repository = repository
    }

    func execute() async throws -> [User] {
        // Apply business rules if any
        return try await repository.fetchUsers()
    }
}
