//
//  SearchAndFindView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 04/01/26.
//

import SwiftUI

struct SearchAndFindView: View {
    var body: some View {
        HStack{
            Image(systemName: "magnifyingglass")
            
            VStack(alignment: .leading,spacing: 2){
                Text("Search")
                    .font(.caption2)
                    .fontWeight(.semibold)
                Text("Where to go ?")
                    .font(.caption2)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            
            Button (action:{}, label: {
                Image(systemName: "line.3.horizontal.decrease.circle")
            })
            .foregroundStyle(.black)

        }
        .padding()
        .overlay{
            Capsule()
                .stroke(lineWidth: 0.5)
                .foregroundStyle(Color(.systemGray5))
                .shadow(radius: 2)
        }
        .padding()
    }
}

#Preview {
    SearchAndFindView()
}
