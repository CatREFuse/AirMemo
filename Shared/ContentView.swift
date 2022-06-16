//
//  ContentView.swift
//  Shared
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
      TabView {
        HomeView()
          .tabItem{
            Image(systemName: "house")
            Text("主页")}
        Text("社区")
          .tabItem{
            Image(systemName: "command")
            Text("社区")
          }
        Text("我的")
          .tabItem {
            Image(systemName: "person")
            Text("我的")
          }
        
      }
      .preferredColorScheme(.light)
      
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
