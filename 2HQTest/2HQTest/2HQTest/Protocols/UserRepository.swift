//
//  UserRepository.swift
//  2HQTest
//
//  Created by Bozidar Nikolic on 29. 1. 2026..
//
import Foundation

protocol UserRepository {
    func fetchUsers() async throws -> [User]
}
