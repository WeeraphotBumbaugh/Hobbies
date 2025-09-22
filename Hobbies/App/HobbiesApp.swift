//
//  HobbiesApp.swift
//  Hobbies
//
//  Created by Weeraphot Bumbaugh on 9/15/25.
//
import SwiftUI

@main
struct ProfileHobbies: App {
    let persistence = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistence.container.viewContext)
        }
    }
}
