//
//  AppUserDefault.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation


let AppUserDefaults = UserDefaults.standard

/**
 ```
Example :
Defaults[.version] = "addasdsaad adssadsad"
print(Defaults[.version] ?? "")
```
*/

enum UserDefaultsKeys : String{
    case version = "version"
    case authorization = "Authorization"
}

extension UserDefaults {
    
    subscript<T>(key: UserDefaultsKeys) -> T? {
        get {
            return value(forKey: key.rawValue) as? T
        }
        set {
            set(newValue, forKey: key.rawValue)
            synchronize()
        }
    }
}
