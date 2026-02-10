//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI

struct ContentView6: View {
    var body: some View{
        VStack{
            HStack{
                Image(systemName: "chevron.left")
                Text("@dogesh_gang")
                Image(systemName: "chevron.down")
                Spacer()
                Image(systemName: "video")
                Image(systemName: "note.text")
                
            }
            List {
                ZStack{
                    Rectangle()
                        .fill(Color.blue)
                        .opacity(0.2)
                        .cornerRadius(20)
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .padding(10)
                        Spacer()
                        Text("search")
                        
                            .foregroundColor(Color.black)
                        
                            .frame(height: 40)
                        Spacer()
                    }
                }
                .listRowSeparator(.hidden)
                VStack{
                    ForEach(1..<15){i in
                        HStack{
                            Circle()
                                .frame(height: 50)
                            Text("jai bheem party")
                            Image(systemName: "camera")
                                .padding(EdgeInsets(top: 0, leading: 150, bottom: 0, trailing: 0))
                            
                          
                        }
                    }
                    
                    
                    }
                .listRowSeparator(.hidden)
           
            }
            .listStyle(.plain)
                }
            }
         
        }
            
        

        
    

    
#Preview {
    ContentView6()
}
