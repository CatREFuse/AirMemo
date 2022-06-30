//
//  PlayView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI

struct PlayView<Content: View>: View {
    
  var content: () -> Content
  
    var body: some View {
      VStack {
        Text("Content View")
        content()
      }
    }
}

struct PlayView_Previews: PreviewProvider {
    static var previews: some View {
      PlayView(content: {Text("content")})
    }
}
