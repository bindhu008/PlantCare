//
//  Plant.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//

import Foundation

struct Plant: Identifiable {
    let id = UUID()
    var name: String
    var category: String
    var wateringDays: Int
    var lastWatered: Date
    var sunlight: String

    var nextWatering: Date {
        Calendar.current.date(
            byAdding: .day,
            value: wateringDays,
            to: lastWatered
        ) ?? lastWatered
    }

    var needsWater: Bool {
        nextWatering <= Date()
    }
}

