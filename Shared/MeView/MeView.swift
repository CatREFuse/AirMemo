//
//  MeView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/28.
//

import SwiftUI
import NetworkImage

struct MeView: View {
  
  @StateObject var userModel = UserModel()
  var user: User {
    get {
      userModel.user
    }
  }
  
  var body: some View {
    
    NavigationView {
      ScrollView {
        
        VStack(spacing: 54) {
          // 大标题
          HStack {
            Text(user.nickName)
              .font(.custom("Montserrat-Bold", size: 28))
            Spacer()
            NetworkImage(url: URL(string: user.avatarUrl)) { image in
              image.resizable().scaledToFill()
                .frame(width: 32, height: 32, alignment: .center)
                .cornerRadius(32)
            }
              
          }
          
          VStack(spacing: 36) {
            
            TableItemView(title: "积分管理", budget: {CreditView(price: user.credit)})
            
            TableItemView(title: "偏好设置")
          }
          
          VStack(spacing: 36) {
          
            NavigationLink(destination: ModelDebugView(), label: {
             TableItemView(title: "呼吸监测校准")
            }
          )
          
            TableItemView(title: "卡组导入工具")
            
            TableItemView(title: "帮助与关于")
            
          }
          
          VStack {
            NavigationLink(destination: { UIDebugView() }) {
              TableItemView(title: "UI 调试工具") {
                Icon("terminal-fill", size: .regular)
                  .foregroundColor(Color("TextTertiary"))
              }
            }
          }
          
          VStack(spacing: 36) {
            TableItemView(title: "退出登录", iconName: "logout-circle-r-line")
          }
   
          
          
        }
        .padding(.horizontal, 24)
        .offset(y: -72)
        
      }
      .background(Color("BgBase"))
      .navigationBarTitle("我的")
    }
    .navigationViewStyle(StackNavigationViewStyle())
  }
  
}

struct MeView_Previews: PreviewProvider {
  static var previews: some View {
    MeView()
    ContentView()
  }
}
