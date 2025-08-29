# UITextField Extension with UIDatePicker

This UITextField extension provides a convenient way to add a UIDatePicker to UITextField instances, allowing users to easily select dates. It includes various customization options such as setting the date format, date style, minimum and maximum dates, and more.

Ensure that you have a UITextField instance to work with.

To add a UIDatePicker to your UITextField and configure its behavior, use the following methods:

- setDatePickerMode(mode:): Set the UIDatePicker mode (e.g., date, time, date and time).
- setDatePickerStyle(style:): Set the UIDatePicker style (iOS 13.4+).
- setMaximumDate(maxDate:): Set the maximum selectable date.
- setMinimumDate(minDate:): Set the minimum selectable date.
- setDateFormatterStyle(dateStyle:): Set the date style for formatting the displayed date.

To enable the UIDatePicker in your UITextField and receive selected date updates, use the setDatePickerWithDateFormat method:

- setDatePickerWithDateFormate(dateFormate:defaultDate:isPrefilledDate:selectedDateHandler:): 
This method allows you to configure the UIDatePicker, set the date format, provide a default date (if needed), specify whether to prefill the UITextField with the default date, and handle date selection using a callback block.

Example usage:

textField.setDatePickerMode(mode: .date)
if #available(iOS 13.4, *) {
    textField.setDatePickerStyle(style: .wheels)
} else {
    // Fallback on earlier versions            
}
textField.setMinimumDate(minDate: Date())
textField.setDatePickerWithDateFormate(
    dateFormate: "dd/MM/yyyy",
    defaultDate: nil,
    isPrefilledDate: false
) { selectedDate in
    // Handle the selected date
}


# UITextField Extension with Custom PickerView

This UITextField extension allows you to easily associate a UIPickerView with a UITextField. It provides a convenient way to select data from the UIPickerView and handle the selected data using callback functions.

## Features

- Automatically adds a UIPickerView as the input view for the UITextField.
- Supports both regular data arrays and Core Data entities.
- Provides options for customizing UIPickerView data, sorting, and filtering.
- Allows you to handle the selected data through a callback function.
- Includes a toolbar with a "Done" button for dismissing the UIPickerView.

Ensure that you have a UITextField instance to work with.

To add a UIPickerView to your UITextField and configure its behavior, use the following methods:

- setPickerData(arrPickerData:doneCompletionHandler:pickerDataHandler:)
This method allows you to set an array of data for the UIPickerView. You can also provide a custom completion handler to be called when the "Done" button is pressed.

Example usage:

textField.setPickerData(
    arrPickerData: ["Option 1", "Option 2", "Option 3"],
    pickerDataHandler: { selectedData, _, _ in
        // Handle the selected data
    }
)

- setPickerData(entityClass:predicate:sortDescriptors:key:doneCompletionHandler:pickerDataHandler:)
Use this method to populate the UIPickerView with Core Data entities. You can specify a predicate, sort descriptors, and the key to display in the UIPickerView.

Example usage:

textField.setPickerData(
    entityClass: YourCoreDataEntity.self,
    predicate: nil,
    sortDescriptors: [NSSortDescriptor(key: "name", ascending: true)],
    key: "name",
    pickerDataHandler: { selectedData, _, _ in
        // Handle the selected data
    }
)

You can customize the appearance and behavior of the UIPickerView further by modifying the extension code as needed.
