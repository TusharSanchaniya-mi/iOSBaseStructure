#  Country Picker

#### Country Picker Configuration step by step

- Create View in ViewController and Added class MIPhoneNumberView
- Access all componets like textfield contry code label and line view is all are public to modify 

---------------------------------------
class CustomComponetsVC: ViewController {

    @IBOutlet weak var txtField: MIPhoneNumberView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        txtField.layer.cornerRadius = 10
        txtField.countryCodeLabel.textColor = .red
        txtField.textField.attributedPlaceholder = NSAttributedString(
            string: "Placeholder",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.red]
        )
    }
}
---------------------------------------

## Use Picker without textfield like

### Config picker
  
 Alert Type
    - alert
    - actionSheet
 
 Picker Type 
    - country
    - phoneCode
    - currency

---------------------------------------
    @IBAction func btnClicked(_ sender: UIButton) {
        let alert = UIAlertController(style: .alert / .actionSheet)
        alert.addLocalePicker(type: .country / .phoneCode / .currency) { info in 
            print(info?.country ?? "")
        }
        alert.addAction(title: "Cancel", style: .cancel)
        alert.show()
    }
---------------------------------------

## Dependancy Extention 

extension UISearchBar {
    
    var textField: UITextField? {
        return value(forKey: "searchField") as? UITextField
    }
    
    func setSearchIcon(image: UIImage) {
        setImage(image, for: .search, state: .normal)
    }
    
    func setClearIcon(image: UIImage) {
        setImage(image, for: .clear, state: .normal)
    }
}
