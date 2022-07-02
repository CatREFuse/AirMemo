//
//  User.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/1.
//

import Foundation

enum Gender: Int {
  case male = 0
  case female = 1
}

class User {
  let id = UUID()
  var nickName: String
  var gender: Gender
  var avatarUrl: String
  var credit: Price
  
  init(nickName: String, gender: Gender, avatarUrl: String, credit: Price) {
    self.nickName = nickName
    self.gender = gender
    self.avatarUrl = avatarUrl
    self.credit = credit
  }
}

class UserModel: ObservableObject {
  @Published var user: User

  init() {
    self.user = User(nickName: "猫拒绝了你", gender: .male, avatarUrl: "https://oss.catrefuse.com/img/gwueTz", credit: .credit(amount: 1390))
  }
}

