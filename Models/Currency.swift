import Foundation

enum AppCurrency: String, CaseIterable, Identifiable, Codable {
    case rub = "RUB"
    case usd = "USD"
    case eur = "EUR"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .rub: return "₽"
        case .usd: return "$"
        case .eur: return "€"
        }
    }

    var nameRu: String {
        switch self {
        case .rub: return "Рубли"
        case .usd: return "Доллары"
        case .eur: return "Евро"
        }
    }
}
