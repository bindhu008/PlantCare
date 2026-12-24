//
//  WeatherView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct WeatherView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "cloud.sun.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.orange)

                Text("Weather-Based Suggestions")
                    .font(.title2)
                    .bold()

                Text("Weather information and plant care suggestions will appear here.")

                Text("Weather service integration is coming next.")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Weather")
        }
    }
}

