//
// SettingsView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct SettingsView: View {
    
    @AppStorage("themeMode") private var themeModeRawValue: String = ThemeMode.system.rawValue
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    @State private var showResetAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header : Text("Appearance")) {
                    Picker("Theme", selection: $themeModeRawValue) {
                        ForEach(ThemeMode.allCases) { mode in
                            Text(mode.label).tag(mode.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section {
                    Button(role: .destructive) {
                        showResetAlert = true
                    } label: {
                        Label("Clear All Favorites", systemImage: "trash")
                    }
                } footer: {
                    Text("This removes favorites from Cities, Hobbies, and Books.")
                }
                .alert("Are you sure you want to clear all favorites?", isPresented: $showResetAlert) {
                    Button("Clear", role: .destructive) {
                        favoritesViewModel.clearAllFavorites()
                    }
                    Button("Cancel", role: .cancel) { }
                } message: {
                    Text("All favorites will be deleted.")
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(FavoritesViewModel())
}
