//
// ContentView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

enum TabSelections {
    case home
    case favorites
    case settings
}

enum ThemeMode: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var label: String {
        switch self {
        case .system:
            return "System"
        case .light:
            return "Light"
        case .dark:
            return "Dark"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }
}

struct ContentView: View {
    
    @State private var selection: TabSelections = .home
    @AppStorage("themeMode") private var themeModeRawValue: String = ThemeMode.system.rawValue
    
    var body: some View {
        TabView(selection: $selection) {
            Tab("Home", systemImage: "square.grid.2x2", value: .home) {
                HomeView()
            }
            Tab("Favorites", systemImage: "star.fill", value: .favorites) {
                FavoritesView()
            }
            Tab("Settings", systemImage: "gearshape", value: .settings) {
                SettingsView()
            }
        }
        .preferredColorScheme(selectedThemeMode.colorScheme)
    }

    private var selectedThemeMode: ThemeMode {
        ThemeMode(rawValue: themeModeRawValue) ?? .system
    }
}

#Preview {
    ContentView()
        .environmentObject(FavoritesViewModel())
}
