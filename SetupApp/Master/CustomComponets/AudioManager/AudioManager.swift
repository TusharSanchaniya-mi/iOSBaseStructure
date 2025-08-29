//
//  AudioManager.swift
//  SetupApp
//
//  Created by MI-161 on 11/09/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import AVFoundation

protocol AudioManagerDelegate: AnyObject {
    func audioManager(_ audioManager: AudioManager, didChangeSliderValue value: Float)
    func audioManager(_ audioManager: AudioManager, didChangeStartTime duration: Float)
}

class AudioManager {
    
    static let shared = AudioManager()

    private var player: AVPlayer?
    private var currentTrackIndex: Int = 0
    private var timeObserver: Any?

    var playlist: [String] = []
    var isPlaying: Bool = false
    
    weak var delegate: AudioManagerDelegate?

    init() {
        configureAudioSession()
    }

    deinit {
        if let observer = timeObserver {
            player?.removeTimeObserver(observer)
            timeObserver = nil
        }
        isPlaying = false
    }
    
    // MARK: - Playback Control

    func play() {
        if let player = player, !isPlaying {
            player.play()
            isPlaying = true
        } else if let _ = player, isPlaying {
            pause()
        } else {
            // Start playing the first track if not already playing
            playTrackAtIndex(currentTrackIndex)
        }
    }

    func pause() {
        if let player = player, isPlaying {
            player.pause()
            isPlaying = false
        }
    }

    func next() {
        currentTrackIndex = (currentTrackIndex + 1) % playlist.count
        playTrackAtIndex(currentTrackIndex)
    }

    func previous() {
        currentTrackIndex = (currentTrackIndex - 1 + playlist.count) % playlist.count
        playTrackAtIndex(currentTrackIndex)
    }

    // MARK: - Slider Control

    func updateSliderValue(_ value: Float) {
        if let player = player {
            let seekTime = CMTime(seconds: Double(value), preferredTimescale: 1)
            player.seek(to: seekTime)
        }
    }

    // MARK: - Private Methods

    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
        } catch {
            print("Failed to configure audio session: \(error.localizedDescription)")
        }
    }

    private func playTrackAtIndex(_ index: Int) {
        
        guard index >= 0, index < playlist.count else { return }
        
        var trackUrl : URL?
        if playlist[index].hasPrefix("http") || playlist[index].hasPrefix("https") {
            guard let trackURL = URL(string: playlist[index]) else { return }
            trackUrl = trackURL
        } else {
            guard let bundleUrl = Bundle.main.url(forResource: playlist[index], withExtension: "mp3") else {return}
            trackUrl = bundleUrl
        }
        
        guard let trackURL = trackUrl else { return }
        let playerItem = AVPlayerItem(url: trackURL)
        player = AVPlayer(playerItem: playerItem)
        
        
        if let player = player {
            player.play()
            isPlaying = true
            
            if let duration = player.currentItem?.asset.duration{
                let seconds : Float64 = CMTimeGetSeconds(duration)
                delegate?.audioManager(self, didChangeStartTime: Float(seconds))
            }
            
            // Observe time updates to update the slider
            timeObserver = player.addPeriodicTimeObserver(forInterval: CMTime(seconds: 1, preferredTimescale: 1), queue: .main) { [weak self] time in
                let currentTime = CMTimeGetSeconds(time)
                self?.delegate?.audioManager(self!, didChangeSliderValue: Float(currentTime))
            }
        }
    }
}
