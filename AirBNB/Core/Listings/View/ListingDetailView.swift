//
//  ListingDetailView 2.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 05/01/26.
//


//
//  ListingDetailView 2.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 05/01/26.
//


//
//  ListingDetailView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 04/01/26.
//

import SwiftUI
import MapKit

struct ListingDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    let listing : Listing
    var body: some View {
        ScrollView{
            
            ZStack(alignment: .topLeading){
                ListingImageCarousel(listing: listing)
                    .frame(height: 320)
                
                Button{
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.black)
                        .background{
                            Circle()
                                .fill(.white)
                                .frame(width: 42,height: 42)
                        }
                        .padding(48)
                }
            }
            HStack{
                
                VStack{
                    Text("Holiday Inn")
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    HStack(){
                        Image(systemName: "star.fill")
                        Text("4.5")
                        Text("-")
                        Text("26 reviews")
                            .underline()
                    }
                    .font(.caption)
                    Text("Jessore road, Kolkata")
                        .font(.caption)
                    
                }
                .padding()
                Spacer()
            }
            
            
            Divider()
            
            HStack{
                VStack(alignment:.leading){
                    Text("Entire Villa hosted by john smith")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("4 guest - 4 bedrooms - 4 beds - 3 baths ")
                        .font(.caption)
                }
                Spacer()
                Image("profileAvatar")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
            }
            .padding()
            
            Divider()
            
            VStack(alignment: .leading,spacing: 14){
                ForEach(0..<2){ figure in
                    HStack{
                        Image(systemName: "medal.fill")
                        VStack(alignment: .leading){
                            
                            Text("Super host")
                                .font(.footnote)
                                .fontWeight(.semibold)
                            Text("Super host are high rated serice providers , who are high committed towards their guests")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                    }
                    
                }
            }
            
            Divider()
            
            VStack(alignment: .leading,spacing: 14){
                Text("Where you'll sleep")
                    .font(.title2)
                    .fontWeight(.semibold)
                ScrollView(.horizontal,showsIndicators: false){
                    HStack(){
                        
                    ForEach(0...5,id:\.self){ room in
                        VStack(alignment: .leading , spacing: 8){
                            
                        Image(systemName: "house")
                        Text("Room\(room)")
                        }
                    }
                    .frame(width: 130,height: 100)
                    .overlay{
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(lineWidth: 1)
                            .foregroundStyle(.gray)
                    }
                    }
                    
                }
                .scrollTargetBehavior(.paging )
            }
            .padding()
            
            Divider()
            
            VStack(alignment: .leading,spacing: 14){
                Text("Where you will be")
                    .font(.headline)
                
                Map()
                    .frame(width:.infinity,height:220)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
            }
            .padding()
        }
        .toolbar(.hidden,for: .tabBar)
        .ignoresSafeArea()
        .padding(.bottom,64)
        .overlay(alignment: .bottom){
            VStack{
                Divider()
                    .padding(.bottom)
                
                HStack{
                    VStack(alignment: .leading){
                        Text("$500")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("Total before taxes")
                            .font(.footnote)
                        Text("Oct 15 - 20")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .underline()
                    }
                    Spacer()
                    Button() {
                    } label: {
                        Text("Reserve")
                            .frame(width: 120,height: 50)
                            .foregroundStyle(.white)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .background(.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                }
                .padding(.horizontal)
            }
            .background(.white)
        }
    }
}

#Preview {
    ListingDetailView(listing: DeveloperPreview.shared.listings[0])
}
