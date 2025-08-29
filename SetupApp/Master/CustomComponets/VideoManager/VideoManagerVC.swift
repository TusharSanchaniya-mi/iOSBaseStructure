//
//  VideoManagerVC.swift
//  SetupApp
//
//  Created by MI-161 on 12/09/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import AVKit

class VideoManagerVC: AVPlayerViewController {
    
    init(videoURL: URL) {
        super.init(nibName: nil, bundle: nil)
        
        // Create an AVPlayer instance and set it for the AVPlayerViewController
        let player = AVPlayer(url: videoURL)
        self.player = player
    
        // Start video playback automatically when the view appears
        player.play()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
