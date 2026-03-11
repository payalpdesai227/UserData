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
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
