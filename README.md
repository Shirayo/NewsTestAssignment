# NewsApp 
<br />
<p align="center">
  <a href="https://github.com/alexanderritik/Best-README-Template">
<img width="80" height="80" alt="appIcon" src="https://github.com/user-attachments/assets/315e0fde-f628-467d-8dc6-462f4546e9e0" />  </a>
  <p align="center">
  NewsApp is a SwiftUI-based news aggregator with in-feed ads. Users can favorite or block articles, and ads support dynamic navigation.  
  </p>
</p>

![Simulator Screen Recording - iPhone 17 - 2025-10-11 at 16 03 38](https://github.com/user-attachments/assets/b8bf26ff-3f8b-49f2-a63e-bac46b037c94)

## Features

- [x] Pagination
- [x] Ability to block news 
- [x] Ability to mark news as favourite
- [x] Pull to refresh

## Requirements

- iOS 17.0+
- Xcode 16.0+

## Installation

1. Clone Repository
2. Build and launch the project

## Things that I might improve
1. Refreshing page right after internet connection appeared
1. Tests
3. Visual representation of favourite news

## Things I've done differently from assignment
1. Due to simple API, I decided to not filter blocked news from the main page - this will create uncontrollable app behaviour loading pages
2. In Order to maintain native design and be able to scroll out secmented control and large title, ScrollView is located in top hierarchy and not for each tab
3. by reason of 2, all "empty state" views are not centered(for now)
4. Blur for alerts is implemented but not commented out because it works weirdly with native alert(a small delay between closing alert and blur disappearance)
5. In "Favourites" Tab if you block article, you can unfavourite until you unblock it. It haven't been discussed but i decided to to make it that way
6. Ads are showing only on first page. Its not a problem for me to add it on every page if needed.
