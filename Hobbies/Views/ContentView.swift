//
//  ContentView.swift
//  Hobbies
//
//  Created by Weeraphot Bumbaugh on 9/15/25.
//
import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var ctx

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Hobby.createdAt, ascending: false)],
        animation: .default
    )
    private var hobbies: FetchedResults<Hobby>
    
    @State private var userFullName: String = ""
    @State private var userOccupation: String = ""
    @State private var userEmail: String = ""
    @State private var newHobby: String = ""
    @State private var showSummary = false
    
    var body: some View {
        NavigationStack{
            
            VStack(spacing: 24){
                
                VStack(spacing: 16){
                    Text("Name:")
                    TextField("Enter your name", text: $userFullName)
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(16)
                    Text("Occupation:")
                    TextField("Enter your occupation", text: $userOccupation)
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(16)
                    Text("Email:")
                    TextField("Enter your email", text: $userEmail)
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(16)
                }
                .padding(20)
                .background(Color.blue.opacity(0.3))
                .cornerRadius(16)
                .shadow(radius: 8)
                .padding(.horizontal, 24)
                
                VStack{
                    Text("Hobbies:")
                    VStack{
                        if hobbies.isEmpty {
                            Text("Get a hobby!")
                        } else {
                            hobbiesList
                        }
                    }
                    .cornerRadius(16)
                    
                    HStack {
                        TextField("Enter new hobby", text: $newHobby)
                            .padding(8)
                            .background(Color.white)
                            .cornerRadius(16)
                            .onSubmit { addHobby() }

                        Button("Add Hobby") {
                            addHobby()
                        }
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: 150)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .cornerRadius(30)
                        .disabled(newHobby.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                    .padding(.vertical, 12)

                }
                .padding(8)
                .background(Color.green.opacity(0.3))
                .cornerRadius(16)
                .shadow(radius: 8)
                .padding(.horizontal, 24)
                
                Button("View Summary"){
                    showSummary = true
                }
                .font(.system(size: 24, weight: .medium))
                .foregroundColor(.white)
                .frame(maxWidth: 310)
                .padding(20)
                .background(Color.purple)
                .cornerRadius(30)

                NavigationLink(
                    destination: SummaryView(
                        name: userFullName,
                        occupation: userOccupation,
                        email: userEmail,
                        hobbies: hobbies.compactMap { ($0.name ?? "").trimmingCharacters(in: .whitespacesAndNewlines) }
                            .filter { !$0.isEmpty }
                    ),
                    isActive: $showSummary
                ) { EmptyView() }
                .hidden()

                
            } // Big VStack
            .navigationTitle(Text("Profile Management"))
            
        } // NavigationStack
    }

    private var hobbiesList: some View {
        List {
            ForEach(hobbies) { hobby in
                Button {
                } label: {
                    HobbyRow(hobby: hobby)
                }
                .buttonStyle(.plain)
            }
            .onDelete(perform: deleteItems)
        }
        .listStyle(.insetGrouped)
    }
    
    private func deleteItems(at offsets: IndexSet) {
        offsets.map { hobbies[$0] }.forEach(ctx.delete)
        try? ctx.save()
    }
    
    private func addHobby() {
        let name = newHobby.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty else { return }

        let hobby = Hobby(context: ctx)
        hobby.name = name
        hobby.createdAt = Date()

        do {
            try ctx.save()
            newHobby = ""
        } catch {
            print("Failed to save hobby:", error.localizedDescription)
        }
    }

}

private struct HobbyRow: View {
    @ObservedObject var hobby: Hobby

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(hobby.name ?? "")
                .font(.headline)
                .lineLimit(1)
        }
        .contentShape(Rectangle())
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)

}
