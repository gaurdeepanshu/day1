//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI
var movielist = ["M1", "M2", "M3", "M4"]
 var categorylist = ["Action", "Horrer", "Romantic" ]
struct ContentView3: View {
    var body: some View{
        TabView{
            VStack(spacing:0){
                homeheaderleft
                
                homecontentscroll
               
           }
            .tabItem{
                Image(systemName: "house")
                Text("home")
            }
            .ignoresSafeArea()
            .background(Color.black)
            VStack(spacing:0){
                homeheaderleft
                
                homecontentscroll
               
            } .tabItem{
                Image(systemName: "play")
                Text("movies")
            }
            .ignoresSafeArea()
            .background(Color.black)
           
        }
      
        .tint(Color.red)
    }

}
var homeheaderleft: some View {
    ZStack{
        Color.black
            .frame(height: 100)
        Image("logo")
            .resizable()
            .scaledToFit()
            . frame(width: 100, height: 100)
            .offset(x: -150, y: 0)
        
        Text("Netflix")
            .foregroundColor(.black)
            .font(.system(size: 20, weight: .bold))
            .frame(height:5)
            .offset(x: 0, y: 28)
        
        
    }
}
var homecontentscroll: some View{
    
    ScrollView(.vertical){
        ForEach(categorylist, id:  \.self){index in
            
            VStack(spacing: 0){
                Text ("\(index)")
                    .foregroundColor(Color.white)
                    .padding(.horizontal)
                ScrollView(.horizontal){
                    
                    
                    HStack{
                        ForEach(movielist, id:  \.self){IMAG in
                            Spacer()
                            
                            VStack{
                                VStack(alignment: .leading, spacing: 8){
                                    Image("\(IMAG)")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 100, height: 100)
                                        .clipped()
                                    
                                }
                                
                            }
                            
                        }
                    }
                }
            }
            
        }
    }
}

#Preview {
    ContentView3()
}
