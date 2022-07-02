//
//  TopSearchView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/30.
//

import SwiftUI

struct TopSearchView: View {
  
  @StateObject var topSearch = TopSearchModel()

  var body: some View {
      FlexView(data: $topSearch.topSearchItems, content: { item in
        TopSearchItem(title: item)
      })
    
  }
}

struct TopSearchView_Previews: PreviewProvider {
  static var previews: some View {
    TopSearchView()
    CommunityView()
  }
}

struct TopSearchItem: View {
  
  var title: String
  
  var body: some View {
    HStack(spacing: 2) {
      Image("bx-hash")
        .renderingMode(.template)
        .resizable()
        .frame(width: 16, height: 16, alignment: .center)
      Text(title)
    }
    .foregroundColor(Color("TextMain"))
    .padding(8)
    .background(Color("BgFilter"))
    .cornerRadius(2)
    .font(.system(size: 14, weight: .medium, design: .default))
  }
}
