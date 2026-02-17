//
//  VideoEngine.swift
//  macVideoPlayer
//
//  Created by Angelos Staboulis on 18/2/26.
//

import Foundation
import AVFoundation

actor VideoEngine {
    private(set) var player: AVPlayer?

    func load(url: URL) {
        player = AVPlayer(url: url)
    }

    func play() { player?.play() }
    func pause() { player?.pause() }

    func toggle() {
        guard let p = player else { return }
        p.timeControlStatus == .playing ? p.pause() : p.play()
    }

    func seek(to seconds: Double) {
        let time = CMTime(seconds: seconds, preferredTimescale: 600)
        player?.seek(to: time)
    }

    func setRate(_ rate: Float) {
        player?.rate = rate
    }

    func setVolume(_ volume: Float) {
        Task { @MainActor in
            await self.player?.volume = volume
        }
    }


    func duration() async -> Double {
        guard let item = player?.currentItem else { return 0 }
        let dur = try? await item.asset.load(.duration)
        return dur?.seconds ?? 0
    }

    func currentTime() -> Double {
        player?.currentTime().seconds ?? 0
    }
}
