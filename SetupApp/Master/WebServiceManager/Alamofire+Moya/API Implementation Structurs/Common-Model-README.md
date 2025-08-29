#  Common-Model-README

## this folder contains common model for Asynch+Await(Actor+Alamofire) and Advanced-Alamofire+Moya.

...
###### Description:
...

* We can use this model with alamofire api response.


````
``` 
###### Example:

* CommonModel
-------------

import Foundation

struct User{

    var address : Addres!
    var company : Company!
    var email : String!
    var id : Int!
    var name : String!
    var phone : String!
    var username : String!
    var website : String!


    /**
     * Instantiate the instance using the passed dictionary values to set the properties values
     */
    init(fromDictionary dictionary: [String:Any]){
        if let addressData = dictionary["address"] as? [String:Any]{
                address = Addres(fromDictionary: addressData)
            }
        if let companyData = dictionary["company"] as? [String:Any]{
                company = Company(fromDictionary: companyData)
            }
        email = dictionary["email"] as? String
        id = dictionary["id"] as? Int
        name = dictionary["name"] as? String
        phone = dictionary["phone"] as? String
        username = dictionary["username"] as? String
        website = dictionary["website"] as? String
    }

}

struct Company{

    var bs : String!
    var catchPhrase : String!
    var name : String!


    /**
     * Instantiate the instance using the passed dictionary values to set the properties values
     */
    init(fromDictionary dictionary: [String:Any]){
        bs = dictionary["bs"] as? String
        catchPhrase = dictionary["catchPhrase"] as? String
        name = dictionary["name"] as? String
    }

}

struct Addres{

    var city : String!
    var geo : Geo!
    var street : String!
    var suite : String!
    var zipcode : String!


    /**
     * Instantiate the instance using the passed dictionary values to set the properties values
     */
    init(fromDictionary dictionary: [String:Any]){
        city = dictionary["city"] as? String
        if let geoData = dictionary["geo"] as? [String:Any]{
                geo = Geo(fromDictionary: geoData)
            }
        street = dictionary["street"] as? String
        suite = dictionary["suite"] as? String
        zipcode = dictionary["zipcode"] as? String
    }

}

struct Geo{

    var lat : String!
    var lng : String!


    /**
     * Instantiate the instance using the passed dictionary values to set the properties values
     */
    init(fromDictionary dictionary: [String:Any]){
        lat = dictionary["lat"] as? String
        lng = dictionary["lng"] as? String
    }
}

```
````



