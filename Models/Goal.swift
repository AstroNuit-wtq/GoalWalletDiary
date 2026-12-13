import Foundation

enum GoalCategory: String, CaseIterable, Codable {
    case health, finance, career, education, relationships, personal, fitness, creativity, travel, spirituality
}

struct Goal: Identifiable, Codable {
    let id: UUID
    var title: String
    var description: String
    var category: GoalCategory
    var isGlobal: Bool
    var progress: Double // 0...1
    var currentStreak: Int
    var bestStreak: Int
    var targetDate: Date?
    var isActive: Bool
    var createdAt: Date

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        category: GoalCategory,
        isGlobal: Bool = false,
        progress: Double = 0,
        currentStreak: Int = 0,
        bestStreak: Int = 0,
        targetDate: Date? = nil,
        isActive: Bool = false,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.isGlobal = isGlobal
        self.progress = progress
        self.currentStreak = currentStreak
        self.bestStreak = bestStreak
        self.targetDate = targetDate
        self.isActive = isActive
        self.createdAt = createdAt
    }
}
