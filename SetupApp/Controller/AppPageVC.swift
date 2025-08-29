//
//  AppPageVC.swift
//  Tomato
//
//  Created by mac-00020 on 04/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

/// Delegate metho is used for monitoring currant selected page view
/// Whenever user swipe `Left to Right` or `Right to Left`, it will give you selected index
protocol AppPageVCDelegate : AnyObject {

    func changedController(index:Int)
}

class AppPageVC: UIPageViewController {
    
    weak var mDelegate : AppPageVCDelegate?
    
    //MARK: - IBOutlet/Object/Variable Declaration
    var orderedViewControllers: [UIViewController] = [UIViewController]()
    
    var currentIndex : Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.dataSource = self
        self.delegate = self
    }
    
    /// This method is used to configure UIPageViewController
    ///  `Example`
    ///  /**
    ///  ```
    ///  fileprivate func configurePageViewController() {
    ///    self.appPageVC?.mDelegate = self
    ///    infoVC = RestaurantInfoDetailVC.instantiateFrom(appStoryboard: .Restaurant)
    ///    menuVC = RestaurantDetailMenuVC.instantiateFrom(appStoryboard: .Restaurant)
    ///    let arrPage : [UIViewController] = [infoVC, menuVC].compactMap({$0})
    ///    self.appPageVC?.config(controllers: arrPage)
    /// }
    ///  ```
    ///  */
    /// - Parameter controllers: Array of UIViewControler
    func config(controllers :[UIViewController]){
        self.orderedViewControllers = controllers
        if let firstViewController = orderedViewControllers.first {
            setViewControllers([firstViewController], direction: .forward, animated: true, completion: nil)
        }
    }
    
    /// If you want to change the current page dynamic
    /// /**
    /// ```
    /// self.appPageVC?.setViewControllerAt(index: <#index#>)
    /// ```
    /// */
    /// - Parameter index: Move to at index
    func setViewControllerAt(index:Int) {
        
        guard index < orderedViewControllers.count else {
            return
        }
        var direction = UIPageViewController.NavigationDirection.forward
        if currentIndex > index {
            direction = UIPageViewController.NavigationDirection.reverse
        }
        currentIndex = index
        setViewControllers([orderedViewControllers[index]],direction: direction,animated: true,completion: nil)
    }
    
    fileprivate func changedController(index:Int){
        mDelegate?.changedController(index: index)
    }
    
    //MARK: - Memory management methods
    deinit {
        print("### deinit -> \(self.className)")
    }
}

//MARK: - UIPageViewControllerDelegate,UIPageViewControllerDataSource
extension AppPageVC : UIPageViewControllerDelegate,UIPageViewControllerDataSource {
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        if completed {
            guard let vc = self.viewControllers?.last else { return }
            if let index = self.orderedViewControllers.firstIndex(where: { $0 == vc }) {
                currentIndex = index
                changedController(index: index)
            }
        }
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let viewControllerIndex = orderedViewControllers.firstIndex(of: viewController ) else {
            return nil
        }
        
        let previousIndex = viewControllerIndex - 1
        
        // User is on the first view controller and swiped left to loop to
        // the last view controller.
        guard previousIndex >= 0 else {
            //return orderedViewControllers.last
            // Uncommment the line below, remove the line above if you don't want the page control to loop.
            return nil
        }
        
        guard orderedViewControllers.count > previousIndex else {
            return nil
        }
        
        return orderedViewControllers[previousIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
       
        guard let viewControllerIndex = orderedViewControllers.firstIndex(of: viewController ) else {
            return nil
        }
        
        let nextIndex = viewControllerIndex + 1
        let orderedViewControllersCount = orderedViewControllers.count
        
        // User is on the last view controller and swiped right to loop to
        // the first view controller.
        guard orderedViewControllersCount != nextIndex else {
            //return orderedViewControllers.first
            // Uncommment the line below, remove the line above if you don't want the page control to loop.
            return nil
        }
        
        guard orderedViewControllersCount > nextIndex else {
            return nil
        }
        
        return orderedViewControllers[nextIndex]
    }
}
