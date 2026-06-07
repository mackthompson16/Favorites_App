//
// FavoritesView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject private var favorites: FavoritesViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    summaryCard

                    if favorites.totalFavoritesCount == 0 {
                        emptyState
                    } else {
                        if !favorites.favoriteCities.isEmpty {
                            categorySection(title: "Cities") {
                                ForEach(favorites.favoriteCities) { city in
                                    FavoriteCityRow(city: city)
                                }
                            }
                        }

                        if !favorites.favoriteHobbies.isEmpty {
                            categorySection(title: "Hobbies") {
                                ForEach(favorites.favoriteHobbies) { hobby in
                                    HobbyRowView(hobby: hobby)
                                }
                            }
                        }

                        if !favorites.favoriteBooks.isEmpty {
                            categorySection(title: "Books") {
                                ForEach(favorites.favoriteBooks) { book in
                                    BookRowView(book: book)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var summaryCard: some View {
        HStack(spacing: 14) {
            Image(systemName: "heart.fill")
                .foregroundStyle(.red)
                .font(.title3)

            VStack(alignment: .leading, spacing: 2) {
                Text("Saved Items")
                    .font(.headline)
                Text("\(favorites.totalFavoritesCount) total")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.secondarySystemBackground))
        )
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "heart.slash")
                .font(.system(size: 36))
                .foregroundStyle(.secondary)
            Text("No Favorites Yet")
                .font(.headline)
            Text("Browse Cities, Hobbies, and Books to save items here.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
    }

    private func categorySection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)

            VStack(spacing: 0) {
                content()
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(.secondarySystemBackground))
            )
        }
    }
}

private struct FavoriteCityRow: View {
    let city: CityModel
    @EnvironmentObject private var favorites: FavoritesViewModel

    var body: some View {
        HStack(spacing: 12) {
            Image(city.cityImage)
                .resizable()
                .scaledToFill()
                .frame(width: 54, height: 54)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            Text(city.cityName)
                .font(.body.weight(.semibold))

            Spacer()

            Button(action: {
                favorites.toggleFavoriteCity(city: city)
            }) {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.red)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
}
