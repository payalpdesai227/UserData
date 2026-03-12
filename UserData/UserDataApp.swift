//
//  UserDataApp.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//

import SwiftUI
import CoreData

@main
struct UserDataApp: App {
    var body: some Scene {
        let apiClient = APIClient()
        let repository = UserRepository(apiClient: apiClient)
        let useCase = FetchUsersUseCase(repository: repository)
        let viewModel = UserViewModel(fetchUsersUseCase: useCase)
        
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
