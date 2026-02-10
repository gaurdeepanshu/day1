//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI

struct ContentView7: View {
    var body: some View{
        List {
            ZStack(alignment: .topTrailing){
                VStack{
                    ForEach(POSTS, id: \.self){i in
                        ZStack{
                            Image("\(i)")
                                .resizable()
                                .scaledToFit()
                                .frame(minHeight: 870)
                                .frame(maxHeight: 900)
                                .cornerRadius(20)
                            VStack{
                                Spacer()
                                HStack(alignment: .top){
                                    Spacer()
                                    VStack(alignment: .leading, spacing: 20){
                                        Image(systemName: "heart")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 15)
                                            .foregroundStyle(Color.white)
                                            Text("like")
                                            .foregroundStyle(Color.white)
                                        Image(systemName: "message")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 15)
                                            .foregroundStyle(Color.white)
                                            Text("comment")
                                            .foregroundStyle(Color.white)
                                        Image(systemName: "paperplane")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 15)
                                            .foregroundStyle(Color.white)
                                            Text("share")
                                            .foregroundStyle(Color.white)
                                        Image(systemName: "repeat")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 15)
                                            .foregroundStyle(Color.white)
                                            Text("repost")
                                            .foregroundStyle(Color.white)
                                        Image(systemName: "bookmark")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 15)
                                            .foregroundStyle(Color.white)
                                            Text("save")
                                            .foregroundStyle(Color.white)
                                        Image(systemName: "ellipsis")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 5)
                                            .foregroundStyle(Color.white)
                                            Text("more")
                                            .foregroundStyle(Color.white)
                                    }.padding(1)
                                }
                                        HStack{
                                            Image("1")
                                                .resizable()
                                                .cornerRadius(100)
                                                .frame(width: 50, height: 50)
                                                .scaledToFit()
                                                .overlay(RoundedRectangle(cornerRadius: 40)
                                                    .inset(by: -4)
                                                    .stroke(.red, lineWidth: 3))
                                            Text("@dogesh_gang")
                                                .foregroundStyle(Color.white)
                                        HStack{
                                            ZStack{
                                                Rectangle()
                                                    .fill(Color.blue)
                                                    .frame(height: 25)
                                                    .frame(width: 60)
                                                    .cornerRadius(10)
                                                    .opacity(0.7)
                                                Text("follow")
                                                    .foregroundStyle(Color.white)
                                                    .font(.system(size: 12, weight: .light))
                                        }
                                    }
                                }
                                
                            }
                        }
                    }
                }
                HStack(spacing: 10){
                    Image(systemName: "plus")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 15)
                        .foregroundStyle(Color.white)
                    Spacer()
                    Text("Reels")
                        .font(Font.system(size: 14, weight: .bold))
                        .foregroundStyle(Color.white)
                    Image(systemName: "chevron.down")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 7)
                        .foregroundStyle(Color.white)
                    Text("Friends")
                        .font(Font.system(size: 14, weight: .bold))
                        .foregroundStyle(Color.white)
                    ZStack{
                        HStack(spacing: -5){
                            Image("4")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                                .cornerRadius(20)
                                .overlay(RoundedRectangle(cornerRadius: 100)
                                    .inset(by: -3)
                                    .stroke(Color.black, lineWidth: 2))
                            Image("2")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                                .cornerRadius(20)
                                .overlay(RoundedRectangle(cornerRadius: 100)
                                    .inset(by: -3)
                                    .stroke(Color.black, lineWidth: 2))
                            Image("3")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                                .cornerRadius(20)
                                .overlay(RoundedRectangle(cornerRadius: 100)
                                    .inset(by: -3)
                                    .stroke(Color.black, lineWidth: 2))
                        }.scaleEffect(x: -1, y: 1)
                    }
                    
                    Spacer()
                }.padding(EdgeInsets(.init(top: 50, leading: 20, bottom: 0, trailing: 20)))
            }
            .background(Color.black)
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets(.init(top: 0, leading: 0, bottom: 0, trailing: 0)))
           
            
        }
        .listStyle(.plain)
        .ignoresSafeArea()
        }
    }
#Preview {
    ContentView7()
    
}
