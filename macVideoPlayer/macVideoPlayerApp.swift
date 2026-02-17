//
//  macVideoPlayerApp.swift
//  macVideoPlayer
//
//  Created by Angelos Staboulis on 18/2/26.
//

import SwiftUI

@main
struct macVideoPlayerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(width:900,height:695)
        }.windowResizability(.contentSize)
    }
}
