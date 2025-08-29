#  Check Box Button Group


##Added class
MICheckboxButton
MICheckBoxGroup

- Create button in storybourd viewController
Added class to MICheckboxButton

- Config all proparty Attributed inspector  
Button type => Custom
Button style => .default
Button ContentHorizontalAlignment => .right  

- Config in ViewController

class ViewController: UIViewController, CheckBoxGroupDelegate {
    
    @IBOutlet weak var b1: MICheckboxButton!
    @IBOutlet weak var b2: MICheckboxButton!
    @IBOutlet weak var b3: MICheckboxButton!
    
    var checkBoxGroup: MICheckBoxGroup!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkBoxGroup = MICheckBoxGroup()
        checkBoxGroup.delegate = self
        checkBoxGroup.appendToCheckBoxGroup(checkboxButtons: [b1,b2,b3])
    }
    
    func checkBoxClicked(selectedArray: [String]) {
        print(selectedArray)
    }
}


