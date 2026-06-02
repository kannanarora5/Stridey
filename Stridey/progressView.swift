//
//  progressView.swift
//  Final
//

import SwiftUI

struct progressView: View {
    struct WalkDay: Identifiable, Equatable {
        let id = UUID()
        let dayLabel: String
        let imageName: String
        let date: String
        let steps: Int
        let distance: Double
        let duration: String
        let questCompleted: String
    }

    let walkDays: [WalkDay] = [
        WalkDay(dayLabel: "Day 1", imageName: "polaroid1", date: "July 14", steps: 5234, distance: 3.2, duration: "28 min", questCompleted: "Capture something red"),
        WalkDay(dayLabel: "Day 2", imageName: "polaroid2", date: "July 15", steps: 6011, distance: 3.7, duration: "32 min", questCompleted: "Find a flower"),
        WalkDay(dayLabel: "Day 3", imageName: "polaroid3", date: "July 16", steps: 4740, distance: 2.8, duration: "26 min", questCompleted: "Snap a heart shape"),
        WalkDay(dayLabel: "Day 4", imageName: "polaroid4", date: "July 17", steps: 6890, distance: 4.2, duration: "39 min", questCompleted: "Find something yellow"),
        WalkDay(dayLabel: "Day 5", imageName: "polaroid5", date: "July 17", steps: 6890, distance: 4.2, duration: "39 min", questCompleted: "Find something yellow"),
        WalkDay(dayLabel: "Day 6", imageName: "polaroid5", date: "July 17", steps: 6890, distance: 4.2, duration: "39 min", questCompleted: "Find something yellow")
        
    ]

    @State private var selectedDay: WalkDay? = nil

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        ZStack {
            Color(hex: "#9DC4B5")
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Stride Progress")
                    .font(.largeTitle)
                    .bold()
                    .padding(.top, 100)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .foregroundColor((Color(hex: "0E2725")))

                LazyVGrid(columns: columns, spacing: 0.1) {
                    ForEach(walkDays) { day in
                        ZStack {
                            Image(day.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 600, height: 230)

                            VStack {
                                Spacer()
                                Button(action: {
                                    selectedDay = day
                                }) {
                                    Text(day.dayLabel)
                                        .font(.custom("MarkerFelt-Wide", size: 16))
                                        .foregroundColor(.black)
                                        .padding(.vertical, 5)
                                        .frame(maxWidth: 100)
                                        .background(Color.white.opacity(0.85))
                                } . padding(.bottom, 30)
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .shadow(radius: 5)
                    }
                }
                .padding(.horizontal)
                Spacer()
            }

            // Pop-up Modal
            if let day = selectedDay {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        selectedDay = nil
                    }

                VStack(spacing: 16) {
                    Text("\(day.dayLabel) – \(day.date)")
                        .font(.headline)
                        .padding(.top)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Steps: \(day.steps)")
                        Text(String(format: "Distance: %.1f km", day.distance))
                        Text("Duration: \(day.duration)")
                        Text("Quest: \(day.questCompleted)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    Image(day.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 200)
                        .cornerRadius(12)
                        .padding(.horizontal)

                    Button("Close") {
                        selectedDay = nil
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 10)
                    .background(Color(hex: "#C2A68C"))
                    .foregroundColor(.white)
                    .cornerRadius(10)

                    Spacer()
                }
                .padding()
                .background(Color.white)
                .cornerRadius(24)
                .padding(.horizontal, 30)
                .shadow(radius: 30)
                .transition(.scale)
                .zIndex(1)
            }
        }
        .animation(.easeInOut, value: selectedDay)
    }
}

#Preview {
    progressView()
}

