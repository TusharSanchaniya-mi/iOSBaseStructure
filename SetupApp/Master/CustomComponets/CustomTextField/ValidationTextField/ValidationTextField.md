#ValidationTextField

- A UITextField that easy validate text of UITextField



#Implementation

Step 1. Add the ValidationTextField.swift in your project

Step 2. Assign UITextField class ValidationTextField.



## Descriptions for each of the properties you've listed:

##isShowTitle: 
    A boolean flag to determine whether to display a title for the input field.
##isUseTitle:
    A boolean flag to indicate whether the title should be used.
##titleText:
    The text to be displayed as the title for the input field.
##titleFont:
    The font for the title text.
##titleColor:
    The color of the title text.
##errorColor:
    The color to be used when displaying an error state.
##errorFont:
    The font for displaying error messages.
##errorMessage:
    The error message to be displayed.
##disabledColor:
    The color to be used when the input field is disabled.
##placeholder:
    The placeholder text for the input field.
##placeholderColor:
    The color of the placeholder text.
##leftImage:
    An image to be displayed on the left side of the input field.



----------------------------------------------------------------------------------------------
## Sample Code


@IBOutlet weak var nameTextField: ValidationTextField!
@IBOutlet weak var passwordTextField: ValidationTextField!
@IBOutlet weak var passwordConfirmTextField: ValidationTextField!
@IBOutlet weak var emailTextField: ValidationTextField!

override func viewDidLoad() {
    super.viewDidLoad()
    nameTextField.validCondition = {$0.count > 5}
    emailTextField.validCondition = {$0.count > 5 && $0.contains("@")}
    passwordTextField.validCondition = {$0.count > 8}
    passwordConfirmTextField.validCondition = {
        guard let password = self.passwordTextField.text else {
            return false
        }
        return $0 == password
    }
}


