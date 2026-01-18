//
//  ExploreViewModal.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 18/01/26.
//

import Foundation
internal import Combine

class ExploreViewModal: ObservableObject {
    @Published var listings = [Listing]()
    
    private let service : ExploreService
    
    init (service: ExploreService) {
        self.service = service
        
        Task {await fetchListings()}
    }
    
    func fetchListings() async {
        do{
            self.listings = try await service.fetchListings()
        } catch {
            print("DEBUG : Error fetching listings \(error.localizedDescription)")
        }
    }
}
