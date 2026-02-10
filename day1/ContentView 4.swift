//
//  ContentView.swift
//  day1
//
//  Created by applelab02 on 1/27/26.
//

import SwiftUI
var POSTS = ["1", "2", "3", "4", "M4"]
struct ContentView4: View {
    @State var isliked:Bool = false
    @State var likecount: Int = Int.random(in: 0...1000)
    var body: some View{
        TabView{
          VStack(spacing: 0){
                Rectangle()
                    .fill(Color.white)
                    .frame(height: 60)
                
                ScrollView(.vertical,showsIndicators: false){
                    HStack{
                       Image(systemName: "plus")
                        Spacer()
                        Text("instagram")
                            .font(.system(size: 24, weight: .bold, design: .serif))
                        Spacer()
                        Image(systemName: "heart")
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                   feedView(isliked: $isliked, likecount: $likecount)
                }
            }.ignoresSafeArea()
                .tabItem{
                    Image(systemName: "house")
                    
                }
            VStack{
               ContentView7()
            }.tabItem{
                Image(systemName: "play.square")
            }
            
            VStack{
                ContentView6()
            }.tabItem{
                Image(systemName: "paperplane")
            }
            
            VStack{
                
            }.tabItem{
                Image(systemName: "magnifyingglass")
            }
            
            VStack{
                ContentView5()
            }.tabItem{
                Image(systemName: "person")
            }
        }
        }
}
struct feedView: View {
    @Binding var isliked: Bool
    @Binding var likecount: Int
    var body: some View {
        VStack(spacing: 20){
            ScrollView(.vertical,showsIndicators: false){
                VStack(spacing: 0){
                }
                //    story saction
                ScrollView(.horizontal){
                    HStack(alignment: .top, spacing: 8) {
                        ForEach(POSTS,id: \.self){index in
                            VStack(alignment: .leading){
                                Image("\(index)")
                                    .resizable()
                                    .cornerRadius(70)
                                    .frame(width: 80, height: 80)
                                    .scaledToFit()
                                    .overlay(RoundedRectangle(cornerRadius: 50)
                                        .inset(by: -2)
                                        .stroke(.red, lineWidth: 3))
                            }
                            .frame(height: 100)
                            .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 0))
                        }
                    }
                }
              
            }
            VStack(alignment: .leading){
                ForEach(POSTS, id: \.self) { img in
                    HStack(alignment: .top){
                        Image("tuffy")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .cornerRadius(20)
//                            .clipShape(Circle())
                            .overlay(RoundedRectangle(cornerRadius: 20)
                                .inset(by: -2)
                                .stroke(.red, lineWidth: 2))
                        VStack(alignment: .leading){
                            Text("@dogesh_gang")
                                .font(.system(size: 15))
                                .bold()
                            Text("\(Image(systemName: "music.note")) Wavy")
                                .font(.system(size: 10))
                       }
                        Spacer()
                    Image(systemName: "ellipsis")
                            .padding(5)
                        
                    }
                    .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
                Image("\(img)")
                        .resizable()
                        .scaledToFill()
                        .frame(height: 300)
                        .clipped()
                    HStack{
                            Button {
                                isliked.toggle()
                                likecount += isliked ? 1 : -1
                            } label : {
                                Image(systemName: isliked ? "heart.fill" : "heart")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                    .foregroundStyle(isliked ? .red: .black)
                                Text("\(likecount)")
                                    .foregroundColor(.black)
                            }

                        HStack {
                            Image(systemName: "bubble.right")
                            Text("\(Int.random(in: 0...1000))")
                        }
                        HStack {
                            Image(systemName: "paperplane")
                            Text("\(Int.random(in: 0...1000))")
                        }
                        Spacer()
                        Image(systemName: "bookmark")
                  }
                    .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
                    
                }
                .padding(EdgeInsets(top: 0, leading: 0, bottom: 10, trailing: 0))
            }
        }
    }
    }
#Preview {
    ContentView4()
}
