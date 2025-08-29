//
//  Datum.swift
//  Model Generated using http://www.jsoncafe.com/ 
//  Created on January 8, 2020

import Foundation

struct MDLData : Codable {
    
    let accountType : Int?
    let address : String?
    let annualIncomeId : Int?
    let badgeCnt : Int?
    let blockUnblockStatus : Int?
    let city : String?
    let cityId : Int?
    let cityName : String?
    let country : Int?
    let countryId : Int?
    let countryName : String?
    let dob : String?
    let educationId : Int?
    let email : String?
    let emailNotify : Int?
    let employmentStatus : Int?
    let firstName : String?
    let friendBlockUnblockStatus : Int?
    let friendReportStatus : Int?
    let friendStatus : Int?
    let gender : Int?
    let image : String?
    let langId : Int?
    let lastName : String?
    let latitude : Float?
    let longitude : Float?
    let mobile : String?
    let profession : String?
    let profileUrl : String?
    let pushNotify : Int?
    let relationshipId : Int?
    let religion : String?
    let shortBiography : String?
    let stateId : Int?
    let stateName : String?
    let step : Int?
    let totalAds : Int?
    let totalDataUploaded : Int?
    let totalFriends : Int?
    let totalLike : Int?
    let totalPost : Int?
    let userId : Int?
    let userType : Int?
    let visibleToFriend : Int?
    let visibleToOther : Int?
    
    enum CodingKeys: String, CodingKey {
        case accountType = "account_type"
        case address = "address"
        case annualIncomeId = "annual_income_id"
        case badgeCnt = "badge_cnt"
        case blockUnblockStatus = "block_unblock_status"
        case city = "city"
        case cityId = "city_id"
        case cityName = "city_name"
        case country = "country"
        case countryId = "country_id"
        case countryName = "country_name"
        case dob = "dob"
        case educationId = "education_id"
        case email = "email"
        case emailNotify = "email_notify"
        case employmentStatus = "employment_status"
        case firstName = "first_name"
        case friendBlockUnblockStatus = "friend_block_unblock_status"
        case friendReportStatus = "friend_report_status"
        case friendStatus = "friend_status"
        case gender = "gender"
        case image = "image"
        case langId = "lang_id"
        case lastName = "last_name"
        case latitude = "latitude"
        case longitude = "longitude"
        case mobile = "mobile"
        case profession = "profession"
        case profileUrl = "profile_url"
        case pushNotify = "push_notify"
        case relationshipId = "relationship_id"
        case religion = "religion"
        case shortBiography = "short_biography"
        case stateId = "state_id"
        case stateName = "state_name"
        case step = "step"
        case totalAds = "total_ads"
        case totalDataUploaded = "total_data_uploaded"
        case totalFriends = "total_friends"
        case totalLike = "total_like"
        case totalPost = "total_post"
        case userId = "user_id"
        case userType = "user_type"
        case visibleToFriend = "visible_to_friend"
        case visibleToOther = "visible_to_other"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        accountType = try values.decodeIfPresent(Int.self, forKey: .accountType)
        address = try values.decodeIfPresent(String.self, forKey: .address)
        annualIncomeId = try values.decodeIfPresent(Int.self, forKey: .annualIncomeId)
        badgeCnt = try values.decodeIfPresent(Int.self, forKey: .badgeCnt)
        blockUnblockStatus = try values.decodeIfPresent(Int.self, forKey: .blockUnblockStatus)
        city = try values.decodeIfPresent(String.self, forKey: .city)
        cityId = try values.decodeIfPresent(Int.self, forKey: .cityId)
        cityName = try values.decodeIfPresent(String.self, forKey: .cityName)
        country = try values.decodeIfPresent(Int.self, forKey: .country)
        countryId = try values.decodeIfPresent(Int.self, forKey: .countryId)
        countryName = try values.decodeIfPresent(String.self, forKey: .countryName)
        dob = try values.decodeIfPresent(String.self, forKey: .dob)
        educationId = try values.decodeIfPresent(Int.self, forKey: .educationId)
        email = try values.decodeIfPresent(String.self, forKey: .email)
        emailNotify = try values.decodeIfPresent(Int.self, forKey: .emailNotify)
        employmentStatus = try values.decodeIfPresent(Int.self, forKey: .employmentStatus)
        firstName = try values.decodeIfPresent(String.self, forKey: .firstName)
        friendBlockUnblockStatus = try values.decodeIfPresent(Int.self, forKey: .friendBlockUnblockStatus)
        friendReportStatus = try values.decodeIfPresent(Int.self, forKey: .friendReportStatus)
        friendStatus = try values.decodeIfPresent(Int.self, forKey: .friendStatus)
        gender = try values.decodeIfPresent(Int.self, forKey: .gender)
        image = try values.decodeIfPresent(String.self, forKey: .image)
        langId = try values.decodeIfPresent(Int.self, forKey: .langId)
        lastName = try values.decodeIfPresent(String.self, forKey: .lastName)
        latitude = try values.decodeIfPresent(Float.self, forKey: .latitude)
        longitude = try values.decodeIfPresent(Float.self, forKey: .longitude)
        mobile = try values.decodeIfPresent(String.self, forKey: .mobile)
        profession = try values.decodeIfPresent(String.self, forKey: .profession)
        profileUrl = try values.decodeIfPresent(String.self, forKey: .profileUrl)
        pushNotify = try values.decodeIfPresent(Int.self, forKey: .pushNotify)
        relationshipId = try values.decodeIfPresent(Int.self, forKey: .relationshipId)
        religion = try values.decodeIfPresent(String.self, forKey: .religion)
        shortBiography = try values.decodeIfPresent(String.self, forKey: .shortBiography)
        stateId = try values.decodeIfPresent(Int.self, forKey: .stateId)
        stateName = try values.decodeIfPresent(String.self, forKey: .stateName)
        step = try values.decodeIfPresent(Int.self, forKey: .step)
        totalAds = try values.decodeIfPresent(Int.self, forKey: .totalAds)
        totalDataUploaded = try values.decodeIfPresent(Int.self, forKey: .totalDataUploaded)
        totalFriends = try values.decodeIfPresent(Int.self, forKey: .totalFriends)
        totalLike = try values.decodeIfPresent(Int.self, forKey: .totalLike)
        totalPost = try values.decodeIfPresent(Int.self, forKey: .totalPost)
        userId = try values.decodeIfPresent(Int.self, forKey: .userId)
        userType = try values.decodeIfPresent(Int.self, forKey: .userType)
        visibleToFriend = try values.decodeIfPresent(Int.self, forKey: .visibleToFriend)
        visibleToOther = try values.decodeIfPresent(Int.self, forKey: .visibleToOther)
    }
    
}
