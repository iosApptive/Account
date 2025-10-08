//
//  SonsAccountView.swift
//  UserProfile
//
//  Created by Guyvenson Cadet on 10/7/25.
//

import SwiftUI

struct AccountView: View {
    let account:Account
    var body: some View {
        ScrollView {
            Image(account.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 1400, height: 140)
                .clipShape(Circle())
                .padding()
        }
        .navigationTitle(account.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AccountView(account: Account.Accounts[0])
}
