//
//  Untitled.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//
/*
   UseCase Layer (Business Logic)

 UseCases are common in Clean Architecture.
 */
protocol FetchUsersUseCaseProtocol {
        func execute() async throws -> [User]
    }
class FetchUsersUseCase: FetchUsersUseCaseProtocol {

    private let repository: UserRepositoryProtocol

       init(repository: UserRepositoryProtocol) {
           self.repository = repository
       }

       func execute() async throws -> [User] {
           try await repository.getUsers()
       }
}
