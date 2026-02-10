//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
         ZStack {
            (Color.gray)
            VStack{
                Color.red
                    .frame(height: 80)
                Spacer()
                HStack{
                    Spacer()
                    Color.blue
                        .frame(width: 80)
            
                    
                }
                
            }
            
        }.frame(height: 250)

    }
}


#Preview {
    ContentView()
}
