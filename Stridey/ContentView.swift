import SwiftUI


struct Quest: Identifiable {
    let id = UUID()
    let number: Int
    let title: String
    let description: String
    let emoji: String
    let unlockRequirement: Int?

    var isUnlocked: Bool {
        guard let requirement = unlockRequirement else { return true }
        return QuestProgress.completedQuestNumbers.contains(requirement)
    }
}


struct QuestProgress {
    static var completedQuestNumbers: Set<Int> = [1]
}


let questList: [Quest] = [
    Quest(
        number: 1,
        title: "Photograph a bee or an insect at work!",
        description: "Tiny but mighty, insects like bees, beetles, and ants are essential to nature’s balance. Try to catch one in action—pollinating, crawling, or buzzing by.",
        emoji: "🐝",
        unlockRequirement: 1
    ),
    Quest(
        number: 2,
        title: "Take a photo of an unusual rock or natural formation!",
        description: "From mossy boulders to oddly shaped stones, the earth tells its story through geology. What natural wonder will you uncover?",
        emoji: "🪨",
        unlockRequirement: 2
    ),
    Quest(
        number: 3,
        title: "Photograph a bird in flight!",
        description: "Soaring high above the ground, birds are a source of inspiration and wonder. Take a photo of one in action—darting, gliding, or perched on a branch.",
        emoji: "🐥",
        unlockRequirement: 2
    )
]
