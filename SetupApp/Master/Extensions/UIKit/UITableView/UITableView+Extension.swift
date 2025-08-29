//
//  UITableView+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

extension UITableView {

    func automaticHeaderViewSize() {
        
        if let headerView = self.tableHeaderView {
            
            headerView.setNeedsLayout()
            headerView.layoutIfNeeded()
            
            let height = headerView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height
            var headerFrame = headerView.frame
            
            //Comparison necessary to avoid infinite loop
            if height != headerFrame.size.height {
                headerFrame.size.height = height
                headerView.frame = headerFrame
                self.tableHeaderView = headerView
            }
            self.tableHeaderView = headerView
        }
    }
    
    func performUpdate(_ update: ()->Void, completion: (()->Void)?) {
        if #available(iOS 11.0, *) {
            performBatchUpdates({
                update()
            }) { (isCompleted) in
                if !isCompleted { return }
                if let blk = completion { blk() }
            }
        } else {
            CATransaction.begin()
            CATransaction.setCompletionBlock(completion)
            
            beginUpdates()
            update()
            endUpdates()
            
            CATransaction.commit()
        }
    }
    
    func setEmptyMessage(_ message: String) {
        
        let view = UIView()
        self.backgroundView = view;
        let messageLabel = UILabel()
        messageLabel.text = message
        messageLabel.numberOfLines = 0;
        messageLabel.textColor = UIColor.gray
        messageLabel.textAlignment = .center;
        messageLabel.font = UIFont.custom(name: .OpenSansRegular, size: (17 * UIDevice.screenWidth) / 414)
        
        messageLabel.sizeToFit()
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(messageLabel)
        
        messageLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        messageLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        messageLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 20).isActive = true
    }
    
    func restore() {
        self.backgroundView = nil
    }
    
    public func relayoutTableHeaderView() {
        if let tableHeaderView = tableHeaderView {
            let labels = tableHeaderView.findViewsOfClass(viewClass: UILabel.self)
            for label in labels {
                label.preferredMaxLayoutWidth = label.frame.width
            }
            tableHeaderView.setNeedsLayout()
            tableHeaderView.layoutIfNeeded()
            
            let height = tableHeaderView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height
            var headerFrame = tableHeaderView.frame
            
            if height != headerFrame.size.height {
                headerFrame.size.height = height
                tableHeaderView.frame = headerFrame
                self.tableHeaderView = tableHeaderView
            }
            self.tableHeaderView = tableHeaderView
        }
    }
    
    func activityLoader(_ indexPath: IndexPath) {
        
        let lastSectionIndex = self.numberOfSections - 1
        let lastRowIndex = self.numberOfRows(inSection: lastSectionIndex) - 1
        if indexPath.section == lastSectionIndex && indexPath.row == lastRowIndex {
            let spinner = UIActivityIndicatorView()
            spinner.startAnimating()
            spinner.frame = CGRect(x: CGFloat(0), y: CGFloat(0), width: self.bounds.width, height: CGFloat(44))
            spinner.color = .red
            
            self.tableFooterView = spinner
            self.tableFooterView?.isHidden = false
        }
    }
}
