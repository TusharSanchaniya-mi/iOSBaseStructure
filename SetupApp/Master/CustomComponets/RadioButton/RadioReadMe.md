#  Radio Button Group


##Added class
MIRadioButton
MIRadioButtonGroup

- Create button in storybourd viewController
Added class to MIRadioButton

- Config all proparty Attributed inspector  
Button type => Custom
Button style => .default
Button ContentHorizontalAlignment => .right  

- Config in ViewController

class ViewController: UIViewController, RadioButtonGroupDelegate {
    
    @IBOutlet weak var button1: MIRadioButton!
    @IBOutlet weak var button2: MIRadioButton!
    
    var radioButtonGroup: MIRadioButtonGroup!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        radioButtonGroup = MIRadioButtonGroup()
        radioButtonGroup.delegate = self
        radioButtonGroup.appendToRadioGroup(radioButtons: [button1,button2])
    }
    
    func radioButtonClicked(button: MIRadioButton) {
        print(button.titleLabel?.text ?? "")
    }
}

