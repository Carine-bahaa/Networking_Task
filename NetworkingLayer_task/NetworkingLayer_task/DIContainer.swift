//
//  DIContainer.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 03/08/2025.
//

import Foundation

class DIContainer{
    static let shared = DIContainer()
    
    lazy var apiConfiguration : APIConfiguration = {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com") else {
            fatalError("Invalid Base URL")
        }
        return DefaultAPIConfiguration(baseURL: url, defaultHeaders: [:], TimeOutInterval: 30)
    }()
    
    lazy var networkClient : NetworkClientProtocol = {
        NetworkClient(configuration: apiConfiguration, urlSession: .shared)
    }()
    
    lazy var userRepository : UserRepoProtocol = {
        UserRepo(networkClinet: networkClient)
    }()
    
    @MainActor func makeUserListViewModel() -> UserListViewModel{
        UserListViewModel(userRepo: userRepository)
    }
    private init() {}
}
 
