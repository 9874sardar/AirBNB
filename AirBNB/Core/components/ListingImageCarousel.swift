//
//  ListingImageCarousel.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 04/01/26.
//

import SwiftUI

struct ListingImageCarousel: View {
    let listing: Listing
    var body: some View {
        TabView{
            ForEach(listing.imageURLs,id:\.self){ image in
                Image(image)
                    .resizable()
                    .scaledToFill()
            }
        }
        .tabViewStyle(.page)
    }
}

#Preview {
    ListingImageCarousel(listing: DeveloperPreview.shared.listings[0])
}
