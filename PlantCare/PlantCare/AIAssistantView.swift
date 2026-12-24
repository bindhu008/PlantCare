//
//  AIAssistantView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//

import SwiftUI

struct AIAssistantView: View {

    @State private var question = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 60))
                    .foregroundStyle(.green)

                Text("AI Plant Assistant")
                    .font(.title2)
                    .bold()

                TextField(
                    "Ask something about plants...",
                    text: $question
                )
                .textFieldStyle(.roundedBorder)

                Button("Ask AI") {
                    // AI service will be connected next.
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)

                Text("Ask questions about plant care, sunlight and watering.")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("AI Assistant")
        }
    }
}
