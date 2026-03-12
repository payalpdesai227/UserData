//
//  UserViewModel.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//

/* ViewModel (MVVM + SOLID)

SRP: ViewModel only manages UI logic
DIP: depends on protocol, not concrete class*/

import SwiftUI
//import Foundation
@MainActor
@Observable
class UserViewModel {

     var users: [User] = []
     var isLoading = false

    private let fetchUsersUseCase: FetchUsersUseCaseProtocol

    init(fetchUsersUseCase: FetchUsersUseCaseProtocol) {
        self.fetchUsersUseCase = fetchUsersUseCase
    }

    func loadUsers() {

        isLoading = true

        Task {
            do {
                users = try await fetchUsersUseCase.execute()
                isLoading = false
            } catch {
                isLoading = false
                print(error)
            }
        }
    }
}
