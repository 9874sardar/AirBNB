//
//  Listing.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 17/01/26.
//

import Foundation

struct Listing: Identifiable, Codable,Hashable{
    let id : String
    let ownerUID : String
    let ownerName : String
    let ownerImageURL : String
    let numberOfBathroom : Int
    let numberOfBedroom : Int
    let numberOfGuest : Int
    let numberOfBeds : Int
    var pricePerNight : Int
    let lat : Double
    let long : Double
    var imageURLs : [String]
    var rating : Double
    let address : String
    let city : String
    let state : String
    let title : String
    var features : [ListingFeatures]
    var aminities : [ListingAmenities]
    let type : ListingType
}

enum ListingFeatures: Int , Codable, Identifiable, Hashable{
    case selfCheckIn
    case superHost
    
    var imageName: String{
        switch self {
        case .selfCheckIn : return "door.left.hand.open"
        case .superHost : return "medal"
        }
    }
    
    var title: String{
        switch self {
        case .selfCheckIn : return "Self check-in"
        case .superHost : return "Superhost"
        }
    }
    
    var subtitles: String{
        switch self {
        case .selfCheckIn : return "Check yourself in with the keypad."
        case .superHost : return "Superhost are experienced , high rated host who are committed in providing great stars to guests."
        }
    }
    
    var id : Int {
        return self.rawValue
    }
}

enum ListingAmenities: Int , Codable, Identifiable, Hashable{
    case pool
    case kitchen
    case wifi
    case laundry
    case tv
    case alarm
    case office
    case balcony
    
    var title: String {
        switch self {
        case .pool: return "Pool"
        case .kitchen: return "Kitchen"
        case .wifi: return "Wifi"
        case .laundry: return "Laundry"
        case .tv: return "TV"
        case .alarm: return "Alarm System"
        case .office : return "Office"
        case .balcony: return "Balcony"
        }
    }
    
    var imageName: String {
        switch self {
        case .pool: return "figure.pool.swim"
        case .kitchen: return "fork.knife"
        case .wifi: return "Wifi"
        case .laundry: return "washer"
        case .tv: return "tv"
        case .alarm: return "checkerboard.shield"
        case .office : return "pencil.and.ruler.fill"
        case .balcony: return "building"
        }
    }
    
    
    var id : Int {
        return self.rawValue
    }
}

enum ListingType: Int, Codable, Identifiable, Hashable {
    case apartment
    case house
    case townHouse
    case villa

    var description: String {
        switch self {
        case .apartment:
            return "Apartment"
        case .house:
            return "House"
        case .townHouse:
            return "Town Home"
        case .villa:
            return "Villa"
        }
    }

    var id: Int {
        return self.rawValue
    }
}
