//
//  MainTabView.swift
//  PlantCare
//
//  Created by iMac-26 on 24/12/26.
//


import SwiftUI

struct MainTabView: View {

    @State private var plants: [Plant] = [
        Plant(
            name: "Money Plant",
            category: "Indoor",
            wateringDays: 3,
            lastWatered: Date(),
            sunlight: "Indirect sunlight"
        ),
        Plant(
            name: "Aloe Vera",
            category: "Medicinal",
            wateringDays: 7,
            lastWatered: Date(),
            sunlight: "Bright sunlight"
        ),
        Plant(
            name: "Tulsi",
            category: "Medicinal",
            wateringDays: 2,
            lastWatered: Date(),
            sunlight: "Direct sunlight"
        )
    ]

    var body: some View {
        TabView {

            DashboardView(plants: $plants)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            MyPlantsView(plants: $plants)
                .tabItem {
                    Label("My Plants", systemImage: "leaf.fill")
                }

            DiseaseDetectionView()
                .tabItem {
                    Label("Disease", systemImage: "camera.fill")
                }

            AIAssistantView()
                .tabItem {
                    Label("AI Assistant", systemImage: "sparkles")
                }

            WeatherView()
                .tabItem {
                    Label("Weather", systemImage: "cloud.sun.fill")
                }
        }
        .tint(.green)
    }
}
