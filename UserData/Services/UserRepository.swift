//
//  UserRepository.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//

/* Repository Layer (OCP + DIP)

Repository handles data source logic.

If later users come from CoreData, you can add new repository without changing ViewModel (OCP).*/

protocol UserRepositoryProtocol {
    func getUsers() async throws -> [User]
}

class UserRepository: UserRepositoryProtocol {
    private let apiClient: APIClientProtocol

       init(apiClient: APIClientProtocol) {
           self.apiClient = apiClient
       }

       func getUsers() async throws -> [User] {
           try await apiClient.fetchUsers()
       }
}
class UserRepository2: UserRepositoryProtocol {
    private let apiClient: APIClientProtocol

       init(apiClient: APIClientProtocol) {
           self.apiClient = apiClient
       }

       func getUsers() async throws -> [User] {
           try await apiClient.fetchUsers()
       }
}
