import SwiftUI

struct QuestSelectionView: View {
    var quests: [Quest] = questList
    @State private var selectedID: UUID?
    @State private var navigateToLocation = false

    private let cardWidth: CGFloat = 270
    private let cardHeight: CGFloat = 380

    var body: some View {
        ZStack {
            Image("questbg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack {
                Spacer()

                Text("Choose your\nQuest!")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                    .padding(.top, 30)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 24) {
                        ForEach(quests) { quest in
                            QuestCard(
                                quest: quest,
                                isSelected: selectedID == quest.id,
                                width: cardWidth,
                                height: cardHeight
                            )
                            .onTapGesture {
                                if quest.isUnlocked {
                                    selectedID = quest.id
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                }
                .frame(height: cardHeight + 10)

                Spacer()

                Button {
                    startSelectedQuest()
                } label: {
                    ZStack {
                        Image("leafbutton")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)

                        Text("Confirm")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                            .offset(x: -10, y: 10)
                    }
                    .scaleEffect(selectedID != nil ? 1.05 : 0.9)
                    .opacity(selectedID == nil ? 0.4 : 1)   // ✅ Move opacity here
                }
                .disabled(selectedID == nil)                 // ✅ Disable the button, not the link

                NavigationLink(destination: LocationSelectionView(), isActive: $navigateToLocation) {
                    EmptyView()
                }

                .disabled(selectedID == nil)
                .opacity(selectedID == nil ? 0.4 : 1)
                .padding(.bottom, 40)

                Spacer(minLength: 10)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func startSelectedQuest() {
        guard
            let id = selectedID,
            let quest = quests.first(where: { $0.id == id }),
            quest.isUnlocked
        else { return }

        navigateToLocation = true
    }

    private struct QuestCard: View {
        let quest: Quest
        let isSelected: Bool
        let width: CGFloat
        let height: CGFloat

        var body: some View {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(.ultraThinMaterial)
                    .frame(width: width, height: height)
                    .shadow(radius: isSelected ? 10 : 4)

                VStack(spacing: 14) {
                    Text(quest.emoji)
                        .font(.system(size: 100))
                        .frame(height: 100)
                        .padding(.top, 90)
                        .foregroundColor(quest.isUnlocked ? .green : .gray)

                    Text("Quest #\(quest.number)")
                        .font(.headline)
                        .padding(.top, 10)

                    Spacer()
                }
                .frame(width: width, height: height)
                .padding()

                if !quest.isUnlocked {
                    Image("lockpolaroid")
                        .resizable()
                        .scaledToFit()
                        .frame(width: width + 220, height: height + 250)
                } else {
                    Image("polaroid")
                        .resizable()
                        .scaledToFit()
                        .frame(width: width + 230, height: height + 300)
                }

                Text(quest.title)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.primary)
                    .offset(y: 230)
            }
            .scaleEffect(isSelected ? 1.05 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.8), value: isSelected)
        }
    }
}

#Preview {
    NavigationStack {
        QuestSelectionView(quests: questList)
            .environmentObject(GardenViewModel.preview)
            .environmentObject(LocationManager.preview)
    }
}

