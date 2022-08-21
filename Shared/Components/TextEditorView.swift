//
//  TextEditorView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/8/16.
//

import SwiftUI

struct TextEditorView: View {
  
  @Binding var text: String
  @State var placeholder = "placeholder"
  
    var body: some View {
      VStack {
        ZStack {
         
          if text.isEmpty {
            VStack {
              HStack {
                Text(placeholder)
                  .offset(x: 6, y: 8)
                  .textColor("TextDisable")
                Spacer()
              }
              Spacer()
            }
            .disabled(true)
          }
          
        
          TextEditor(text: $text)
            .onAppear {
              UITextView.appearance().backgroundColor = .clear
            }
          
          
        }
      }
    }
}

struct TextEditorView_Previews: PreviewProvider {
    static var previews: some View {
      TextEditorView(text: .constant(""), placeholder: "占位")
        .padding(48)
    }
}
