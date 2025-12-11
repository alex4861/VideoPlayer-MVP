//
//  ViewModel.swift
//  codingChallenge
//
//  Created by Andres Alejandro Rodriguez Oronzor on 11/12/25.
//

import SwiftUI
import Combine
import AVKit

final class ViewModel: ObservableObject {

    var player = AVPlayer()

    @Published var progressText = "00:00 / 00:00"
    @Published var isFullScreen = false
    @Published var speed: Float = 1
    @Published var isPlaying = false
    @Published var isMuted: Bool = false
    @Published var progress: Double = 0
    private var currentTime: CMTime?
    private var timeObserverToken: Any?

    func playPauseAction() {
        switch player.timeControlStatus {
        case .paused:
            player.play()
            isPlaying = true
        case .playing:
            player.pause()
            isPlaying = false
        case .waitingToPlayAtSpecifiedRate: break
        @unknown default: break
        }
    }

    init() {
        if let url = URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4") {
            let item = AVPlayerItem(url: url)
            player.replaceCurrentItem(with: item)
        }
        observeProgress()
    }

    func changeSoundStatus() {
        player.isMuted.toggle()
        isMuted = player.isMuted
    }

    func setProgress(_ progress: Double) {
        guard let duration = player.currentItem?.duration, duration.isNumeric else { return }
        let currentTime = CMTimeGetSeconds(duration) * progress
        let time = CMTime(seconds: currentTime, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
        self.progress = Double(progress)
        self.currentTime = time
        self.progressText = "\(time.formatTime()) / \(duration.formatTime())"
    }

    func resumeFromSliding() {
        guard let currentTime else { return }
        player.seek(to: currentTime)
        player.play()
        isPlaying = true
    }

    func pause() {
        player.pause()
        isPlaying = false
    }

    func toggleSpeedMode() {
        if speed >= 2 {
            speed = 0.25
        }
        speed *= 2
        player.rate = speed

    }

    private func observeProgress() {
        stopObservingProgress()
        timeObserverToken = player.addPeriodicTimeObserver(
            forInterval: CMTime(seconds: 0.1, preferredTimescale: 600),
            queue: .main
        ) { time in
            Task { @MainActor [weak self] in
                guard let self, player.timeControlStatus == .playing else { return }
                let dur = player.currentItem?.duration.seconds ?? 0
                guard dur.isFinite, dur > 0 else { return }
                let newProgress = Double(time.seconds / dur)
                if abs(newProgress - progress) < 0.0005 { return }
                setProgress(newProgress)
            }
        }
    }

    private func stopObservingProgress() {
        if let token = timeObserverToken {
            player.removeTimeObserver(token)
        }
        timeObserverToken = nil
    }


}

extension CMTime {
    func formatTime() -> String {
        guard isNumeric else { return "00:00" }

        let totalSeconds = Int(seconds)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60

        if hours > 0 {
            return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }

}
