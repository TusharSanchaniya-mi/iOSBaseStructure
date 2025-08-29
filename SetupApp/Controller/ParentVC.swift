//
//  ParentVC.swift
//  KingKoil
//
//  Created by mac-00015 on 04/12/19.
//  Copyright © 2019 mac-00015. All rights reserved.
//

import UIKit

class ParentVC: UIViewController {
 
    //MARK:- UIStatusBar
    var isStatusBarHide = false {
        didSet {
            self.setNeedsStatusBarAppearanceUpdate()
        }
    }
    var statusBarStyle : UIStatusBarStyle = .lightContent {
        didSet {
            self.setNeedsStatusBarAppearanceUpdate()
        }
    }
    
    override var prefersStatusBarHidden: Bool {
        return isStatusBarHide
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle{
        return statusBarStyle
    }

    //MARK:- LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupViewAppearance()
        NetworkReachability.shared.checkReachability()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.resignKeyboard()
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        self.navigationController?.navigationBar.topItem?.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    //MARK:- General Method
    fileprivate func setupViewAppearance() {
        
        self.navigationController?.navigationBar.topItem?.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
        self.navigationController?.isNavigationBarHidden = false
        self.navigationController?.navigationBar.barTintColor = .theme
        self.navigationController?.navigationBar.tintColor = .white
        self.navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.font: UIFont.custom(name: .OpenSansSemibold, size: 18.0), NSAttributedString.Key.foregroundColor:UIColor.white]
    }
    
    func resignKeyboard() {
        UIApplication.shared.sendAction(#selector(resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    fileprivate func createHomeBurgerButton() -> UIView {
        
        let viewBurgger = UIView()
        let btnHomeBurger = UIButton()

        btnHomeBurger.setImage(UIImage(named: "ic_burger"), for: .normal)
        btnHomeBurger.contentHorizontalAlignment = .right
    
        btnHomeBurger.sizeToFit()
        
        btnHomeBurger.touchUpInside { [weak self] (sender) in
            self?.leftBurgerMenuClicked()
        }
        
        btnHomeBurger.CViewSetHeight(height: 35)
        btnHomeBurger.CViewSetWidth(width: 35)
        viewBurgger.addSubview(btnHomeBurger)
        
        viewBurgger.CViewSetHeight(height: btnHomeBurger.CViewHeight)
        viewBurgger.CViewSetWidth(width: btnHomeBurger.CViewWidth)
        
        return viewBurgger
    }
}

//MARK:- Action Event
extension ParentVC {
    
    @objc func leftBurgerMenuClicked() {
        //appDelegate.showOrHideSidemenu()
    }
}

//MARK:- Set SearchBar in Navigation
extension ParentVC {
    
    func setNavigationSearchBar() {
        
        let search = UISearchBar(
            frame: CGRect(
                x: 0,
                y: 0,
                width: UIDevice.screenWidth,
                height: 80
            )
        )
        
        search.tintColor = .black
        search.placeholder = "Search..."
        self.navigationController?.navigationBar.topItem?.titleView = search
        let cancelButton = UIButton()
        
        cancelButton.setTitle(
            "Cancel",
            for: .normal
        )
        
        cancelButton.addTarget(
            self,
            action: #selector(onCancel),
            for: .touchUpInside
        )
        
        let rightBarItem = UIBarButtonItem(customView: cancelButton)
        self.navigationItem.rightBarButtonItem = rightBarItem
    }
    
    @objc func onCancel() {
        
    }
}

