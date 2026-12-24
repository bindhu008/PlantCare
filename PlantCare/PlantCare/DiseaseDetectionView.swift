//
//  DiseaseDetectionView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct DiseaseDetectionView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "camera.macro")
                    .font(.system(size: 65))
                    .foregroundStyle(.green)

                Text("Plant Disease Detection")
                    .font(.title2)
                    .bold()

                Text("Take or upload a plant leaf photo to check for possible diseases.")

                Button("Select Plant Image") {
                    // Image picker will be added next.
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
            }
            .padding()
            .navigationTitle("Disease Detection")
        }
    }
}

