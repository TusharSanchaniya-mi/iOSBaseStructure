#  Bottom Sheet

A customizable bottom sheet implementation for iOS applications. It allows you to present a sheet-like interface that can be dragged up or down, making it useful for various UI interactions.

## Features

- Apple Maps bottom sheet behaviour
- Supports panning with UIScrollView and UIView
- Allows adding dimmable background view
- Set sheet content as UIViewController or UINavigationController
- Navigation inside sheet with UINavigationController
- Add one or more sheet stop positions
- Change sheet position programmatically
- Present as many sheet as you want
- Move multiple sheets simultaneously or seperately
- Rubber banding
- Dismiss at bottom


## Manual Installation
You can also manually add the source files from the MIBottomSheet library to your project.


## Example

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func Simple1Click(_ sender: UIButton) {
        let vc = SimpleViewController()
        vc.sheetVC = LabelViewController()
        vc.dataSource = PullToDismissDataSource()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @objc func dismissAction(_ sender: Any){
        sheetCoordinator?.removeSheetChild(item: self)
    }
}

// sample 1
class PullToDismissDataSource: MIBottomSheetCoordinatorDataSource {
    func sheetPositions(_ availableHeight: CGFloat) -> [CGFloat] {
        return [0.5, 1.1].map{$0*availableHeight} /// Trick is to set bottom position to any value more than available height such as 1.1*availableHeight
    }
    
    func initialPosition(_ availableHeight: CGFloat) -> CGFloat {
        return availableHeight*0.5
    }
}

// sample 2
class MyDataSource: MIBottomSheetCoordinatorDataSource {
    func sheetPositions(_ availableHeight: CGFloat) -> [CGFloat] {
        return [0.2, 0.4, 0.6, 0.8].map{$0*availableHeight}
    }
    
    func initialPosition(_ availableHeight: CGFloat) -> CGFloat {
        return availableHeight*0.4
    }
}


class SimpleViewController: UIViewController {
    var sheetCoordinator: MIBottomSheet!
    
    var sheetVC: DraggableItem!
    var useNavController = true
    var dataSource: MIBottomSheetCoordinatorDataSource?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }


    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        
        guard sheetCoordinator == nil else {return}
        sheetCoordinator = MIBottomSheet(parent: self)
        if dataSource != nil{
            sheetCoordinator.dataSource = dataSource!
        }
        
        let vc: UIViewController
        if useNavController {
            vc = UINavigationController(rootViewController: sheetVC)
        }else{
            vc = sheetVC
        }
        sheetVC.sheetCoordinator = sheetCoordinator
        sheetCoordinator.addSheet(vc, to: self, didContainerCreate: { container in
            let f = self.view.frame
            let rect = CGRect(x: f.minX, y: f.minY, width: f.width, height: f.height)
            container.roundCorners(corners: [.topLeft, .topRight], radius: 10, rect: rect)
        })
    }
}

class LabelViewController: UIViewController, Draggable {
    var sheetCoordinator: MIBottomSheet?
    
    @IBOutlet weak var vWNouch: UIView! {
        didSet {
            vWNouch.layer.cornerRadius = 4
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        sheetCoordinator?.startTracking(item: self)

        let add = UIBarButtonItem(title: "Add", style: .plain, target: self, action: #selector(addAction))
        self.navigationItem.leftBarButtonItem = add
        
        let close = UIBarButtonItem(title: "Close", style: .plain, target: self, action: #selector(dismissAction))
        self.navigationItem.rightBarButtonItem = close
        
    }
    
    @objc func dismissAction(_ sender: Any){
        sheetCoordinator?.removeSheetChild(item: self)
    }
    
    @objc func addAction(_ sender: Any){
        let vc = LabelViewController()
        vc.sheetCoordinator = sheetCoordinator
        if sheetCoordinator?.usesNavigationController ?? false{
            navigationController?.pushViewController(vc, animated: true)
        }else{
            sheetCoordinator?.addSheetChild(vc)
        }
    }
}

