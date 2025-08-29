//
//  MICheckBoxGroup.swift
//  MICheckBoxSwift
//
//  Created by MI-161 on 05/10/23.
//

import Foundation
import UIKit

protocol CheckBoxGroupDelegate {
    func checkBoxClicked(selectedArray: [String])
}

class MICheckBoxGroup {
    var delegate: CheckBoxGroupDelegate?
    var checkBoxButtonsGroup = [String:[MICheckboxButton]]()
    var buttonsInGroup = [MICheckboxButton]()
        
    func appendToCheckBoxGroup(checkboxButtons: [MICheckboxButton]) {
        let totalGroups = checkBoxButtonsGroup.keys.count
        let newGroupName = "group_\(totalGroups)"
        for button in checkboxButtons {
            button.addTarget(self, action: #selector(MICheckBoxGroup.updateButtons(button:)), for:.touchUpInside)
            button.checkboxGroupName = newGroupName
            buttonsInGroup.append(button)
        }
        buttonsInGroup = Array(Set(buttonsInGroup))
        checkBoxButtonsGroup[newGroupName] = buttonsInGroup
    }
    
    @objc func updateButtons(button:MICheckboxButton) {
        button.isSelected = !button.isSelected
        let selectedCheckboxes = buttonsInGroup.filter { $0.isSelected }.map { $0.titleLabel?.text ?? ""}
        delegate?.checkBoxClicked(selectedArray: selectedCheckboxes)
    }
    
    func removeButtons() {
        checkBoxButtonsGroup.removeAll()
    }
}

