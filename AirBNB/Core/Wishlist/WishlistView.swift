//
//  WishlistView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 17/01/26.
//

import SwiftUI

struct WishlistView: View {
    var body: some View {
        NavigationStack{
            VStack(alignment:.leading,spacing: 32){
                VStack(alignment:.leading,spacing: 4){
                    Text("Login to view your wishlist")
                        .font(.headline)
                    
                    Text("You can create edit and view wishlist once you've logged in")
                        .font(.footnote)
                    
                }
                .padding()
                Button{
                    
                }label: {
                    Text("Login")
                        .foregroundStyle(.white)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 360,height: 46)
                        .background(.pink)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                Spacer()
            }
            .padding()
            .navigationTitle("WishLists")
        }
    }
}

#Preview {
    WishlistView()
}
