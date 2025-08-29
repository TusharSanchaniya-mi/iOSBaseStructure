#  Media Manager for Image Selection

The MediaManager class provided in this code snippet simplifies the process of selecting images from different sources (camera, photo library, or saved photos album) in your iOS app. It uses the UIImagePickerController and offers a convenient API for presenting image selection options.


## Prerequisites
Before using the MediaManager class, make sure you have the following prerequisites in place:

Xcode with a configured iOS project.
Knowledge of how to integrate this class into your project.


## Getting Started
Import Necessary Frameworks:

Ensure that you import the required frameworks at the top of your Swift file where you plan to use the MediaManager class:
import Foundation
import UIKit


## Usage of MediaManager:

Initialize the MediaManager singleton using MediaManager.shared.

Call the presentImagePickerController function to present an image selection dialog to the user. You can specify whether editing is allowed, provide a title and message for the dialog, and define the media source types (camera, photo library, or saved photos album).

Handle the selected image or user cancellation through the provided completion handler.

## Example usage:

MediaManager.shared.presentImagePickerController(isEditing: true, title: "Select Image", message: "Choose an image source:", mediaType: [.photoLibrary("Photo Library"), .camera("Camera"), .savedPhotosAlbum("Saved Photos")]) { (image, info) in
    if let selectedImage = image {
        // Handle the selected image
    } else {
        // User cancelled image selection
    }
}


## Features
- Easily present an image selection dialog to the user.
- Supports choosing images from the camera, photo library, and saved photos album.
- Allows customization of title, message, and editing options.
- Provides callbacks for handling the selected image or user cancellation.
