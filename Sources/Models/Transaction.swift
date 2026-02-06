import Foundation
import SwiftData

enum TransactionType: String, Codable, CaseIterable, Identifiable {
    case income = "收入"
    case expense = "支出"

    var id: String { rawValue }
}

@Model
final class Transaction {
    var title: String
    var amount: Double
    var date: Date
    var type: TransactionType

    init(title: String, amount: Double, date: Date = .now, type: TransactionType) {
        self.title = title
        self.amount = amount
        self.date = date
        self.type = type
    }
}
