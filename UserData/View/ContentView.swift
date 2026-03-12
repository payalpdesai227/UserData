//
//  ContentView.swift
//  UserData
//
//  Created by Payal Desai on 3/11/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
   

        @State var viewModel: UserViewModel

        var body: some View {

            NavigationView {

                List(viewModel.users, id: \.id) { user in
                    VStack(alignment: .leading) {
                        Text(user.name)
                        Text(user.email)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                .navigationTitle("Users")
            }
            .onAppear {
                viewModel.loadUsers()
            }
        }
}

