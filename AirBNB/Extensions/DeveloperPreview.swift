//
//  DeveloperPreview.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 17/01/26.
//

import Foundation

class DeveloperPreview{
    
    static let shared = DeveloperPreview()
    var listings: [Listing] = [

        .init(
            id: NSUUID().uuidString,
            ownerUID: NSUUID().uuidString,
            ownerName: "John Smith",
            ownerImageURL: "male-profile-photo",
            numberOfBathroom: 4,
            numberOfBedroom: 3,
            numberOfGuest: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            lat: 25.7850,
            long: -80.1936,
            imageURLs: ["listing1","listing2","listing3","listing4"],
            rating:4.86,
            address: "bangok",
            city: "thailand",
            state: "Miami Villa",
            title: "124 Main St",
            features: [.selfCheckIn, .superHost],
            aminities: [.wifi, .alarm, .balcony, .laundry, .tv],
            type: .villa
        ),

        .init(
            id: NSUUID().uuidString,
            ownerUID: NSUUID().uuidString,
            ownerName: "John Smith",
            ownerImageURL: "male-profile-photo",
            numberOfBathroom: 4,
            numberOfBedroom: 3,
            numberOfGuest: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            lat: 25.7706,
            long: -80.1340,
            imageURLs: ["listing1","listing2","listing3","listing4"],
            rating: 4.86,
            address: "mumbai",
            city: "maharastra",
            state: "Miami Beach House",
            title:"124 Main St",
            features: [.selfCheckIn, .superHost],
            aminities: [.wifi, .alarm, .tv, .kitchen, .office],
            type: .house
        ),

        .init(
            id: NSUUID().uuidString,
            ownerUID: NSUUID().uuidString,
            ownerName: "Steve Johnson",
            ownerImageURL: "male-profile-photo",
            numberOfBathroom: 4,
            numberOfBedroom: 3,
            numberOfGuest: 4,
            numberOfBeds: 4,
            pricePerNight: 763,
            lat: 25.7650,
            long: -80.1936,
            imageURLs: ["listing1","listing2","listing3","listing4"],
            rating: 4.32,
            address:"Beautiful Miami apartment in downtown Brickell",
            city: "Florida",
            state: "Miami",
            title:"124 Main St",
            features: [.selfCheckIn, .superHost],
            aminities: [.wifi, .alarm, .balcony],
            type: .apartment
        ),

        .init(
            id: NSUUID().uuidString,
            ownerUID: NSUUID().uuidString,
            ownerName: "Harry Styles",
            ownerImageURL: "male-profile-photo",
            numberOfBathroom: 4,
            numberOfBedroom: 3,
            numberOfGuest: 4,
            numberOfBeds: 4,
            pricePerNight: 763,
            lat: 34.2000,
            long: -118.0426,
            imageURLs: ["listing1","listing2","listing3","listing4"],
            rating:4.97,
            address:"Beautiful Los Angeles home in Malibu",
            city: "California",
            state: "Los Angeles",
            title: "124 Main St",
            features: [.selfCheckIn, .superHost],
            aminities: [.wifi, .alarm, .pool],
            type: .apartment
        ),

        .init(
            id: NSUUID().uuidString,
            ownerUID: NSUUID().uuidString,
            ownerName: "Timothy Chalamet",
            ownerImageURL: "male-profile-photo",
            numberOfBathroom: 4,
            numberOfBedroom: 3,
            numberOfGuest: 4,
            numberOfBeds: 4,
            pricePerNight: 763,
            lat: 34.1000,
            long: -118.1426,
            imageURLs: ["listing1","listing2","listing3","listing4"],
            rating:4.91,
            address:"Beautiful Los Angeles home in the Hollywood Hills",
            city: "Owned city",
            state: "Los tariq",
            title: "124 Main St",
            features: [.selfCheckIn, .superHost],
            aminities: [.wifi, .alarm, .balcony, .tv],
            type: .house
        )
    ]

}
