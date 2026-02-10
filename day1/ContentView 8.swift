//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI
var Column1 = [
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1)
]

struct ContentView8: View {
    var body: some View{
      
        VStack{
            HStack{
                
                ZStack{
                    Rectangle()
                        .frame(height: 30)
                        .opacity(0.2)
                        .cornerRadius(30)
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 20)
                            .padding(5)
                            .opacity(0.5)
                        Spacer()
                        Text("search with meta AI")
                            .opacity(0.5)
                        
                        Spacer()
                        
                    }
                    
                    
                }
                .padding(5)
                
            }
        }
        
        Spacer()
        VStack{
            ScrollView(.vertical, showsIndicators: false){
                LazyVGrid(columns: column1,alignment: .leading, spacing: 1){
                    ForEach(POSTS,id: \.self){item in
                        Image("\(item)")
                            .resizable()
                            .clipped()
                        
                            .frame(minHeight:100)
                            .frame(maxHeight: .infinity)
                            .aspectRatio(1/1.5, contentMode: .fill)
                    }      }
            }
        }
    }
}
#Preview {
    ContentView8()
    
}
