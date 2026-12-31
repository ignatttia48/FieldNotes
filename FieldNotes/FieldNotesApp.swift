import SwiftUI

@main
struct FieldNotesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.locale, Locale(identifier: "zh_TW"))
                .preferredColorScheme(.light)
        }
    }
}

let ink = Color(red: 0.15, green: 0.21, blue: 0.36)
let rust = Color(red: 0.72, green: 0.29, blue: 0.15)

struct NoteCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title).font(.headline).foregroundStyle(rust)
            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
    }
}

// 使用State屬性保存表單內容
typealias FormState<Value> = SwiftUI.State<Value>
