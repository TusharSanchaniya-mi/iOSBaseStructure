# AudioManager

The AudioManager is a Swift class that provides audio playback functionality using the AVFoundation framework. It is designed to be easy to integrate into your iOS projects for playing audio tracks from a playlist, controlling playback, and updating slider values.

## Features

- Play audio tracks from a playlist.
- Pause and resume playback.
- Skip to the next and previous tracks.
- Control the playback progress using a slider.
- Delegate pattern for notifying external components of playback and slider changes.

## Getting Started

To use the AudioManager in your project, follow these steps:

- Add in info.plist
<key>NSAppTransportSecurity</key>
<dict>
<key>NSAllowsArbitraryLoads</key>
<true/>
</dict>

1. Import the AVFoundation framework.

   ```swift
   import AVFoundation

1. Create an instance of AudioManager.
let audioManager = AudioManager.shared

2. Set the delegate to receive notifications about slider changes and start time changes.
audioManager.delegate = yourDelegateObject

3. Populate the playlist property with the audio track URLs or file names you want to play.
audioManager.playlist = ["test url in string", "test url in string"]

4. Use the provided methods to control playback:
- play(): Start or resume playback.
- pause(): Pause playback.
- next(): Skip to the next track in the playlist.
- previous(): Skip to the previous track in the playlist.
- updateSliderValue(_:): Update the playback position using a slider value.

5. Implement the AudioManagerDelegate methods in your delegate object to receive notifications about playback and slider changes.

extension YourDelegateObject: AudioManagerDelegate {
    func audioManager(_ audioManager: AudioManager, didChangeSliderValue value: Float) {
        // Handle slider value changes here.
    }

    func audioManager(_ audioManager: AudioManager, didChangeStartTime duration: Float) {
        // Handle start time changes here.
    }
}

6. Enjoy your audio playback using the AudioManager!

-----------------------------------------------------

## Example
Here's a simple example of how to use the AudioManager in your ViewController:

import UIKit

class ViewController: UIViewController {

    let audioManager = AudioManager.shared

    override func viewDidLoad() {
        super.viewDidLoad()

        // Set the delegate to receive notifications
        audioManager.delegate = self

        // Populate the playlist with audio tracks
        audioManager.playlist = ["track1", "track2", "track3"]
    }

    @IBAction func playButtonTapped(_ sender: UIButton) {
        audioManager.play()
    }

    @IBAction func pauseButtonTapped(_ sender: UIButton) {
        audioManager.pause()
    }

    @IBAction func nextButtonTapped(_ sender: UIButton) {
        audioManager.next()
    }

    @IBAction func previousButtonTapped(_ sender: UIButton) {
        audioManager.previous()
    }

    @IBAction func sliderValueChanged(_ sender: UISlider) {
        audioManager.updateSliderValue(sender.value)
    }
}

extension ViewController: AudioManagerDelegate {
    func audioManager(_ audioManager: AudioManager, didChangeSliderValue value: Float) {
        // Update UI with the slider value
        slider.value = value
    }

    func audioManager(_ audioManager: AudioManager, didChangeStartTime duration: Float) {
        // Update UI with the start time
        slider.maximumValue = duration
    }
}
