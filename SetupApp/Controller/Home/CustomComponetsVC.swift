//
//  CustomComponetsVC.swift
//  SetupApp
//
//  Created by MI-161 on 01/09/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

class CustomComponetsVC: ParentVC {

    @IBOutlet weak var txtField: MIPhoneNumberView!
    @IBOutlet weak var emailTextField: ValidationTextField!
    
    @IBOutlet weak var btnDropDown: UIButton!
    @IBOutlet weak var button1: MIRadioButton!
    @IBOutlet weak var button2: MIRadioButton!
    
    @IBOutlet weak var b1: MICheckboxButton!
    @IBOutlet weak var b2: MICheckboxButton!
    @IBOutlet weak var b3: MICheckboxButton!
    
    var radioButtonGroup: MIRadioButtonGroup!
    var checkBoxGroup: MICheckBoxGroup!
    
    let MIDropDown = DropDown()
    
    @IBOutlet weak var txtPicker: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Custom Componets"

        // floting textfield
        txtField.layer.cornerRadius = 10
        txtField.countryCodeLabel.textColor = .red
        txtField.textField.attributedPlaceholder = NSAttributedString(
            string: "Placeholder",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.red]
        )
        
        // validation textfield
        emailTextField.validCondition = {$0.count > 5 && $0.contains("@")}
        emailTextField.successImage = UIImage(named: "success")
        emailTextField.errorImage = UIImage(named: "error")
        
        // radio button
        radioButtonGroup = MIRadioButtonGroup()
        radioButtonGroup.delegate = self
        radioButtonGroup.appendToRadioGroup(radioButtons: [button1,button2])
        
        // check Box
        checkBoxGroup = MICheckBoxGroup()
        checkBoxGroup.delegate = self
        checkBoxGroup.appendToCheckBoxGroup(checkboxButtons: [b1,b2,b3])
        
        // DropDown
        MIDropDown.anchorView = btnDropDown
        
        // By default, the dropdown will have its origin on the top left corner of its anchor view
        // So it will come over the anchor view and hide it completely
        // If you want to have the dropdown underneath your anchor view, you can do this:
        MIDropDown.bottomOffset = CGPoint(x: 0, y: btnDropDown.bounds.height)
        
        // You can also use localizationKeysDataSource instead. Check the docs.
        MIDropDown.dataSource = [
            "iPhone SE | Black | 64G",
            "Samsung S7",
            "Huawei P8 Lite Smartphone 4G",
            "Asus Zenfone Max 4G",
            "Apple Watwh | Sport Edition"
        ]
        
        MIDropDown.selectionAction = { [weak self] (index, item) in
            guard let _ = self else { return }
            self?.btnDropDown.setTitle(item, for: .normal)
            print("selection action called with: \(item)")
        }
        
        // textfield picker
//        txtPicker.setPickerData(arrPickerData: ["1","2","3"]) {
//
//        } pickerDataHandler: { info, row, component in
//            print(info)
//        }
        
        txtPicker.setDatePickerMode(mode: .time)
        if #available(iOS 13.4, *) {
            txtPicker.setDatePickerStyle(style: .wheels)
        } else {
            // Fallback on earlier versions
        }
//        txtPicker.setMinimumDate(minDate: Date())
        txtPicker.setDatePickerWithDateFormate(dateFormate: "hh:mm a", defaultDate: Date(), isPrefilledDate: false) { [weak self] (date) in
            guard let _ = self else {return}
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "h:mm a"//"yyyy-MM-dd HH:mm:SS +z"

            // Convert Date to String
            let dtStr = dateFormatter.string(from: date)
            
            self?.txtPicker.text = dtStr
        }

    }
    
    @IBAction func btnDropDownClicked(_ sender: Any) {
        MIDropDown.show()
    }
}

//MARK: Redio Button deletege
extension CustomComponetsVC: RadioButtonGroupDelegate {
    
    func radioButtonClicked(button: MIRadioButton) {
        print(button.titleLabel?.text ?? "")
    }
}

//MARK: Redio Button deletege
extension CustomComponetsVC: CheckBoxGroupDelegate {
    func checkBoxClicked(selectedArray: [String]) {
        MIPrint(selectedArray)
    }
}

//MARK: - left and right button events of FloatingTextField Delegete
extension CustomComponetsVC: FloatingTextFieldDelegate {
    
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
