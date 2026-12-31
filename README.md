# Field Notes｜野外手帳

練習把不同的輸入元件放進同一張表單，最後用 Alert 顯示觀察摘要。

用 Xcode 開啟 `FieldNotes.xcodeproj`，選 iOS 17 以上的 iPhone 模擬器，按 ⌘R。

## 示範一筆觀察

1. 先不填物種名稱，按底部的「預覽手帳摘要」，確認出現必填提示。
2. 輸入「白頭翁」，選「鳥類」，將數量調到 2，辨識信心調到 85%。
3. 填寫地點、觀察時間及筆記，在回訪月曆點兩個日期。
4. 再次預覽，確認摘要有白頭翁、2 隻、85% 和回訪 2 天。關閉提示後可以繼續編輯。

## 元件對照

| 元件 | 用途 |
| --- | --- |
| TextField、TextEditor | 單行的名稱與地點、多行的行為筆記 |
| Picker、ColorPicker | 選擇分類及主要體色 |
| Stepper、Toggle、Slider | 改變數量、野生狀態與辨識信心 |
| DatePicker、MultiDatePicker | 設定觀察時間及多個回訪日 |
| PhotosPicker、contextMenu | 從相簿選圖，長按照片可換圖或移除 |
| alert | 顯示必填提示或文字摘要 |

## 程式運作

- `FieldNotes/ContentView.swift` 管理表單。程式中的 `@FormState` 是 `SwiftUI.State` 的別名。讀取 `count` 能取得數量，傳入 `$count` 則讓 Stepper 修改它。
- `FieldNotes/FieldNotesApp.swift` 定義共用的 `NoteCard`，三個區塊使用同一種標題和間距。
- `FieldNotes/PhotoCard.swift` 在選到照片後讀取圖片，再顯示預覽。
