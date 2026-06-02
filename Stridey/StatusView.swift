import SwiftUI

struct StatusView: View {
    @State private var navigateToMain = false
    @State private var navigateToNext = false
    let steps = 4235
    let distance = 520
    let time = "00:20:53"

    @State private var selectedMood: String?
    let moods = ["cry", "sad", "meh", "smiley", "happy"]

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                VStack(spacing: 0) {
                    ZStack(alignment: .top) {
                        VStack(spacing: 20) {
                            Image("yaybunny")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 420, height: 250)
                                .padding(.top, 55)

                            VStack(spacing: 20) {
                                Text("You did it!")
                                    .font(.system(size: 36, weight: .black))
                                    .foregroundColor(.strideyDeepGreen)
                                    .multilineTextAlignment(.center)

                                VStack(alignment: .leading, spacing: 15) {
                                    Text("Walk Summary:")
                                        .font(.system(size: 24, weight: .bold))
                                        .foregroundColor(.strideyDeepGreen)

                                    HStack {
                                        Image(systemName: "pawprint.fill")
                                        Text("Steps taken: \(steps)")
                                        Spacer()
                                    }

                                    HStack {
                                        Image(systemName: "ruler.fill")
                                        Text("Distance: \(distance) m")
                                        Spacer()
                                    }

                                    HStack {
                                        Image(systemName: "timer")
                                        Text("Time: \(time)")
                                        Spacer()
                                    }
                                }
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.strideyDeepGreen)
                                .padding(.horizontal, 30)
                                .padding(.bottom, 40)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .background(
                            Image("cloud")
                                .resizable()
                                .frame(width: 700, height: 910)
                                .padding(.top, -100)
                        )
                    }
                    Spacer()

                    VStack(spacing: 20) {
                        Text("Mood Check!")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.strideyDeepGreen)

                        HStack(spacing: 20) {
                            ForEach(moods, id: \.self) { mood in
                                Button {
                                    selectedMood = mood
                                } label: {
                                    Image(mood)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 50, height: 50)
                                        .padding(2)
                                        .background(
                                            Circle()
                                                .fill(selectedMood == mood ? Color.strideyOlive.opacity(0.3) : Color.clear)
                                        )
                                        .scaleEffect(selectedMood == mood ? 1.1 : 1.0)
                                        .animation(.easeInOut(duration: 0.2), value: selectedMood)
                                }
                            }
                        }
                    }
                    .padding(.bottom, 60)
                    .padding(.top, 10)
                    .background(Color.strideyBlue)

//                    NavigationLink(destination: MainView(), isActive: $navigateToMain) {
//                        EmptyView()
//                    }
                    NavigationLink(destination:
                        RootTabView(selectedTab: 0)
                            .navigationBarBackButtonHidden(true),
                        isActive: $navigateToNext
                    ) {
                        EmptyView()
                    }

                    Button("Back to Home") {
                        navigateToNext = true  // ✅ This triggers the NavigationLink
                    }
                    .font(.headline)
                    .foregroundColor(.strideyDeepGreen)
                    .padding()
                    .frame(width: 200)
                    .background(Color.strideyCream)
                    .cornerRadius(12)
                    .offset(y: -30)

                }
                .edgesIgnoringSafeArea(.top)
                .background(Color.strideyBlue)
            }
        }
    }
}




// MARK: - Color Extension
extension Color {
    static let strideyBlue = Color(hex: "#9DC4B5")
    static let strideyOlive = Color(hex: "#A6A26A")
    static let strideyBeige = Color(hex: "#C2A68C")
    static let strideyCream = Color(hex: "#EFE5D8")
    static let strideyDeepGreen = Color(hex: "#0E2725")
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .whitespacesAndNewlines)
                     .replacingOccurrences(of: "#", with: "")
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        (r, g, b) = ((int >> 16) & 0xff, (int >> 8) & 0xff, int & 0xff)
        self.init(.sRGB,
                  red: Double(r) / 255,
                  green: Double(g) / 255,
                  blue: Double(b) / 255)
    }
}

#Preview {
    StatusView()
}

