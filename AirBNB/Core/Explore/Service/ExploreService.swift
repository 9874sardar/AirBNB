//
//  ExploreService.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 18/01/26.
//

import Foundation

class ExploreService {
    func fetchListings () async throws -> [Listing] {
        return DeveloperPreview.shared.listings
    }
}
