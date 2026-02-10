//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI
var column1 = [
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 1)
]
struct ContentView5: View {
    var body: some View{
        VStack(spacing: 0){
            
            ScrollView(.vertical,showsIndicators: false){
                HStack(spacing: 20){
                    Image(systemName: "plus")
                    Spacer()
                    Text("@dogesh_gang")
                        .offset(x: 30)
                    Spacer()
                    Text("@")
                    Image(systemName: "line.horizontal.3")
                    ZStack{
                        
                        
                    }
                }
                
                
                
                HStack(spacing: 20){
                    Circle()
                        .frame(height: 80)
                        .overlay(Circle().stroke(.red, lineWidth: 4))
                    VStack (alignment: .leading, spacing: 10){
                        Text("Dogesh_bhai")
                            .font(.system(size: 15, weight: .medium))
                        HStack(spacing: 40){
                            VStack{
                                Text("\(Int.random(in: 0...1000))")
                                
                                Text("Post")
                            }
                            .font(.system(size: 15, weight: .regular))
                            VStack{
                                Text("\(Int.random(in: 0...1000))")
                                
                                Text("followers")
                            }
                            .font(.system(size: 15, weight: .regular))
                            VStack{
                                Text("\(Int.random(in: 0...1000))")
                                
                                Text("following")
                            }
                            .font(.system(size: 15, weight: .regular))
                        }
                        VStack(alignment: .leading, spacing: 10){
                            HStack{
                                Text("welcome to the dogesh gang !!")
                            }
                                Text("jai baba ki !!")
                            
                            
                        }
                    }
                    Spacer()
                }
                .frame(height: 150, alignment: .leading)
                .padding(EdgeInsets(top: 0, leading: 30, bottom: 0, trailing: 0))
                
                
                
                
                ZStack {
                    VStack{
                        ZStack{
                            Rectangle()
                                .fill(Color.black)
                                .frame(height: 40)
                                .cornerRadius(5)
                                .opacity(2)
                            Text("Professional Dashboard")
                                .foregroundStyle(Color.white)
                                .font(.system(size: 12, weight: .light))
                        }
                        .padding(.horizontal, 10)
                        HStack (alignment: .top, spacing: 10) {
                            ZStack {
                                Rectangle()
                                    .fill(Color.blue)
                                    .frame( height: 30)
                                    .cornerRadius(5)
                                    .opacity(0.05)
                                Text("Edit Profile")
                                    .foregroundStyle(Color.black)
                                    .font(.system(size: 12, weight: .bold))
                            }
                            ZStack {
                                Rectangle()
                                    .fill(Color.blue)
                                    .frame( height: 30)
                                    .cornerRadius(5)
                                    .opacity(0.05)
                                Text("Share Profile")
                                    .foregroundStyle(Color.black)
                                    .font(.system(size: 12, weight: .bold))
                            }
                            
                        }
                        .padding(.horizontal, 10)
                        HStack{
                                Circle()
                                    .frame(height: 50)
                                    .overlay(Circle().stroke(.red, lineWidth: 4))
                                    .padding(EdgeInsets(top: 0, leading: 30, bottom: 0, trailing: 0))
                                Spacer()
                         }
                        VStack{
                            HStack{
                                Spacer()
                                Image(systemName: "square.grid.3x3")
                                    .frame(height: 50,)
                                    .frame(width: 50)
                                Spacer()
                                Image(systemName: "play.rectangle")
                                    .frame(height: 20)
                                    .frame(width: 40)
                                Spacer()
                                Image(systemName: "repeat")
                                    .frame(height: 20)
                                    .frame(width: 40)
                                Spacer()
                                Image(systemName: "person.crop.square")
                                    .frame(height: 20)
                                    .frame(width: 40)
                                Spacer()
                            }
                        }
                        VStack{
                        ScrollView(.vertical, showsIndicators: false){
                            LazyVGrid(columns: column1,alignment: .leading, spacing: 1){
                                ForEach(POSTS,id: \.self){item in
                                    Image("\(item)")
                                        .resizable()
                                        .clipped()
//                                        .scaledToFit()
                                        .frame(minHeight:100)
                                        .frame(maxHeight: .infinity)
                                        .aspectRatio(1/1.5, contentMode: .fill)
                                        
                                }
                              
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
    ContentView5()
}
