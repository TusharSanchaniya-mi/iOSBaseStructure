//
//  MIRadioButtonGroup.swift
//  CustomButton
//
//  Created by MI-161 on 28/08/23.
//

import Foundation
import UIKit

protocol RadioButtonGroupDelegate {
    func radioButtonClicked(button: MIRadioButton)
}

class MIRadioButtonGroup {
    var delegate: RadioButtonGroupDelegate?
    var radioButtonsGroup = [String:[MIRadioButton]]()
        
    func appendToRadioGroup(radioButtons: [MIRadioButton]) {
        let totalGroups = radioButtonsGroup.keys.count
        let newGroupName = "group_\(totalGroups)"
        var buttonsInGroup = [MIRadioButton]()
        for (index, button) in radioButtons.enumerated() {
            button.isRadioSelected = index == 0 ? true : false
            button.addTarget(self, action: #selector(MIRadioButtonGroup.updateButtons(button:)), for:.touchUpInside)
            button.radioGroupName = newGroupName
            buttonsInGroup.append(button)
        }
        buttonsInGroup = Array(Set(buttonsInGroup))
        radioButtonsGroup[newGroupName] = buttonsInGroup
    }
    
    @objc func updateButtons(button:MIRadioButton) {
        if let radioGroup = radioButtonsGroup[button.radioGroupName] {
            for lbutton in radioGroup {
                lbutton.isRadioSelected = lbutton != button ? false : true
            }
        }
        delegate?.radioButtonClicked(button: button)
    }
    
    func removeButtons() {
        radioButtonsGroup.removeAll()
    }
    
    
}

