//
//  UserRepoProtocol.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

protocol UserRepoProtocol {
    func fetchUsers() async throws -> [User]
    func fetchUserDetails(id: Int) async throws -> User
}

class UserRepo : UserRepoProtocol{
    
    
    private var networkClinet : NetworkClientProtocol
    
    init(networkClinet: NetworkClientProtocol) {
        self.networkClinet = networkClinet
    }
    
    func fetchUsers() async throws -> [User] {
        return try await networkClinet.request(UserAPI.getUsers, responseType: [User].self)
    }
    
    func fetchUserDetails(id: Int) async throws -> User {
        return try await networkClinet.request(UserAPI.getUserDetails(id: id), responseType: User.self)
    }
}
