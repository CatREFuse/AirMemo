//
//  MeView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI

struct MeView: View {
    var body: some View {
      ScrollView {
        NavigationLink(destination: SoundClassfierPlaygroundView(), label: {
          HStack {
            Text("Sound Classfier Playground")
            Spacer()
          }
        })
      }
      .padding(.horizontal, 24)
    }
}

struct MeView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
