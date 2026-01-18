//
//  DestinationSearchView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 07/01/26.
//

import SwiftUI

enum destinationSearchFilter {
    case location
    case dates
    case guests
}

struct DestinationSearchView: View {
    @Binding var toggleDestinationSearchView : Bool
    @State var destination: String = ""
    @State private var selectedField : destinationSearchFilter = .location
    @State private var fromDate = Date()
    @State private var toDate = Date()
    @State private var headCount: Int = 0
    
    var body: some View {
        VStack{
            
            //close button
            HStack(){
                
                Button {
                    toggleDestinationSearchView.toggle()
                }label: {
                    Image(systemName: "xmark.circle")
                        .imageScale(.large)
                        .foregroundStyle(.black)
                }
                .padding(.horizontal,20)
                Spacer()
                if !destination.isEmpty{
                    Button("Clear"){
                        destination = ""
                    }
                    .foregroundStyle(.black)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                }
            }
            .padding()
            
            //destination field area
            VStack(alignment: .leading){
                if selectedField == .location{
                    Text("Where to ?")
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .font(.headline)
                        TextField("Search Destination",text: $destination)
                            .font(.subheadline)
                    }
                    .frame(height: 44)
                    .padding(.horizontal)
                    .overlay{
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(lineWidth: 1.0)
                            .foregroundStyle(Color(.systemGray4))
                    }
                }else{
                    collapasePickerView(title: "where", description: "Destination")
                        .onTapGesture {
                            withAnimation(.snappy) {
                                selectedField = .location
                            }
                        }
                }
            }
            .modifier(collapasibleDestinationViewModifier())
            .frame(height: selectedField == .location ? 180 : 64)
                .onTapGesture {
                    withAnimation(.snappy) {
                        selectedField = .location
                    }
                }
            
            
            // add dates
            VStack(alignment: .leading){
                if selectedField == .dates{
                    Text("When's your trip?")
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    VStack{
                        DatePicker("From", selection: $fromDate, displayedComponents: .date)
                        Divider()
                        DatePicker("To", selection: $toDate, displayedComponents: .date)
                    }
                    .foregroundStyle(.gray)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    
                }  else {
                    collapasePickerView(title: "when", description: "Add dates")
                        .onTapGesture {
                            withAnimation(.snappy) {
                                selectedField = .dates
                            }
                        }
                }
            }
            .modifier(collapasibleDestinationViewModifier())
            .frame(height: selectedField == .dates ? 180 : 64)
                .onTapGesture {
                    withAnimation(.snappy) {
                        selectedField = .dates
                    }
                }
           
            
            //add guests
            VStack(alignment: .leading){
                if selectedField == .guests{
                    Text("Who's coming?")
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    Stepper{
                        Text("\(headCount) adults")
                    }onIncrement: {
                        headCount += 1
                    }onDecrement: {
                        if headCount != 0{
                            headCount -= 1
                        }
                    }
                    
                    
                }  else {
                    collapasePickerView(title: "who", description: "Add Guests")
                        .onTapGesture {
                            withAnimation(.snappy) {
                                selectedField = .guests
                            }
                        }
                }
            }
            .modifier(collapasibleDestinationViewModifier())
            .frame(height: selectedField == .guests ? 140 : 64)
                .onTapGesture {
                    withAnimation(.snappy) {
                        selectedField = .guests
                    }
                }
            Spacer()
        }
    }
}

#Preview {
    DestinationSearchView(toggleDestinationSearchView: .constant(false))
}

struct collapasibleDestinationViewModifier : ViewModifier{
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding()
            .shadow(radius: 10)
    }
}

struct collapasePickerView : View {
    let title: String
    let description: String
    
    var body: some View {
        VStack{
            HStack{
                Text(title)
                    .foregroundStyle(.gray)
                Spacer()
                Text(description)
            }
            .font(.subheadline)
            .fontWeight(.semibold)
        }
//        .padding()
//        .background(.white)
//        .clipShape(RoundedRectangle(cornerRadius: 14))
//        .padding()
//        .shadow(radius: 10)
    }
}
