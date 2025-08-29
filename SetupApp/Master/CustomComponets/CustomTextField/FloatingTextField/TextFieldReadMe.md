#  FloatingTextField

- FloatingTextField is the simplest way to use custom textField with an animation placeholder. You can use Secure textField and also can set the Left & Right image, Easily handle image left/right-click action too.


#Implementation

Step 1. Add the FloatingTextField.swift in your project

Step 2. Assign UITextField class FloatingTextField.

Step 3. Implement delegate method by adding FloatingTextFieldDelegate



## Descriptions for each of the properties you've listed:

##placeHolder: 
    Placeholder text for the input field.
##placeHolderFont: 
    Font for the placeholder text.
##PlaceHolderColor: 
    Color of the placeholder text before any text is entered.
##PlaceHolderColorAfterText: 
    Color of the placeholder text after some text is entered.
##PlaceHolderBackgroundColor: 
    Background color of the input field.
##PlaceHolderLeftPadding: 
    Left padding for the placeholder text.
##PlaceHolderLeftPaddingAfterAnimation: 
    Left padding for the placeholder text after an animation (if allowed).
##BorderColor: 
    Border color of the input field.
##BorderWidth: 
    Width of the input field's border.
##CornerRadius: 
    Corner radius of the input field.
##RightViewImage: 
    Image to be displayed on the right side of the input field.
##LeftViewImage: 
    Image to be displayed on the left side of the input field.
##AllowAnimation: 
    Boolean flag to control whether animations are allowed.
##FixedAtTop: 
    Boolean flag to specify if the input field should remain fixed at the top.
##RoundCorner: 
    Boolean flag to specify if the input field should have rounded corners.
##ShowRightView: 
    Boolean flag to determine if the right view (image) should be displayed.
##ShowLeftView: 
    Boolean flag to determine if the left view (image) should be displayed.
##ShowBottomLine: 
    Boolean flag to determine if a bottom line should be displayed.
##BottomLineColor: 
    Color of the bottom line.
##BottomLineSelectedColor: 
    Color of the bottom line when the input field is selected.


----------------------------------------------------------------------------------------------
## Sample Code

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
}

//MARK:- left and right button events of FloatingTextField

extension ViewController: FloatingTextFieldDelegate {
    
    func floatingTextFieldRightViewClick(_ textField: UITextField) {
        textField.isSecureTextEntry = !textField.isSecureTextEntry
        
        if let view = textField.rightView as? UIButton {
            view.tag = view.tag == 0 ? 1 : 0
            view.setImage(UIImage(systemName: view.tag == 1 ? "eye.slash" : "eye"), for: .normal)
        }
    }
    
    func floatingTextFieldLeftViewClick(_ textField: UITextField) {
        //textField.isSecureTextEntry = !textField.isSecureTextEntry
        /// do neccessory code here on left button tap of textfield
        
    }
    
    func floatingTextField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let bool = (textField.textContentType == .telephoneNumber ? (textField.text?.count ?? 0 < 10) : true)
        return bool
    }
}

----------------------------------------------------------------------------------------------
