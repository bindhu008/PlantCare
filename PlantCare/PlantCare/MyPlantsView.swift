//
//  MyPlantsView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct MyPlantsView: View {

    @Binding var plants: [Plant]

    var body: some View {
        NavigationStack {
            List {
                ForEach(plants) { plant in

                    HStack(spacing: 15) {

                        Image(systemName: "leaf.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.green)

                        VStack(alignment: .leading, spacing: 5) {

                            Text(plant.name)
                                .font(.headline)

                            Text(plant.category)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text("Sunlight: \(plant.sunlight)")
                                .font(.caption)
                        }

                        Spacer()
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("My Plants 🌱")
        }
    }
}
