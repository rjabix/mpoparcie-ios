//
//  LoginView.swift
//  mpoparcie
//
//  Created by Vlad on 12/03/2026.
//

import SwiftUI

struct LoginView: View {

    @State private var loggedIn = false

    var body: some View {
        VStack {
            Label("mPoparcie", image: "emblem-71x71").font(Font.largeTitle).bold()

            Text("Podpisuj i przeglądaj petycje obywatelskie")
                .padding(EdgeInsets(top: 8, leading: 0, bottom: 32, trailing: 0))

            Button(action: {
                // TODO: Implement mObywatel login
            }) {
                Text("Login with mObywatel")
            }
            .buttonStyle(GlassProminentButtonStyle())
            .tint(Color.red)

            Text("Safe online login")
                .font(Font.caption)
                .foregroundColor(Color.gray)

            Divider()
                .padding()

            Text("or")
                .padding()

            Button(action: loginWithID) {
                Text("Login with with photo of your ID")
            }
            .tint(Color.red)
        }
        .padding()
        .fullScreenCover(isPresented: $loggedIn, content: {
            HomeListView()
        })
    }

    func loginWithID() {
        loggedIn = true
    }
}

#Preview {
    LoginView()
}
