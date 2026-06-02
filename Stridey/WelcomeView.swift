//
//  ContentView.swift
//  Final
//

import SwiftUI

struct WelcomeView: View {
    //    @Binding var navigateToNext: Bool
    @State private var logoScale: CGFloat = 0.7
    @State private var logoOpacity: Double = 0.0
    @State private var taglineOpacity: Double = 0.0
        @State private var navigateToNext = false
    @GestureState private var dragOffset = CGSize.zero
    
    var body: some View {
        NavigationStack {
            ZStack {
                // background gradient color
//                LinearGradient(
//                    gradient: Gradient(colors: [
//                        Color(hex: "#9DC4B5"),
//                        Color(hex: "#C2DED1")
//                    ]),
//                    startPoint: .topLeading,
//                    endPoint: .bottomTrailing
//                )
//                .ignoresSafeArea()
                
                // Falling Flowers
                LeafBackground()
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    // Logo in rounded rectangle
                    VStack {
                        Image("logo1")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 250, height: 250)
                            .scaleEffect(logoScale)
                            .opacity(logoOpacity)
                            .shadow(radius: 10)
                            .onAppear {
                                withAnimation(.easeOut(duration: 1.2)) {
                                    logoScale = 1.0
                                    logoOpacity = 1.0
                                }
                            }
                    }
                    .padding()
                    .background(.ultraThinMaterial.opacity(0.6))
                    .cornerRadius(30)
                    .shadow(radius: 15)
                    .padding()
                    
                    // Tagline below stridey logo
                    Text("Where each step tells a story")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.strideyDeepGreen)
                        .italic()
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .opacity(taglineOpacity)
                        .onAppear {
                            withAnimation(.easeIn.delay(1.0)) {
                                taglineOpacity = 1.0
                            }
                        }
                    
                    Spacer()
                    
                    // Get Started Button
                    Button(action: {
                        navigateToNext = true
                    }) {
                        Text("Get Started")
                            .font(.headline)
                            .foregroundColor(.strideyDeepGreen)
                            .padding()
                            .padding(.horizontal, 20)
                            .background(Color(hex: "#EFE5D8"))
                            .cornerRadius(15)
                            .shadow(radius: 5)
                    }
                }
                .padding(.bottom, 50)
            }
            .background(
                Image("mainscreenbg")
                    .resizable()
                    .frame(width: 700, height: 950)
                    .padding(.top, -100)
            )
            NavigationLink(destination:
                RootTabView(selectedTab: 0) // 👈 opens with Profile tab
                    .navigationBarBackButtonHidden(true),
                isActive: $navigateToNext
            ) {
                EmptyView()
            }
            
            
            .gesture(
                DragGesture(minimumDistance: 50, coordinateSpace: .local)
                    .updating($dragOffset) { value, state, _ in
                        state = value.translation
                    }
                    .onEnded { value in
                        if value.translation.height < -50 {
                            navigateToNext = true
                        }
                    }
            )
        }
    }
}


// Falling Animation

struct LeafView: View {
    @State private var position = CGPoint(x: .random(in: 0...UIScreen.main.bounds.width), y: -100)
    @State private var rotation = Angle(degrees: 0)

    var body: some View {
        Text("🌱")
            .font(.title)
            .rotationEffect(rotation)
            .position(position)
            .opacity(0.6)
            .onAppear {
                withAnimation(.linear(duration: Double.random(in: 8...14)).repeatForever(autoreverses: false)) {
                    position = CGPoint(x: position.x + CGFloat.random(in: -40...40), y: UIScreen.main.bounds.height + 50)
                }

                withAnimation(.linear(duration: Double.random(in: 4...8)).repeatForever(autoreverses: true)) {
                    rotation = Angle(degrees: Double.random(in: -45...45))
                }
            }
    }
}

struct LeafBackground: View {
    let leafCount = 40

    var body: some View {
        ZStack {
            ForEach(0..<leafCount, id: \.self) { _ in
                LeafView()
            }
        }
    }
}

#Preview {
    WelcomeView()
}
