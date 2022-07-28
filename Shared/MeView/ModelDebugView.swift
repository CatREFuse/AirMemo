//
//  ModelDebugView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/6.
//
//  💡本页面为呼吸状态识别的调试页面，目前集成了 Create ML 版本的 Model，容易受到环境影响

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
