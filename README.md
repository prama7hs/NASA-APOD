# NASA APOD iOS App

An iOS application built with **SwiftUI** that displays NASA’s *Astronomy Picture of the Day (APOD)*.

Users can select any date, view the APOD image or video for that day, read the explanation, view images in fullscreen, and share the content.

---

## ✨ Features

- Browse NASA APOD by date
- Supports both **images** and **videos**
- Fullscreen image viewer with pinch-to-zoom
- Video thumbnails with external playback (YouTube/Safari)
- Share APOD images and videos
- Dark Mode support
- Clean SwiftUI + MVVM architecture

---

## 🛠 Tech Stack

- **SwiftUI**
- **MVVM**
- **NASA APOD REST API**
- **AsyncImage**
- **NavigationStack**


---

## 🚀 Getting Started

1. Clone the repository
2. Open the project in **Xcode**
3. Add your NASA API key
4. Run on Simulator or iOS device

---

## 🔑 API Key Setup

Get a free NASA API key from:  
https://api.nasa.gov

Add it to your networking layer:

```swift
let apiKey = "YOUR_API_KEY"


