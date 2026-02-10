//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI

struct ContentView2: View {
    var body: some View {
        VStack(spacing:12){
            ZStack{
                Color.blue
                    .frame(height: 140)
                Text("Profile")
                    .foregroundColor(.white)
                    .bold()
                
            }
            ScrollView(.vertical){
                ForEach(0..<100, id:  \.self){index in
                    
                    HStack{
                        Image(systemName: "person.fill")
                            .resizable()
                            .frame(width: 40)
                            .frame(height: 40)
                        VStack(alignment:.leading){
                            Text("Deepanshu Gaur")
                                .bold()
                            Text("dgaur4575@gmail.com")
                                .bold()
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                }
            }
        }
    }
}
#Preview {
    ContentView2()
}
