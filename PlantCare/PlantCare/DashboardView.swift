//
//  DashboardView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct DashboardView: View {

    @Binding var plants: [Plant]

    @State private var showAddPlant = false

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // Welcome Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to PlantCare 🌱")
                            .font(.largeTitle)
                            .bold()

                        Text("Take care of your green friends!")
                            .foregroundStyle(.secondary)
                    }

                    // Statistics Section
                    HStack(spacing: 15) {

                        statisticCard(
                            title: "Total Plants",
                            value: "\(plants.count)",
                            symbol: "leaf.fill"
                        )

                        statisticCard(
                            title: "Water Due",
                            value: "\(plants.filter { $0.needsWater }.count)",
                            symbol: "drop.fill"
                        )
                    }

                    // My Plants Heading
                    HStack {

                        Text("My Plants")
                            .font(.title2)
                            .bold()

                        Spacer()

                        Button {
                            showAddPlant = true
                        } label: {
                            Label("Add Plant", systemImage: "plus")
                        }
                    }

                    // Plant List
                    if plants.isEmpty {

                        ContentUnavailableView(
                            "No Plants Yet",
                            systemImage: "leaf",
                            description: Text("Add your first plant!")
                        )

                    } else {

                        ForEach(plants.indices, id: \.self) { index in

                            VStack(alignment: .leading, spacing: 12) {

                                HStack {

                                    Image(systemName: "leaf.fill")
                                        .foregroundStyle(.green)

                                    Text(plants[index].name)
                                        .font(.headline)

                                    Spacer()

                                    Text(plants[index].category)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Text("Sunlight: \(plants[index].sunlight)")

                                Text(
                                    "Water every \(plants[index].wateringDays) days"
                                )

                                Text(
                                    "Next watering: \(plants[index].nextWatering.formatted(date: .abbreviated, time: .omitted))"
                                )
                                .font(.subheadline)

                                Button {
                                    plants[index].lastWatered = Date()
                                } label: {
                                    Label(
                                        "Mark as Watered",
                                        systemImage: "drop.fill"
                                    )
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.green)
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.green.opacity(0.08))
                            .clipShape(
                                RoundedRectangle(cornerRadius: 15)
                            )
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("PlantCare")
            .sheet(isPresented: $showAddPlant) {

                AddPlantView { newPlant in
                    plants.append(newPlant)
                }
            }
        }
    }

    // Statistics Card
    func statisticCard(
        title: String,
        value: String,
        symbol: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            Image(systemName: symbol)
                .foregroundStyle(.green)

            Text(value)
                .font(.title)
                .bold()

            Text(title)
                .font(.caption)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.green.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}

#Preview {
    DashboardView(
        plants: .constant([
            Plant(
                name: "Money Plant",
                category: "Indoor",
                wateringDays: 3,
                lastWatered: Date(),
                sunlight: "Indirect sunlight"
            )
        ])
    )
}
