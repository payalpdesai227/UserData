//
//  APIClient.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//


//API Layer (SRP + DIP)
//Protocol (Abstraction)
//SRP: APIClient only does networking
//DIP: ViewModel depends on APIClientProtocol, not APIClient directly


import Foundation

protocol APIClientProtocol {
    func fetchUsers() async throws -> [User]
}

class APIClient: APIClientProtocol {
    func fetchUsers() async throws -> [User] {

            let url = URL(string: "https://jsonplaceholder.typicode.com/users")!

            let (data, _) = try await URLSession.shared.data(from: url)

            return try JSONDecoder().decode([User].self, from: data)
        }
}
