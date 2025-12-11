//
//  VideoPlayerControl.swift
//  codingChallenge
//
//  Created by Andres Alejandro Rodriguez Oronzor on 11/12/25.
//


import SwiftUI
import AVFoundation

struct VideoPlayerControl: View {

    @ObservedObject var viewModel: ViewModel

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                VStack(alignment: .leading) {
                    Text(viewModel.progressText)
                        .font(.caption)
                        .shadow(color: .black, radius: 2)
                    VideoButton(viewModel.isPlaying ? "pause.fill" : "play.fill") {
                        viewModel.playPauseAction()
                    }
                }
                Spacer()
                VideoButton(viewModel.isMuted ? "speaker.slash.fill" : "speaker.fill") {
                    viewModel.changeSoundStatus()
                }
            }
            .padding(.horizontal, 10)
            TrackOnlySlider(viewModel: viewModel)
                .padding(.horizontal, 10)
                .shadow(color: .black.opacity(0.3), radius: 6)
        }
    }
}

#Preview {
    VideoPlayerControl(viewModel: ViewModel())
}


