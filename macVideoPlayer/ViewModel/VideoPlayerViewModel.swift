//
//  VideoPlayerViewModel.swift
//  macVideoPlayer
//
//  Created by Angelos Staboulis on 18/2/26.
//

import Foundation
import SwiftUI
import AVKit

@MainActor
final class VideoPlayerViewModel: ObservableObject {
    @Published var player: AVPlayer?
    @Published var duration: Double = 0
    @Published var currentTime: Double = 0
    @Published var rate: Float = 1.0
    @Published var volume: Float = 1.0

    private let engine = VideoEngine()
    private var timer: Timer?

    func load(url: URL) {
        Task {
            await engine.load(url: url)
            player = await engine.player
            duration = await engine.duration()
            startTimer()
        }
    }

    func toggle() { Task { await engine.toggle() } }

    func seek(to value: Double) {
        Task { await engine.seek(to: value) }
    }

    func setRate(_ r: Float) {
        rate = r
        Task { await engine.setRate(r) }
    }

    func setVolume(_ v: Float) {
        volume = v
        Task { await engine.setVolume(v) }
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.currentTime = await self.engine.currentTime()
            }
        }
    }

    func pickFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.movie]
        panel.allowsMultipleSelection = false
        if panel.runModal() == .OK, let url = panel.url {
            load(url: url)
        }
    }
}
