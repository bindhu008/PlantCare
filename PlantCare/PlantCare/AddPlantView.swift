//
//  AddPlantView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct AddPlantView: View {

    @Environment(\.dismiss) var dismiss

    var onSave: (Plant) -> Void

    @State private var name = ""
    @State private var category = "Indoor"
    @State private var wateringDays = 3
    @State private var sunlight = "Indirect sunlight"

    var body: some View {
        NavigationStack {
            Form {
                Section("Plant Information") {

                    TextField("Plant Name", text: $name)

                    Picker("Category", selection: $category) {
                        Text("Indoor").tag("Indoor")
                        Text("Outdoor").tag("Outdoor")
                        Text("Medicinal").tag("Medicinal")
                        Text("Flowering").tag("Flowering")
                    }

                    Stepper(
                        "Water every \(wateringDays) days",
                        value: $wateringDays,
                        in: 1...30
                    )

                    Picker("Sunlight", selection: $sunlight) {
                        Text("Direct sunlight").tag("Direct sunlight")
                        Text("Indirect sunlight").tag("Indirect sunlight")
                        Text("Low sunlight").tag("Low sunlight")
                    }
                }

                Button("Save Plant") {
                    let plant = Plant(
                        name: name,
                        category: category,
                        wateringDays: wateringDays,
                        lastWatered: Date(),
                        sunlight: sunlight
                    )

                    onSave(plant)
                    dismiss()
                }
                .disabled(name.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ).isEmpty)
            }
            .navigationTitle("Add New Plant")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}
