//
//  SplashScreenView.swift
//  splashScreen
//
//  Created by Getepay 2022 on 16/02/25.
//

import SwiftUI

// self code .//

//struct SplashScreenView: View {
//    
//    @State var isActive : Bool = false
//    @State private var size = 0.7
//    @State private var opacity = 0.4
//    
//    
//    
//    var body: some View {
//        if isActive {
//            ContentView()
//        } else {
//            VStack {
//                Image("welcome_teacher_portal")
//                Text("LearnCodeOnline").font(.system(size: 40)).foregroundColor(.black).opacity(0.7)
//            }.scaleEffect(size).opacity(opacity).onAppear {
//                withAnimation(.easeIn(duration: 1.0)) {
//                    self.size = 1.1
//                    self.opacity = 1.0
//            }
//        }.onAppear{
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
//                withAnimation{
//                    self.isActive = true
//                }
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    SplashScreenView()
//}


// chat gpt code

import SwiftUI

struct SplashScreenView: View {
    
    @State private var isActive: Bool = false
    @State private var size = 0.7
    @State private var opacity = 0.4
    
    var body: some View {
        NavigationStack {
            VStack {
                if isActive {
                    SignupScreenView() // Navigate to Signup screen
                } else {
                    VStack {
                        Image("welcome_teacher_portal")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                        Text("LearnCodeOnline")
                            .font(.system(size: 40))
                            .foregroundColor(.black)
                            .opacity(0.7)
                    }
                    .scaleEffect(size)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.0)) {
                            self.size = 1.1
                            self.opacity = 1.0
                        }
                    }
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

// MARK: - Signup Screen
struct SignupScreenView: View {
    var body: some View {
        VStack {
            Text("Welcome to the Signup Screen")
                .font(.title)
                .bold()
                .padding()
            
            NavigationLink(destination: ContentView()) {
                Text("Go to Home")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    SplashScreenView()
}

