# iOS Video Player - MVP Implementation

Hi team! This is the entry point for my coding challenge submission.

This repository focuses on **speed, simplicity, and direct execution**. It was built to demonstrate how I approach a Fast Prototype or an MVP (Minimum Viable Product) scenario where meeting the requirements quickly and cleanly is the priority.

### 🚀 Looking for the "Software Engineer" approach?
If you want to see how I handle **Scalable Architecture, Design Patterns, and Robust Error Handling** for a production-ready app, please check the second repository here:

👉 **[https://github.com/alex4861/VideoPlayer-CLEAN]**

I created both versions to demonstrate adaptability:  
- I can build fast when needed (**this repo**),  
- and I can design long-term, maintainable systems (**the architecture repo**).

---

## Requirements Covered

This implementation successfully covers all the "Minimum Requirements" requested:

* 🎥 Remote video playback using `AVPlayer`.
* 🔊 Play/Pause and Mute toggle.
* 🎚 Custom slider with seeking capability.
* 🕒 Playback rate control (0.5x, 1.0x, 2.0x).
* 📱 Fullscreen toggle support.

### Features in this MVP
* **Tech Stack:** SwiftUI + AVKit.
* **Logic:** Self-contained in a single `ViewModel` for simplicity.
* **UI:** Custom controls, slider scrubbing, and mute toggle.
* **Orientation:** Basic support.

---

## Why this approach?

For this version, I intentionally avoided over-engineering.  
The goal was to fulfill the challenge requirements efficiently using native APIs.

* **Architecture:** Simplified MVVM (one ViewModel, tightly scoped)
* **Focus:** Smooth playback and UI responsiveness
* **Trade-off:** Logic is intentionally coupled to the View layer,  
  which is acceptable for a **single-feature MVP** and reduces cognitive overhead.

---

## How it works (Component Breakdown)

Here is a quick overview of how I structured the solution:

### 1. The Logic (`ViewModel`)
Instead of creating multiple layers, I centralized the logic in a single `ObservableObject`.
* **AVPlayer Management:** The `AVPlayer` is initialized directly here with a simple `AVPlayerItem`. I used a hardcoded URL (`BigBuckBunny.mp4`) to keep the setup zero-config, as allowed in the instructions.
* **State Management:** Variables like `isPlaying`, `isMuted`, and `speed` are `@Published` properties. This allows the UI to react instantly to changes.
* **Time Observation:** I implemented `addPeriodicTimeObserver` to update the slider every 0.1 seconds. This ensures the progress bar feels smooth while the video plays.

### 2. The Custom Slider (`TrackOnlySlider`)
Standard sliders can be tricky with video scrubbing. I built a custom component to handle this.
* **Gesture Handling:** It detects when the user starts dragging. I pause the logic updates specifically during the drag so the slider doesn't "jump" back and forth, offering a better user experience.
* **Visuals:** It uses a `GeometryReader` to calculate the exact position of the circle relative to the screen width.

### 3. The UI (`ContentView` & `VideoPlayerControl`)
* **ZStack Layout:** I used a `ZStack` to overlay the custom controls on top of the native `VideoPlayer`.
* **Auto-Hide:** The controls are always visible in this version for simplicity, focusing on the core functionality of Mute, Speed, and Play/Pause.

---

## Requirements
* iOS 15.6+
* Xcode 14+
* No external dependencies.

---

## Next Steps

*Ready to see the deep dive? Don't forget to check the **Architecture Version** linked at the top.*
