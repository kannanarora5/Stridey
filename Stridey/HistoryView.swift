//
//  HistoryView.swift
//  Stridey

import SwiftUI

struct HistoryView: View {
    let day: Int

    var body: some View {
        ZStack {
            // Background image
            Image("historybg")
                .resizable()
                .frame(width: 400, height: 950)
                .padding(.top, -100)

            VStack(spacing: 0) {
                Text("DAY \(day)")
                    .font(.system(size: 42, weight: .heavy))
                    .padding(.top, 40)
                    .padding(.bottom, -20)

                ZStack {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(Color.white)
                        .opacity(0.6) // reduce opacity here
                        .shadow(radius: 10)
                        .padding(.horizontal, 20)
                        .frame(width: 400, height: 560)
                        .padding(.top, -100)

                    VStack(alignment: .leading, spacing: 20) {
                        // QUESTS
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Walk Summary:")
                                .font(.system(size: 34, weight: .medium))
                                .bold()

//                            ForEach(historyForDay(day), id: \.self) { quest in
//                                Text(quest)
//                                    .font(.system(size: 24))
//                                    .padding(.horizontal, -2)
//                                    .padding(.bottom, -4)
//                                    .padding(.top, 10)
//                            }
                        }


                        let stats = statsForDay(day)

                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "figure.walk")
                                Text("Steps: \(stats.steps)")
                            }
                            HStack {
                                Image(systemName: "ruler")
                                Text("Distance: \(stats.distance)")
                            }
                            HStack {
                                Image(systemName: "timer")
                                Text("Time: \(stats.time)")
                            }
                        } .font(.system(size: 24))


                        // MOOD
                        VStack(alignment: .center, spacing: 10) {
                            Text("Photograph a bee or an insect at work ")
//                                .font(.title2)
//                                .bold()
                                .font(.system(size: 24, weight: .medium))
                                .multilineTextAlignment(.center)

                            Image("bee")
                                .resizable()
                                .scaledToFit()
//                                .frame(width: 150, height: 150)
                                .padding(.top)
                                .shadow(radius: 10)
                                
                        }
                        .frame(maxWidth: .infinity) // make it fill horizontal space
                        .padding(.top, 40)

                        Spacer()

                        // SHARE ICON
                        HStack {
                            Spacer()
                            Button(action: {
                                // Add share action
                            }) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.title)
                                    .padding()
                            }
                        }
                    }
                    .foregroundColor(.black)
                    .padding(40)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 90) // adjust overlap
            }
        }
    }

    func historyForDay(_ day: Int) -> [String] {
        switch day {
        case 1:
            return ["1. Find a flower 🌸"]
        case 2:
            return ["1. Spot 3 trees 🌳"]
        case 3:
            return ["1. Spot a butterfly 🦋"]
        default:
            return ["No quest for this day."]
        }
    }

}
func moodImageName(for day: Int) -> String {
    switch day {
    case 1:
        return "happy"      // Your mood asset for Day 1
    case 2:
        return "meh"        // Your mood asset for Day 2
    case 3:
        return "sad"        // Your mood asset for Day 3
    default:
        return "sadbunny"    // Fallback image
    }
}
func statsForDay(_ day: Int) -> (steps: String, distance: String, time: String) {
    switch day {
    case 1:
        return ("10,000", "5 km", "30 min")
    case 2:
        return ("8,500", "4 km", "25 min")
    case 3:
        return ("12,000", "6 km", "40 min")
    default:
        return ("0", "0 km", "0 min")
    }
}



#Preview {
    HistoryView(day: 1)
}
