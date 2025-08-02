//
//  UserDetailsView.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 03/08/2025.
//

import SwiftUI

struct UserDetailView: View {
    let userId: Int
    @StateObject private var viewModel = DIContainer.shared.makeUserListViewModel()

    var body: some View {
        ScrollView {
            if viewModel.isLoading {
                ProgressView()
            } else if let user = viewModel.selectedUser {
                VStack(alignment: .leading, spacing: 12) {
                    Group {
                        Text("👤 Name: \(user.name)")
                        Text("🧑‍💼 Username: \(user.username)")
                        Text("📧 Email: \(user.email)")
                        Text("📞 Phone: \(user.phone)")
                        Text("🌐 Website: \(user.website)")
                    }

                    Divider()

                    Group {
                        Text("🏠 Address")
                            .font(.headline)
                        Text("Street: \(user.address.street)")
                        Text("Suite: \(user.address.suite)")
                        Text("City: \(user.address.city)")
                        Text("Zipcode: \(user.address.zipcode)")
                    }

                    Divider()

                    Group {
                        Text("🏢 Company")
                            .font(.headline)
                        Text("Name: \(user.company.name)")
                        Text("Catch Phrase: \(user.company.catchPhrase)")
                        Text("BS: \(user.company.bs)")
                    }
                }
                .padding()
                .navigationTitle("User Details")
            } else if let error = viewModel.errorMessage {
                Text("Error: \(error)")
                    .foregroundColor(.red)
            }
        }
        .task {
            await viewModel.fetchUserDetails(id: userId)
        }
    }
}
