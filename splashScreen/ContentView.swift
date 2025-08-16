//
//  ContentView.swift
//  splashScreen
//
//  Created by Getepay 2022 on 16/02/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            Color.black.ignoresSafeArea()
            Text("Home Screen of LCO app").foregroundColor(.white).font(.system(size: 30)).bold().padding()
        }
    }
}

#Preview {
    ContentView()
}
