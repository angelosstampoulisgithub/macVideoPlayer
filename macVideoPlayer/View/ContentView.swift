//
//  ContentView.swift
//  macVideoPlayer
//
//  Created by Angelos Staboulis on 18/2/26.
//

import SwiftUI
import SwiftUI
import AVKit

struct ContentView: View {
    @StateObject private var vm = VideoPlayerViewModel()

    var body: some View {
        VStack(spacing: 0) {
            if let player = vm.player {
                VideoPlayer(player: player)
                    .background(Color.black)
            } else {
                ZStack {
                    Color.black
                        .overlay {
                            Image(.mediaplayer)
                                .resizable()
                        }
                    
                }
            }

            Divider()

            controlBar
                .padding(8)
        }
        .frame(minWidth: 600, minHeight: 400)
        .background(Color(nsColor: .windowBackgroundColor))
        .onAppear { }
    }

    private var controlBar: some View {
        VStack(spacing: 6) {

            // Scrubber
            Slider(value: Binding(
                get: { vm.currentTime },
                set: { vm.seek(to: $0) }
            ), in: 0...max(vm.duration, 0.1))

            HStack {
                Button {
                    vm.pickFile()
                } label: {
                    Label("Open", systemImage: "folder")
                }

                Spacer()

                Button {
                    vm.toggle()
                } label: {
                    Image(systemName: playPauseSymbol)
                }
                .keyboardShortcut(.space, modifiers: [])

                // Playback rate
                Picker("Rate", selection: $vm.rate) {
                    ForEach([0.5, 1.0, 1.5, 2.0], id: \.self) { r in
                        Text("\(r, specifier: "%.1fx")").tag(r)
                    }
                }
                .onChange(of: vm.rate) { vm.setRate($0) }
                .frame(width: 80)

                // Volume
                Slider(value: $vm.volume, in: 0...1)
                    .frame(width: 120)
                    .onChange(of: vm.volume) { vm.setVolume($0) }
            }
        }
    }

    private var playPauseSymbol: String {
        guard let p = vm.player else { return "play.fill" }
        return p.timeControlStatus == .playing ? "pause.fill" : "play.fill"
    }
}
