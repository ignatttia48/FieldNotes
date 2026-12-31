import SwiftUI
import PhotosUI

struct PhotoCard: View {
    @FormState private var item: PhotosPickerItem?
    @FormState private var photo: UIImage?
    @FormState private var picking = false
    @FormState private var failed = false

    var body: some View {
        Button { picking = true } label: {
            ZStack {
                Color(red: 0.89, green: 0.91, blue: 0.96)
                if let photo {
                    GeometryReader { size in
                        Image(uiImage: photo).resizable().scaledToFill()
                            .frame(width: size.size.width, height: size.size.height)
                            .clipped()
                    }
                } else {
                    VStack(spacing: 8) {
                        Image(systemName: "camera.fill").font(.title)
                        Text("加入觀察照片").font(.headline)
                    }
                }
            }
            .frame(height: 174)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .contextMenu {
            Button("選取照片", systemImage: "photo") { picking = true }
            if photo != nil {
                Button("移除照片", systemImage: "trash", role: .destructive) {
                    item = nil
                    photo = nil
                }
            }
        }
        .photosPicker(isPresented: $picking, selection: $item, matching: .images)
        // 更換照片時自動取消上一次讀取
        .task(id: item) {
            guard let item else { return }
            let data = try? await item.loadTransferable(type: Data.self)
            guard !Task.isCancelled else { return }
            if let data, let image = UIImage(data: data) {
                photo = image
            } else {
                failed = true
                self.item = nil
            }
        }
        .alert("照片無法讀取，請重新選取", isPresented: $failed) {
            Button("好") {}
        }
    }
}
