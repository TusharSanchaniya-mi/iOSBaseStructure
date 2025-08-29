# Common Loader


## this folder contains seperate code of custom Common Loader.

...
###### Description:
...

* Here user can drag and drop this folder and use it in your contoller to show loader in your application.
* Loader contains Simple Loader, Loader with Horizontal text message, Loader with Vertical text message.
* You have to pass height & width for Loader background as per your requirement and also you can change background color of contain view.
* Here for Loader with text message you can customize text color of message, font of text and text alignment. 

...
###### For using loader in your project please refer below example :
...

    class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
            AppLoader.shared.showLoader(viewController: self, type: .activityIndicatorWithHorizontalMessage, message: "Loading",bgHeight: 120.0, bgWidth: 120.0)
            AppLoader.shared.setContainViewBgColor(bgColor: .gray)
            AppLoader.shared.setLblMessageTextColor(textColor: .red)
        }
    }

* Here the showLoader(viewController: self, type: .activityIndicatorWithHorizontalMessage, message: "Loading",bgHeight: 120.0, bgWidth: 120.0) is our common loader in which you have to pass loader type , message is Optional , background height & width for loader background view.

* The other two line :
            
            AppLoader.shared.setContainViewBgColor(bgColor: .gray)
            AppLoader.shared.setLblMessageTextColor(textColor: .red)
            
are the examples for customizing color of loader background view and text color of message.

...
## NOTE: If you are setting color for the contain view of loader and using loader with text option then you have to pass minimun height and width of value 120.0 to show loader with colored background view .
...
