import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \\Transaction.date, order: .reverse) private var transactions: [Transaction]

    @State private var selectedFilter: TransactionType?
    @State private var showingAddSheet = false

    private var filteredTransactions: [Transaction] {
        guard let selectedFilter else { return transactions }
        return transactions.filter { $0.type == selectedFilter }
    }

    private var totalAmount: Double {
        filteredTransactions.reduce(0) { partial, item in
            item.type == .income ? partial + item.amount : partial - item.amount
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("统计") {
                    Text("合计：\(totalAmount, format: .currency(code: \"CNY\"))")
                        .font(.headline)
                }

                Section("账单") {
                    if filteredTransactions.isEmpty {
                        ContentUnavailableView(
                            "暂无记录",
                            systemImage: "tray",
                            description: Text("点击右上角 + 添加第一笔账单")
                        )
                    } else {
                        ForEach(filteredTransactions) { item in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.title)
                                        .font(.body)
                                    Text(item.date, style: .date)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text(item.amount, format: .currency(code: "CNY"))
                                    .foregroundStyle(item.type == .income ? .green : .red)
                            }
                        }
                        .onDelete(perform: delete)
                    }
                }
            }
            .navigationTitle("我的记账")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Picker("筛选", selection: $selectedFilter) {
                        Text("全部").tag(TransactionType?.none)
                        ForEach(TransactionType.allCases) { type in
                            Text(type.rawValue).tag(TransactionType?.some(type))
                        }
                    }
                    .pickerStyle(.segmented)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTransactionView { transaction in
                    modelContext.insert(transaction)
                }
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(filteredTransactions[index])
        }
    }
}

private struct AddTransactionView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var type: TransactionType = .expense

    var onSave: (Transaction) -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField("标题（如：午餐）", text: $title)
                TextField("金额", text: $amount)
                    .keyboardType(.decimalPad)
                DatePicker("日期", selection: $date, displayedComponents: .date)
                Picker("类型", selection: $type) {
                    ForEach(TransactionType.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
                .pickerStyle(.segmented)
            }
            .navigationTitle("新增账单")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
                        guard let parsedAmount = Double(amount), !title.isEmpty else { return }
                        onSave(Transaction(title: title, amount: parsedAmount, date: date, type: type))
                        dismiss()
                    }
                }
            }
        }
    }
}
