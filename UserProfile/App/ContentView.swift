//
//  ContentView.swift
//  UserProfile
//
//  Created by Guyvenson Cadet on 10/6/25.
//

import SwiftUI

enum ActionSheet:Identifiable {
    case addAccount
    case settings
    
    var id:UUID {
        UUID()
    }
}


struct ContentView: View {
    @State private var actionSheet: ActionSheet? = nil
    @State private var isDarkMode: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.background.edgesIgnoringSafeArea(.all)
                VStack {
                    
                    List {
                       
                            ForEach(Account.Accounts) { item in
                                NavigationLink(value: item) {
                                    AccountRow(item: item)
                                }
                                
                            }
                            // outside of the for loop
                           addAccount()
                       
                    }
                }
                .foregroundStyle(.accountText)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Image(systemName: "chevron.left")
                            .font(.footnote)
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Image(systemName: "gearshape")
                            .font(.footnote)
                            .onTapGesture {
                                actionSheet = .settings
                            }
                    }
                }
            }
            .navigationTitle("Account")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $actionSheet) { sheet in
                switch sheet {
                    case .addAccount:
                    AddAccountView()
                case .settings:
                    SettingsView(isDarkMode: $isDarkMode)
                }
            }
            .navigationDestination(for: Account.self) { account in
                AccountView(account: account)
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
        
    }
    
    func addAccount() -> some View {
        Button {
            actionSheet = .addAccount
        } label: {
            HStack {
                Image(systemName: "dollarsign")
                    .foregroundStyle(.addAccINV)
                    .frame(width: 40, height: 40)
                    .background(.addAccNBG)
                    .clipShape(Circle())
                    .padding(.trailing)
                Text("Add New Account")
                    .frame(maxWidth: .infinity,alignment: .leading)
                Image(systemName: "plus")
            }
            .padding(.horizontal)
        }
    }
    
}

#Preview {
    ContentView()
}



extension View {
    func navItem() -> some View {
        self.frame(width: 55, height: 55)
        .background(.secondaryGray)
        .clipShape(Circle())
    }
}


struct AccountRow: View {
    let item:Account
    var body: some View {
        HStack {
            Image(item.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .padding(.trailing)
            Text(item.title)
        }
        .padding(.horizontal)
    }
}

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
