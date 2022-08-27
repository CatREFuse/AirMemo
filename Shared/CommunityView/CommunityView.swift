//
//  CommunityView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI
import AVFoundation

func sortArrayToSubgroup<T>(from origin: [T], size: Int = 3) -> [[T]] {
  var buffer: [[T]] = []
  
  for index in 0...(origin.count / size) {
    print(index * size, index * size + size - 1, origin.count - 1)
    if index * size >= origin.count {break}
    let subArray = origin[(index * size)...min((index * size + size - 1), origin.count - 1)]
    
    let array = [] + subArray
    buffer.append(array)
  }
  
  return buffer
}

struct CommunityView: View {
  
  @State var searchText: String = ""
  
  @StateObject var stacks = CommunityFlashCardStacksModel()
  
  let screen = UIScreen.main.bounds
  
  var suitableStacksSorted: [[FlashCardStack]] {
    get {
      sortArrayToSubgroup(from: stacks.suitableStacks)
    }
  }
  
  var latestStacksStoted: [[FlashCardStack]] {
    get {
      sortArrayToSubgroup(from: stacks.latestStacks)
    }
  }
  
  var body: some View {
    NavigationView {
      ScrollView {
        
        
        VStack {
          HStack {
            Text("卡组社区")
              .font(.custom("Montserrat-Bold", size: 28))
            Spacer()
            Image("Avatar")
              .resizable()
              .frame(width: 32, height: 32, alignment: .center)
          }
          
          VStack(spacing: 36) {
            
            // 搜索栏
            HStack {
              Image(systemName: "magnifyingglass")
                .foregroundColor(Color("TextTertiary"))
              TextField("请输入搜索内容" ,text: $searchText)
                .background(Color("BgInput"))
            }.padding()
              .background(
                Color("BgInput")
              )
              .cornerRadius(4)
            
            // 热门标签栏
            VStack {
              CommunityHeader(title: "热门标签", actionTitle: "查看全部")
              TopSearchView()
              
            }
            
            
            // 近期热门卡组
            VStack(spacing: 0) {
              CommunityHeader(title: "近期热门卡组", actionTitle: "查看全部")
              ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 28) {
                  ForEach(stacks.topSearchStacks, id: \.title) { stack in
                    StackItemLargeView(flashCardStack: stack)
                      .frame(width: 0.8 * screen.width)
                  }
                }
                .padding(24)
              }.padding(.horizontal, -24)
                .padding(.vertical, 0)
                .padding(.bottom, -16)
              
            }
            
            // 可能适合你的卡组
            VStack {
              CommunityHeader(title: "可能适合你的卡组", actionTitle: "查看全部")
              ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top,spacing: 28) {
                  ForEach(suitableStacksSorted, id: \.first?.title) { stacks in
                    VStack {
                      ForEach(stacks, id: \.title) { stack in
                        StackItemSmallView(stack: stack)
                          .frame(width: 0.8 * screen.width)
                      }
                      
                    }
                  }
                }
                .padding(24)
              }
              .padding(.horizontal, -24)
                .padding(.top, -12)
                .padding(.bottom, -16)
              
            }
            
            // 最新发布
            VStack {
              CommunityHeader(title: "最新发布", actionTitle: "查看全部")
              ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top,spacing: 28) {
                  ForEach(latestStacksStoted, id: \.first?.title) { stacks in
                    VStack {
                      ForEach(stacks, id: \.title) { stack in
                        StackItemSmallView(stack: stack)
                          .frame(width: 0.8 * screen.width)
                      }
                      
                    }
                  }
                }
                .padding(24)
              }
              .padding(.horizontal, -24)
                .padding(.top, -12)
                .padding(.bottom, -16)
            }
          }
          
          
        }.padding(.horizontal, 24)
          .offset(y: -72)
      }
      .navigationBarTitle("卡组社区")
      .background(Color("BgBase"))
    }
  }
}

struct CommunityView_Previews: PreviewProvider {
  static var previews: some View {
    CommunityView()
    
    
    ContentView()
  }
}

struct CommunityHeader: View {
  
  var title = "标题"
  var actionTitle: String?
  
  var body: some View {
    HStack {
      Text(title)
        .font(.system(size: 20, weight: .medium, design: .default))
      Spacer()
      if let actionTitle = actionTitle {
        Button(actionTitle, action: {})
          .foregroundColor(Color("Sky500"))
          .font(.system(size: 14, weight: .bold, design: .default))
      }
      
    }
  }
}
