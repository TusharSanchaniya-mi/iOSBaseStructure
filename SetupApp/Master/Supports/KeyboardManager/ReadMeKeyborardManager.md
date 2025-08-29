#  Keyboard Manager for Handling Keyboard Notifications

The KeyboardManager class provided in this code snippet simplifies the handling of keyboard notifications in an iOS app. It allows you to easily observe keyboard events such as keyboard showing, hiding, and changing frame, and provides callbacks to respond to these events.


## Prerequisites
Before using the KeyboardManager class, make sure you have the following prerequisites in place:

Xcode with a configured iOS project.
Knowledge of how to integrate this class into your project.


## Getting Started
Import Necessary Frameworks:

Ensure that you import the required frameworks at the top of your Swift file where you plan to use the KeyboardManager class:
import Foundation
import UIKit


## Usage of KeyboardManager:

Initialize the KeyboardManager singleton using KeyboardManager.shared.

Call the enableKeyboardNotification function to start observing keyboard events.

Implement the KeyboardManagerDelegate protocol in your view controller(s) to receive callbacks for keyboard events. You should implement at least the keyboardWillShow and keyboardWillHide methods.

Call the disableKeyboardNotification function when you no longer need to observe keyboard events to prevent memory leaks.

Example usage:

// In your view controller:
class MyViewController: UIViewController, KeyboardManagerDelegate {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        KeyboardManager.shared.delegate = self
        KeyboardManager.shared.enableKeyboardNotification()
    }
    
    deinit {
        KeyboardManager.shared.disableKeyboardNotification()
    }
    
    func keyboardWillShow(notification: Notification, keyboardHeight: CGFloat) {
        // Handle keyboard will show event
    }
    
    func keyboardWillHide(notification: Notification) {
        // Handle keyboard will hide event
    }
}


## Features
- Easily observe keyboard notifications such as keyboard will show, hide, and change frame.
- Provides callbacks to respond to keyboard events in your view controllers.
- Helps prevent memory leaks by automatically removing observers when no longer needed.






