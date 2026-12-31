import SwiftUI

struct ContentView: View {
    @FormState private var name = ""
    @FormState private var place = ""
    @FormState private var category = "昆蟲"
    @FormState private var count = 1
    @FormState private var wild = true
    @FormState private var color = Color.orange
    @FormState private var confidence = 80.0
    @FormState private var date = Date()
    @FormState private var visits: Set<DateComponents> = []
    @FormState private var notes = ""
    @FormState private var showingSummary = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("野外手帳").font(.largeTitle.bold())
                PhotoCard()
                species
                observation
                NoteCard(title: "回訪規劃") {
                    MultiDatePicker("回訪日期", selection: $visits,
                                    in: Calendar.current.startOfDay(for: Date())...)
                }
                Button("預覽手帳摘要") { showingSummary = true }
                    .frame(maxWidth: .infinity)
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color(.systemGroupedBackground))
        .foregroundStyle(ink)
        .tint(ink)
        .alert(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "請先填寫物種名稱" : "觀察摘要",
               isPresented: $showingSummary) {
            Button("好") {}
        } message: {
            if !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Text(summary)
            }
        }
    }

    var species: some View {
        NoteCard(title: "物種") {
            TextField("物種名稱", text: $name).textFieldStyle(.roundedBorder)
            Picker("生物分類", selection: $category) {
                ForEach(["昆蟲", "鳥類", "植物", "哺乳類", "其他"], id: \.self) { Text($0) }
            }.pickerStyle(.segmented)
            ColorPicker("主要體色", selection: $color, supportsOpacity: false)
            Divider()
            Stepper("個體數量　\(count)", value: $count, in: 1...999)
            Toggle("野生個體", isOn: $wild)
            HStack {
                Text("辨識信心")
                Spacer()
                Text("\(Int(confidence))%").bold().foregroundStyle(rust)
            }
            Slider(value: $confidence, in: 0...100, step: 5).tint(rust)
        }
    }

    var observation: some View {
        NoteCard(title: "現場紀錄") {
            TextField("觀察地點", text: $place).textFieldStyle(.roundedBorder)
            Text("觀察時間").font(.subheadline.bold())
            DatePicker("觀察時間", selection: $date, in: ...Date())
                .labelsHidden().datePickerStyle(.compact)
            Text("行為與環境").font(.subheadline.bold())
            TextEditor(text: $notes)
                .scrollContentBackground(.hidden)
                .padding(6).frame(height: 115)
                .background(ink.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
        }
    }

    // 摘要預覽
    var summary: String {
        """
        \(name)（\(category)）× \(count)
        \(wild ? "野生" : "非野生")・辨識信心 \(Int(confidence))%
        \(place.isEmpty ? "未填地點" : place)
        \(date.formatted(.dateTime.year().month().day().hour().minute().locale(Locale(identifier: "zh_TW"))))
        預計回訪 \(visits.count) 天
        \(notes)
        """
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View { ContentView() }
}
