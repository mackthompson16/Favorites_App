# Favorites

Favorites is a polished SwiftUI mobile app where users can browse categories, save items they love, and manage preferences with local persistence.

## Features

- Browse multiple categories from Home:
	- Cities
	- Hobbies
	- Books
- Favorite and unfavorite items from any category.
- View all saved items in one Favorites tab across Cities, Hobbies, and Books.
- Remove favorites directly from the Favorites tab with immediate UI updates.
- Search within each category.
- Persist favorites using local storage so selections remain after app relaunch.
- Choose theme mode in Settings (System, Light, Dark) with saved preference.
- Clear all favorites from Settings with confirmation.

## Category Data Display

- Cities: image card + city name
- Hobbies: icon + hobby name
- Books: title + author

## Synchronization Behavior

The app uses a shared observable view model, so favorite changes stay synchronized across Home, Favorites, and Settings instantly.
