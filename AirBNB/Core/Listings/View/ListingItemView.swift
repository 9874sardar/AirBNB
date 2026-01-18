//
//  ListingItemView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 30/12/25.
//

import SwiftUI

struct ListingItemView: View {
    let listing: Listing
    var body: some View {
        VStack(spacing:8){
            // images
            ListingImageCarousel(listing: listing)
            
            .frame(height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            
            //Listing
            HStack(alignment: .top){
                //details
                VStack(alignment: .leading){
                    Text("\(listing.city), \(listing.state)")
                        .fontWeight(.bold)
                        .foregroundStyle(.black)
                    
                    Text("12 mi away")
                        .foregroundStyle(.gray)
                    
                    
                    Text("Nov 3 - 10")
                        .foregroundStyle(.gray)
                    
                    HStack(){
                        Text("$902")
                            .fontWeight(.semibold)
                            .foregroundStyle(.black)
                        Text("night")
                            .foregroundStyle(.black)
                    }
                    
                }
                
                Spacer()
                
                //rating
                VStack(){
                    
                    HStack(spacing:2){
                        ForEach(1...5,id:\.self){
                            listing in
                            Image(systemName: "star.fill")
                                .foregroundStyle(.black)
                        }
                        
                    }
                    Text("4.86")
                        .foregroundStyle(.black)
                        .padding()
                }
            }
            .font(.footnote)
        }
        .padding()
    }
}

#Preview {
    ListingItemView(listing: DeveloperPreview.shared.listings[0])
}
