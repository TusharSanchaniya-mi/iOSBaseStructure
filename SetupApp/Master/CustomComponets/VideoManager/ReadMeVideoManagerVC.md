#  VideoManagerVC

`VideoManagerVC` is a custom view controller in Swift that extends `AVPlayerViewController` for playing videos from a given URL. It simplifies video playback setup and provides an easy way to integrate video playback into your iOS app.

## Usage

### Installation

- Add in info.plist
<key>NSAppTransportSecurity</key>
<dict>
<key>NSAllowsArbitraryLoads</key>
<true/>
</dict>

1. Add the `VideoManagerVC.swift` file to your Xcode project.

### Example Usage

```swift
// Import AVKit
import AVKit

// Create a URL to your video file
if let videoURL = URL(string: "https://example.com/your_video.mp4") {
    // Initialize VideoManagerVC with the video URL
    let videoPlayerVC = VideoManagerVC(videoURL: videoURL)
    
    // Present the video player view controller
    self.present(videoPlayerVC, animated: true, completion: nil)
}
