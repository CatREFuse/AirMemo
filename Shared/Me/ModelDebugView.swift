//
//  ModelDebugView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//

import SwiftUI

struct ModelDebugView: View {
    var body: some View {
      VStack {
        SoundClassfierPlaygroundView()
        MicView()
      }
    }
}

struct ModelDebugView_Previews: PreviewProvider {
    static var previews: some View {
        ModelDebugView()
    }
}
