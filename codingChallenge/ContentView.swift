//
//  ContentView.swift
//  codingChallenge
//
//  Created by Andres Alejandro Rodriguez Oronzor on 11/12/25.
//

import SwiftUI
import AVKit

struct ContentView: View {

    @StateObject var viewModel: ViewModel
    var body: some View {
        VideoPlayer(player: viewModel.player) {
            ZStack {
                HStack {
                    VideoButton("arrow.down.left.and.arrow.up.right.square.fill",
                                size: 24) {
                        withAnimation {
                            viewModel.isFullScreen.toggle()
                        }
                    }
                    .padding(.all, 4)
                    Spacer()
                    Button {
                        viewModel.toggleSpeedMode()
                    } label: {
                        Text("x\(String(format: "%.1f", viewModel.speed) )")
                            .font(.callout)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(.white, lineWidth: 2)
                            )
                    }
                    .foregroundStyle(.white)
                    .padding(.all, 4)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                VideoPlayerControl(viewModel: viewModel)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)

            }
            .padding(.all, 4)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
        .onDisappear() {
            viewModel.pause()
        }
        .edgesIgnoringSafeArea(viewModel.isFullScreen ? .all : .init())

    }

}

extension AVPlayerViewController {

    open override func viewDidLoad() {
        super.viewDidLoad()
        showsPlaybackControls = false
    }

}


#Preview {
    ContentView(viewModel: ViewModel())
}
