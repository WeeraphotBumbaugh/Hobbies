//
//  SummaryView.swift
//  Hobbies
//
//  Created by Weeraphot Bumbaugh on 9/21/25.
//
import SwiftUI

struct SummaryView: View {
    let name: String
    let occupation: String
    let email: String
    let hobbies: [String]

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Profile card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Profile Summary")
                        .font(.title2).bold()

                    Group {
                        Labeled(label: "Name", value: name.isEmpty ? "—" : name)
                        Labeled(label: "Occupation", value: occupation.isEmpty ? "—" : occupation)
                        Labeled(label: "Email", value: email.isEmpty ? "—" : email)
                    }
                }
                .padding(20)
                .background(.thinMaterial)
                .cornerRadius(16)
                .shadow(radius: 8)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Hobbies")
                        .font(.title3).bold()

                    if hobbies.isEmpty {
                        Text("• None yet")
                            .foregroundStyle(.secondary)
                    } else {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(hobbies, id: \.self) { hobby in
                                Text("• \(hobby)")
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.9)
                            }
                        }
                    }
                }
                .padding(20)
                .background(.thinMaterial)
                .cornerRadius(16)
                .shadow(radius: 8)

                Button {
                    dismiss()
                } label: {
                    Text("Go Back")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.purple)
                        .cornerRadius(30)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
        }
        .navigationTitle("Profile Summary")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct Labeled: View {
    let label: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.body)
        }
    }
}
