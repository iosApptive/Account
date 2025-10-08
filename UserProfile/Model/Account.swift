//
//  Account.swift
//  UserProfile
//
//  Created by Guyvenson Cadet on 10/8/25.
//



struct Account:Identifiable,Hashable {
    var id = UUID()
    var imageName:String
    var title:String
    
    static let Accounts: [Account] = [
        .init(imageName: "primary", title: "Primary account"),
        .init(imageName: "savings", title: "Savings account"),
        .init(imageName: "son", title: "Son's account"),
    ]
}
