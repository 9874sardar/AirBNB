//
//  ProfileView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 16/01/26.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack{
            VStack(alignment: .leading, spacing: 24){
                VStack(alignment: .leading, spacing: 8) {
                    Text("Profile")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                    Text("Login to start planning your next trip")
                }
                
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
                
                HStack{
                    Text("Don't have a account ?")
                    
                    Text("Sign up")
                        .fontWeight(.semibold)
                        .underline()
                }
                .font(.caption)
                
            }
            
            VStack(spacing:24){
                ProfileOptionRowView(imageName: "gear", title: "title")
                ProfileOptionRowView(imageName: "gear", title: "Accessebility")
                ProfileOptionRowView(imageName: "questionmark.circle", title: "Visit the help center")
            }
            .padding(.vertical)
        }
        .padding()
    }
}

#Preview {
    ProfileView()
}
