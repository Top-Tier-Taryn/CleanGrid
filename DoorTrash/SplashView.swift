//
//  SplashView.swift
//  CleanGridPrototype
//
//  Created by admin on 8/3/26.
//
import SwiftUI
struct SplashView: View {
    @State private var isActive = true
    @State private var isSplashActive = false
    
    var body: some View {
        
        ZStack {
            if isActive {
                Image("CleanGrid Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200.0, height: 200.0)
                    .foregroundStyle(.tint)
                    .padding()
                    .scaleEffect(isSplashActive ? 1.05 : 1.0)
                    .opacity(isSplashActive ? 1 : 0.9)
                    .onAppear {
                        withAnimation(.easeInOut(duration: 0.5).repeatCount(3, autoreverses: true)) {
                            isSplashActive = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0)
                        {
                                withAnimation {
                                    isActive = false
                                }
                                
                            }
                        }
                        .transition(.opacity)
                    } else {
                        RootTabView()
                            .transition(.opacity)
                }
            }
        }
    }
#Preview {
    SplashView()
}
