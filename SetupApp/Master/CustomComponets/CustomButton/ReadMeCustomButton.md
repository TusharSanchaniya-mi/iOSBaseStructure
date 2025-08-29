# MICustomButton

`MICustomButton` is a custom UIButton subclass that provides additional styling options and flexibility compared to the standard UIButton in UIKit. This button can be easily configured with various styles, including simple, bordered, or shadowed buttons.

## Features

- Customize button style with ease.
- Choose between simple, bordered, and shadowed button styles.
- Set corner radius, border color, and border width.
- Works seamlessly in Interface Builder (IBInspectable).

## Installation

You can add `MICustomButton` to your project in the following ways:

### Manual

1. Drag the `MICustomButton.swift` file in Xcode.
2. Make sure to check the "Copy items if needed" option.
3. You can now use `MICustomButton` in your project.

## Usage

### Interface Builder (Storyboard or XIB)

1. Drag and drop a UIButton in your storyboard or XIB.
2. In the Identity Inspector, set the Custom Class to `MICustomButton`.
3. Customize the button's properties using the Attributes Inspector.

### Programmatically

You can also create `MICustomButton` instances programmatically:


import UIKit

let customButton = MICustomButton()
customButton.frame = CGRect(x: 50, y: 50, width: 200, height: 50)
customButton.isSimpleButton = false
customButton.borderColor = .blue
customButton.borderWidth = 2
customButton.cornerRadius = 10
customButton.isShadowButton = true

view.addSubview(customButton)


## Customization

- isSimpleButton: Set to true for a simple button style.
- borderColor: The color of the button's border (if not a simple button).
- borderWidth: The width of the button's border (if not a simple button).
- cornerRadius: The corner radius of the button.
- isShadowButton: Set to true for a shadowed button style.


