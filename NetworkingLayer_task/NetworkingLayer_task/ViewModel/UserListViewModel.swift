//
//  UserListViewModel.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 03/08/2025.
//

import Foundation
import Combine

@MainActor
class UserListViewModel : ObservableObject{
    @Published var users: [User] = []
    @Published var selectedUser: User? = nil
    @Published var isLoading : Bool = false
    @Published var errorMessage : String?
    
    private let userRepo : UserRepoProtocol
    private let cancellable : Set<AnyCancellable> = []
    
    init( userRepo: UserRepoProtocol) {
        self.userRepo = userRepo
    }
    
    
    func fetchUsers( ) async {
        isLoading = true
        errorMessage = nil
        
        do{
            let fetchedUsers = try await userRepo.fetchUsers()
            self.users = fetchedUsers
        }catch{
            errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
    
    func fetchUserDetails(id: Int) async {
        isLoading = true
        errorMessage = nil
        
        do{
            let user = try await userRepo.fetchUserDetails(id: id)
            self.selectedUser = user
            
        }catch{
            errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
    
}
