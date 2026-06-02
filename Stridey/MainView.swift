//
//  ContentView.swift
//  Stridey
//

import SwiftUI

struct MainView: View {
    @State private var state: Double = 1.0
    var body: some View {
        NavigationStack {
            ZStack {
                    
                Image("history")
                    .resizable()
                    .frame(width: 400, height: 900)
                    .padding(.top, -30)
                
                Image("carrot")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .offset(x: 130, y: -350)
                
                Text("Steph")
                    .bold()
                    .foregroundStyle((Color(hex: "0E2725")))
                    .offset(x: 135, y: -320)
                
                
                if state == 1 {
                    NavigationLink {
                        QuestSelectionView(quests: questList)
                    } label: {
                        Image("bunny")
                            .resizable()
                            .frame(width: 130, height: 130)
                    }
                    .offset(x: 100, y: 135)
                    .rotationEffect(.degrees(-8))
                } else if state == 2 {
                    NavigationLink {
                        QuestSelectionView(quests: questList)
                    } label: {
                        Image("bunny")
                            .resizable()
                            .frame(width: 130, height: 130)
                    }
                    .offset(x: -130, y: 20)
                    
                } else if state == 3 {
                    NavigationLink {
                        QuestSelectionView(quests: questList)
                    } label: {
                        Image("bunny")
                            .resizable()
                            .frame(width: 130, height: 130)
                    }
                    .offset(x: 100, y: -230)
                    
                } else if state == 4 {
                    NavigationLink {
                        QuestSelectionView(quests: questList)
                            .onDisappear {
                                withAnimation {
                                    state += 1.0 // Bunny hops to next leaf
                                        }
                                    }
                    } label: {
                        Image("bunny")
                            .resizable()
                            .frame(width: 130, height: 130)
                    }
                    .offset(x: -20, y: -360)
                    .rotationEffect(.degrees(-10))

                } else {
                    EmptyView()
                }
                // LEAF TAPS
                    Button(action: {
                        withAnimation(.easeInOut) {
                            state = 1.0
                        }
                    }) {
                        Text("")
                            .frame(width: 60, height: 40)
                            .background(Color.black.opacity(0.01))
                    }
                    .offset(x: 120, y: 160)

                    Button(action: {
                        withAnimation(.easeInOut) {
                                state = 2.0
                            }
                    }) {
                        Text("")
                            .frame(width: 60, height: 40)
                            .background(Color.black.opacity(0.01))
                    }
                    .offset(x: -130, y: 65)
                
                Button(action: {
                    withAnimation(.easeInOut) {
                            state = 3.0
                        }
                }) {
                    Text("")
                        .frame(width: 60, height: 40)
                        .background(Color.black.opacity(0.01))
                }
                .offset(x: 100, y: -185)
                
                Button(action: {
                    withAnimation(.easeInOut) {
                            state = 4.0
                        }
                }) {
                    Text("")
                        .frame(width: 60, height: 40)
                        .background(Color.black.opacity(0.01))
                }
                .offset(x: -70, y: -310)
            }
        }
    }
}


    
func bottomIcon(systemName: String) -> some View {
    Button(action: {
    }) {
        Image(systemName: systemName)
            .font(.system(size: 24, weight: .medium))
            .foregroundColor(Color(hex: "0E2725"))
    }
}


#Preview {
    MainView()
}

