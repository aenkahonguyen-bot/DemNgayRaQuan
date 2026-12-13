import SwiftUI
import PhotosUI
import UserNotifications


private enum BorderGuardLogo {
    static let image: UIImage? = {
        let base64 =
        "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"
        guard let data = Data(base64Encoded: base64) else { return nil }
        return UIImage(data: data)
    }()
}

struct ContentView: View {
    @AppStorage("profileName") private var profileName = "Nguyễn Hoàng Đa"
    @AppStorage("profileRank") private var profileRank = "Hạ sĩ"
    @AppStorage("profileUnit") private var profileUnit = "Bộ đội Biên phòng"
    @AppStorage("targetDateTimestamp") private var targetTimestamp: Double = 0
    @AppStorage("enlistDateTimestamp") private var enlistTimestamp: Double = 0
    @AppStorage("avatarData") private var avatarData = Data()
    @AppStorage("snowEnabled") private var snowEnabled = true
    @AppStorage("wishListText") private var wishListText = "Về thăm gia đình\nĂn một bữa cơm nhà thật ngon\nĐi chơi Giáng sinh cùng người thương"

    @State private var now = Date()
    @State private var selectedTab = 0
    @State private var editingField: EditField?
    @State private var showingProfileEditor = false
    @State private var photoItem: PhotosPickerItem?
    @State private var floating = false
    @State private var newWish = ""

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    enum EditField: String, Identifiable {
        case name, rank, unit, targetDate, enlistDate
        var id: String { rawValue }
        var title: String {
            switch self {
            case .name: return "Thay đổi tên"
            case .rank: return "Thay đổi cấp bậc"
            case .unit: return "Thay đổi đơn vị"
            case .targetDate: return "Thay đổi ngày ra quân"
            case .enlistDate: return "Thay đổi ngày nhập ngũ"
            }
        }
    }

    private var defaultTarget: Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Ho_Chi_Minh") ?? .current
        return calendar.date(from: DateComponents(year: 2027, month: 1, day: 19)) ?? Date()
    }

    private var target: Date {
        targetTimestamp > 0 ? Date(timeIntervalSince1970: targetTimestamp) : defaultTarget
    }

    private var enlistDate: Date? {
        enlistTimestamp > 0 ? Date(timeIntervalSince1970: enlistTimestamp) : nil
    }

    private var remaining: TimeInterval { max(0, target.timeIntervalSince(now)) }
    private var days: Int { Int(remaining) / 86400 }
    private var hours: Int { (Int(remaining) % 86400) / 3600 }
    private var minutes: Int { (Int(remaining) % 3600) / 60 }
    private var seconds: Int { Int(remaining) % 60 }

    private var progress: Double {
        guard let start = enlistDate, target > start else { return 0 }
        return min(1, max(0, now.timeIntervalSince(start) / target.timeIntervalSince(start)))
    }

    private var targetText: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "vi_VN")
        formatter.timeZone = TimeZone(identifier: "Asia/Ho_Chi_Minh")
        formatter.dateFormat = "EEEE, dd/MM/yyyy"
        return formatter.string(from: target).capitalized
    }

    private var dailyQuote: String {
        let quotes = [
            "Mỗi ngày trong quân ngũ là một ngày trưởng thành hơn.",
            "Kiên trì hôm nay, tự hào ngày ra quân.",
            "Đếm ngược không phải để chờ, mà để trân trọng từng ngày còn lại.",
            "Giáng sinh này cố gắng, Giáng sinh sau đoàn viên.",
            "Trung thành • Dũng cảm • Tận tụy",
            "Còn ít ngày thôi, giữ vững tinh thần đồng chí nhé!"
        ]
        let day = Calendar.current.ordinality(of: .day, in: .year, for: now) ?? 0
        return quotes[day % quotes.count]
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(red: 0.98, green: 0.98, blue: 0.99).ignoresSafeArea()

            Group {
                switch selectedTab {
                case 1: calendarView
                case 2: wishView
                case 3: profileView
                default: homeView
                }
            }
            .transition(.opacity.combined(with: .move(edge: .bottom)))
            .animation(.spring(response: 0.45, dampingFraction: 0.85), value: selectedTab)

            if snowEnabled {
                SnowView()
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }

            bottomBar
                .padding(.horizontal, 18)
                .padding(.bottom, 14)
        }
        .onReceive(timer) { now = $0 }
        .onAppear {
            withAnimation(.easeInOut(duration: 2.4).repeatForever(autoreverses: true)) {
                floating = true
            }
        }
        .onChange(of: photoItem) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    await MainActor.run {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            avatarData = data
                        }
                    }
                }
            }
        }
        .sheet(item: $editingField) { field in
            EditSheet(
                field: field,
                name: $profileName,
                rank: $profileRank,
                unit: $profileUnit,
                targetTimestamp: $targetTimestamp,
                enlistTimestamp: $enlistTimestamp,
                defaultTarget: defaultTarget
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showingProfileEditor) {
            ProfileEditor(
                name: $profileName,
                rank: $profileRank,
                unit: $profileUnit,
                targetTimestamp: $targetTimestamp,
                enlistTimestamp: $enlistTimestamp,
                defaultTarget: defaultTarget,
                snowEnabled: $snowEnabled
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
    }

    // MARK: - Home

    private var homeView: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                header
                VStack(spacing: 18) {
                    heroCard
                    tiles
                    quoteCard
                    milestoneCards
                    shareButton
                    Spacer(minLength: 92)
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
            }
        }
        .background(Color(red: 0.98, green: 0.98, blue: 0.99))
    }

    private var header: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [Color(red: 0.96, green: 0.05, blue: 0.10), Color(red: 0.78, green: 0.02, blue: 0.08)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Text("❄")
                .font(.system(size: 110))
                .foregroundStyle(.white.opacity(0.14))
                .rotationEffect(.degrees(floating ? 12 : -8))
                .offset(x: 250, y: -28)
                .animation(.easeInOut(duration: 3).repeatForever(autoreverses: true), value: floating)

            VStack(alignment: .leading, spacing: 14) {
                VStack(spacing: 8) {
                    if let logo = BorderGuardLogo.image {
                        Image(uiImage: logo)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 74)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.18), radius: 12, y: 6)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .stroke(Color(red: 0.98, green: 0.82, blue: 0.38), lineWidth: 1.5)
                            )
                    }

                    Text("BỘ TƯ LỆNH BỘ ĐỘI BIÊN PHÒNG VIỆT NAM")
                        .font(.system(size: 13, weight: .black, design: .rounded))
                        .tracking(0.6)
                        .foregroundStyle(Color(red: 1.0, green: 0.88, blue: 0.42))
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                        .minimumScaleFactor(0.78)
                        .shadow(color: .black.opacity(0.22), radius: 4, y: 2)
                }
                .frame(maxWidth: .infinity)
                .padding(.bottom, 2)

                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Merry Christmas,")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.92))

                        editableLine(value: profileName, field: .name, fontSize: 25, weight: .black, color: .white)

                        HStack(spacing: 6) {
                            editableLine(value: profileRank, field: .rank, fontSize: 15, weight: .bold, color: .white.opacity(0.95))
                            Text("•").foregroundStyle(.white.opacity(0.8))
                            editableLine(value: profileUnit, field: .unit, fontSize: 15, weight: .bold, color: .white.opacity(0.95))
                        }
                    }

                    Spacer()

                    avatarPicker(size: 58)
                }

                HStack(spacing: 8) {
                    Image(systemName: "calendar")
                    Text("Ra quân: \(targetText)")
                        .fontWeight(.bold)
                    editLink(.targetDate)
                    Spacer()
                }
                .font(.system(size: 14, design: .rounded))
                .foregroundStyle(.white)
            }
            .padding(.horizontal, 22)
            .padding(.top, 52)
            .padding(.bottom, 34)
        }
        .clipShape(RoundedRectangle(cornerRadius: 34, style: .continuous))
        .padding(.horizontal, 0)
        .ignoresSafeArea(edges: .top)
    }

    private var heroCard: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                Text("ĐẾM NGƯỢC")
                    .font(.system(size: 11, weight: .black, design: .rounded))
                    .tracking(2.4)
                    .foregroundStyle(.gray)

                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text("\(days)")
                        .font(.system(size: 58, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.92, green: 0.05, blue: 0.12))
                        .contentTransition(.numericText())
                        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: days)
                    Text("ngày")
                        .font(.system(size: 20, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.92, green: 0.05, blue: 0.12))
                }

                Text(String(format: "%02d giờ : %02d phút : %02d giây", hours, minutes, seconds))
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())

                Button {
                    editingField = .targetDate
                } label: {
                    Text("Đổi ngày")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 10)
                        .background(Capsule().fill(Color(red: 0.95, green: 0.05, blue: 0.12)))
                        .shadow(color: .red.opacity(0.35), radius: 10, y: 5)
                }
                .buttonStyle(.plain)
            }

            Spacer()

            VStack(spacing: 0) {
                Text("🎅")
                    .font(.system(size: 92))
                    .offset(y: floating ? -8 : 6)
                    .rotationEffect(.degrees(floating ? 3 : -3))
                Text("🎄 🎁")
                    .font(.system(size: 28))
                    .offset(y: floating ? -4 : 2)
            }
            .shadow(color: .red.opacity(0.25), radius: 16, y: 10)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.10), radius: 22, y: 12)
        )
        .offset(y: -6)
    }

    private var tiles: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
            Tile(title: "Còn lại", value: "\(days) ngày", icon: "🎁", action: { editingField = .targetDate })
            Tile(title: "Cấp bậc", value: profileRank, icon: "⭐️", action: { editingField = .rank })
            Tile(title: "Đơn vị", value: profileUnit, icon: "🎄", action: { editingField = .unit })
            Tile(title: "Ngày ra quân", value: shortDate(target), icon: "🍬", action: { editingField = .targetDate })
        }
    }

    private var quoteCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Lời nhắc hôm nay")
                    .font(.system(size: 19, weight: .black, design: .rounded))
                Spacer()
                Text("See All")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(Color(red: 0.92, green: 0.05, blue: 0.12))
            }

            HStack(spacing: 14) {
                Text("🔔")
                    .font(.system(size: 38))
                    .frame(width: 72, height: 72)
                    .background(RoundedRectangle(cornerRadius: 20).fill(Color(red: 0.93, green: 0.86, blue: 0.98)))

                VStack(alignment: .leading, spacing: 6) {
                    Text(dailyQuote)
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .fixedSize(horizontal: false, vertical: true)

                    if enlistDate != nil {
                        ProgressView(value: progress)
                            .tint(Color(red: 0.92, green: 0.05, blue: 0.12))
                        Text("Đã hoàn thành \(Int(progress * 100))% thời gian phục vụ")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                    } else {
                        HStack(spacing: 4) {
                            Text("Thêm ngày nhập ngũ để xem tiến độ")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            editLink(.enlistDate)
                        }
                    }
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color.white).shadow(color: .black.opacity(0.07), radius: 16, y: 8))
        }
    }

    private var milestoneCards: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mốc quan trọng")
                .font(.system(size: 19, weight: .black, design: .rounded))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach([30, 14, 7, 1, 0], id: \.self) { milestone in
                        VStack(alignment: .leading, spacing: 10) {
                            Text(milestone == 0 ? "🎉" : "🎄")
                                .font(.system(size: 40))
                            Text(milestone == 0 ? "Ngày ra quân" : "Còn \(milestone) ngày")
                                .font(.system(size: 16, weight: .black, design: .rounded))
                            Text(days <= milestone ? "Đã tới mốc này" : "Còn \(days - milestone) ngày nữa")
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)
                        }
                        .padding(16)
                        .frame(width: 148, height: 150, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .fill(milestoneColor(milestone))
                        )
                    }
                }
                .padding(.vertical, 4)
            }
        }
    }

    private var shareButton: some View {
        ShareLink(item: "🎄 \(profileRank) \(profileName) còn \(days) ngày nữa là ra quân (\(targetText))!") {
            Label("Chia sẻ đếm ngược", systemImage: "square.and.arrow.up")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    Capsule().fill(
                        LinearGradient(colors: [Color(red: 0.10, green: 0.62, blue: 0.34), Color(red: 0.04, green: 0.42, blue: 0.24)], startPoint: .leading, endPoint: .trailing)
                    )
                    .shadow(color: .green.opacity(0.35), radius: 14, y: 8)
                )
        }
    }

    // MARK: - Other tabs

    private var calendarView: some View {
        page(title: "Lịch ra quân", subtitle: targetText) {
            VStack(spacing: 14) {
                heroCard
                ForEach([30, 14, 7, 1, 0], id: \.self) { milestone in
                    HStack {
                        Text(milestone == 0 ? "🎉" : "🎁").font(.title)
                        VStack(alignment: .leading) {
                            Text(milestone == 0 ? "Ngày ra quân" : "Mốc còn \(milestone) ngày")
                                .font(.headline)
                            Text(shortDate(Calendar.current.date(byAdding: .day, value: -milestone, to: target) ?? target))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: days <= milestone ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(days <= milestone ? .green : .gray)
                            .font(.title2)
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 20).fill(Color.white).shadow(color: .black.opacity(0.06), radius: 12, y: 6))
                }
                Button("Bật nhắc mỗi sáng 7:00") { scheduleReminder() }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .background(Capsule().fill(Color(red: 0.92, green: 0.05, blue: 0.12)))
            }
        }
    }

    private var wishView: some View {
        page(title: "Điều muốn làm", subtitle: "Sau ngày ra quân") {
            VStack(spacing: 14) {
                ForEach(wishes, id: \.self) { wish in
                    HStack {
                        Text("❤️")
                        Text(wish).font(.system(size: 16, weight: .semibold, design: .rounded))
                        Spacer()
                        Button {
                            removeWish(wish)
                        } label: {
                            Image(systemName: "trash").foregroundStyle(.red)
                        }
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 20).fill(Color.white).shadow(color: .black.opacity(0.06), radius: 12, y: 6))
                }

                HStack {
                    TextField("Thêm điều muốn làm...", text: $newWish)
                        .textFieldStyle(.roundedBorder)
                    Button("Thêm") { addWish() }
                        .fontWeight(.bold)
                        .disabled(newWish.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    private var profileView: some View {
        page(title: "Hồ sơ", subtitle: "Chạm edit để thay đổi") {
            VStack(spacing: 18) {
                avatarPicker(size: 118)
                profileRow(label: "Tên", value: profileName, field: .name)
                profileRow(label: "Cấp bậc", value: profileRank, field: .rank)
                profileRow(label: "Đơn vị", value: profileUnit, field: .unit)
                profileRow(label: "Ngày ra quân", value: targetText, field: .targetDate)
                profileRow(label: "Ngày nhập ngũ", value: enlistDate.map(shortDate) ?? "Chưa thêm", field: .enlistDate)

                Toggle("Hiệu ứng tuyết rơi", isOn: $snowEnabled.animation(.spring()))
                    .font(.headline)
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 20).fill(Color.white))

                Button("Chỉnh sửa tất cả") { showingProfileEditor = true }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Capsule().fill(Color(red: 0.92, green: 0.05, blue: 0.12)))
            }
        }
    }

    private func page<Content: View>(title: String, subtitle: String, @ViewBuilder content: () -> Content) -> some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 34, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.78, green: 0.02, blue: 0.08))
                    Text(subtitle)
                        .foregroundStyle(.secondary)
                        .fontWeight(.semibold)
                }
                content()
                Spacer(minLength: 92)
            }
            .padding(.horizontal, 20)
            .padding(.top, 64)
        }
    }

    // MARK: - Components

    private var bottomBar: some View {
        HStack {
            tabButton(index: 0, icon: "house.fill", label: "Trang chủ")
            tabButton(index: 1, icon: "calendar", label: "Lịch")
            tabButton(index: 2, icon: "heart.fill", label: "Mong muốn")
            tabButton(index: 3, icon: "person.fill", label: "Hồ sơ")
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white.opacity(0.96))
                .shadow(color: .black.opacity(0.14), radius: 22, y: 10)
        )
    }

    private func tabButton(index: Int, icon: String, label: String) -> some View {
        Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.78)) {
                selectedTab = index
            }
        } label: {
            VStack(spacing: 3) {
                Image(systemName: icon)
                    .font(.system(size: 21, weight: .bold))
                    .scaleEffect(selectedTab == index ? 1.18 : 1)
                Text(label)
                    .font(.system(size: 10, weight: .bold, design: .rounded))
            }
            .foregroundStyle(selectedTab == index ? Color(red: 0.92, green: 0.05, blue: 0.12) : Color.gray.opacity(0.75))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 7)
            .background(
                Capsule().fill(selectedTab == index ? Color.red.opacity(0.10) : Color.clear)
            )
        }
        .buttonStyle(.plain)
    }

    private func avatarPicker(size: CGFloat) -> some View {
        PhotosPicker(selection: $photoItem, matching: .images) {
            ZStack(alignment: .bottomTrailing) {
                Group {
                    if let image = avatarImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                    } else {
                        ZStack {
                            LinearGradient(colors: [.white, Color(red: 1, green: 0.88, blue: 0.90)], startPoint: .top, endPoint: .bottom)
                            Text("🎅").font(.system(size: size * 0.58))
                        }
                    }
                }
                .frame(width: size, height: size)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 3))
                .shadow(color: .black.opacity(0.20), radius: 12, y: 6)

                Image(systemName: "camera.fill")
                    .font(.system(size: max(11, size * 0.20), weight: .bold))
                    .foregroundStyle(.white)
                    .padding(7)
                    .background(Circle().fill(Color(red: 0.08, green: 0.45, blue: 0.95)))
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .offset(x: 2, y: 2)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Thay đổi ảnh đại diện")
    }

    private var avatarImage: UIImage? {
        avatarData.isEmpty ? nil : UIImage(data: avatarData)
    }

    private func editableLine(value: String, field: EditField, fontSize: CGFloat, weight: Font.Weight, color: Color) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 7) {
            Text(value)
                .font(.system(size: fontSize, weight: weight, design: .rounded))
                .foregroundStyle(color)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
            editLink(field)
        }
    }

    private func editLink(_ field: EditField) -> some View {
        Button {
            editingField = field
        } label: {
            Text("edit")
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.05, green: 0.42, blue: 1.0))
                .underline(true, color: Color(red: 0.05, green: 0.42, blue: 1.0))
        }
        .buttonStyle(.plain)
    }

    private func profileRow(label: String, value: String, field: EditField) -> some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 3) {
                Text(label)
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.system(size: 17, weight: .bold, design: .rounded))
            }
            Spacer()
            editLink(field)
        }
        .padding(16)
        .background(RoundedRectangle(cornerRadius: 20).fill(Color.white).shadow(color: .black.opacity(0.06), radius: 12, y: 6))
    }

    private func shortDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "vi_VN")
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter.string(from: date)
    }

    private func milestoneColor(_ milestone: Int) -> Color {
        switch milestone {
        case 30: return Color(red: 0.93, green: 0.86, blue: 0.98)
        case 14: return Color(red: 0.99, green: 0.90, blue: 0.72)
        case 7: return Color(red: 0.84, green: 0.94, blue: 0.88)
        case 1: return Color(red: 1.0, green: 0.86, blue: 0.88)
        default: return Color(red: 0.92, green: 0.05, blue: 0.12).opacity(0.16)
        }
    }

    private var wishes: [String] {
        wishListText.split(separator: "\n").map(String.init).filter { !$0.isEmpty }
    }

    private func addWish() {
        let text = newWish.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        withAnimation(.spring()) {
            wishListText = (wishes + [text]).joined(separator: "\n")
            newWish = ""
        }
    }

    private func removeWish(_ wish: String) {
        withAnimation(.spring()) {
            wishListText = wishes.filter { $0 != wish }.joined(separator: "\n")
        }
    }

    private func scheduleReminder() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            guard granted else { return }
            let content = UNMutableNotificationContent()
            content.title = "Đếm ngày ra quân 🎄"
            content.body = "Còn \(days) ngày nữa là tới ngày ra quân. Cố lên \(profileRank) \(profileName)!"
            content.sound = .default

            var components = DateComponents()
            components.hour = 7
            components.minute = 0
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
            let request = UNNotificationRequest(identifier: "daily-discharge-reminder", content: content, trigger: trigger)
            center.removePendingNotificationRequests(withIdentifiers: ["daily-discharge-reminder"])
            center.add(request)
        }
    }
}

private struct Tile: View {
    let title: String
    let value: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.system(size: 16, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    Text(value)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.92))
                        .lineLimit(2)
                        .minimumScaleFactor(0.75)
                    Text("edit")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color(red: 0.55, green: 0.82, blue: 1.0))
                        .underline(true, color: Color(red: 0.55, green: 0.82, blue: 1.0))
                }
                Spacer()
                Text(icon).font(.system(size: 38))
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 104, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.13, green: 0.68, blue: 0.38), Color(red: 0.05, green: 0.50, blue: 0.28)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .green.opacity(0.30), radius: 14, y: 8)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct EditSheet: View {
    let field: ContentView.EditField
    @Binding var name: String
    @Binding var rank: String
    @Binding var unit: String
    @Binding var targetTimestamp: Double
    @Binding var enlistTimestamp: Double
    let defaultTarget: Date

    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var date = Date()

    var body: some View {
        NavigationStack {
            Form {
                switch field {
                case .name, .rank, .unit:
                    TextField(field.title, text: $text)
                        .font(.title3.bold())
                case .targetDate, .enlistDate:
                    DatePicker("Chọn ngày", selection: $date, displayedComponents: [.date])
                        .datePickerStyle(.graphical)
                    if field == .targetDate {
                        Button("Đặt lại 19/01/2027") { date = defaultTarget }
                    }
                }
            }
            .navigationTitle(field.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Huỷ") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") { save() }.fontWeight(.bold)
                }
            }
            .onAppear { load() }
        }
    }

    private func load() {
        switch field {
        case .name: text = name
        case .rank: text = rank
        case .unit: text = unit
        case .targetDate: date = targetTimestamp > 0 ? Date(timeIntervalSince1970: targetTimestamp) : defaultTarget
        case .enlistDate: date = enlistTimestamp > 0 ? Date(timeIntervalSince1970: enlistTimestamp) : Date()
        }
    }

    private func save() {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        withAnimation(.spring(response: 0.4, dampingFraction: 0.82)) {
            switch field {
            case .name: if !trimmed.isEmpty { name = trimmed }
            case .rank: if !trimmed.isEmpty { rank = trimmed }
            case .unit: if !trimmed.isEmpty { unit = trimmed }
            case .targetDate: targetTimestamp = date.timeIntervalSince1970
            case .enlistDate: enlistTimestamp = date.timeIntervalSince1970
            }
        }
        dismiss()
    }
}

private struct ProfileEditor: View {
    @Binding var name: String
    @Binding var rank: String
    @Binding var unit: String
    @Binding var targetTimestamp: Double
    @Binding var enlistTimestamp: Double
    let defaultTarget: Date
    @Binding var snowEnabled: Bool

    @Environment(\.dismiss) private var dismiss
    @State private var draftName = ""
    @State private var draftRank = ""
    @State private var draftUnit = ""
    @State private var draftTarget = Date()
    @State private var draftEnlist = Date()
    @State private var hasEnlist = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Thông tin quân nhân") {
                    TextField("Tên", text: $draftName)
                    TextField("Cấp bậc", text: $draftRank)
                    TextField("Đơn vị", text: $draftUnit)
                }
                Section("Ngày tháng") {
                    DatePicker("Ngày ra quân", selection: $draftTarget, displayedComponents: [.date])
                    Toggle("Có ngày nhập ngũ", isOn: $hasEnlist.animation())
                    if hasEnlist {
                        DatePicker("Ngày nhập ngũ", selection: $draftEnlist, displayedComponents: [.date])
                    }
                    Button("Đặt lại ngày ra quân 19/01/2027") { draftTarget = defaultTarget }
                }
                Section("Giao diện") {
                    Toggle("Hiệu ứng tuyết rơi", isOn: $snowEnabled)
                }
            }
            .navigationTitle("Chỉnh sửa hồ sơ")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Huỷ") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") { save() }.fontWeight(.bold)
                }
            }
            .onAppear {
                draftName = name
                draftRank = rank
                draftUnit = unit
                draftTarget = targetTimestamp > 0 ? Date(timeIntervalSince1970: targetTimestamp) : defaultTarget
                hasEnlist = enlistTimestamp > 0
                draftEnlist = enlistTimestamp > 0 ? Date(timeIntervalSince1970: enlistTimestamp) : Date()
            }
        }
    }

    private func save() {
        if !draftName.trimmingCharacters(in: .whitespaces).isEmpty { name = draftName }
        if !draftRank.trimmingCharacters(in: .whitespaces).isEmpty { rank = draftRank }
        if !draftUnit.trimmingCharacters(in: .whitespaces).isEmpty { unit = draftUnit }
        targetTimestamp = draftTarget.timeIntervalSince1970
        enlistTimestamp = hasEnlist ? draftEnlist.timeIntervalSince1970 : 0
        dismiss()
    }
}

private struct SnowView: View {
    var body: some View {
        TimelineView(.animation) { timeline in
            GeometryReader { geometry in
                let elapsed = timeline.date.timeIntervalSinceReferenceDate
                ForEach(0..<64, id: \.self) { index in
                    let seed = Double((index * 37) % 100) / 100.0
                    let speed = 22.0 + seed * 42.0
                    let x = seed * geometry.size.width + sin(elapsed * 0.9 + Double(index)) * 16
                    let y = (elapsed * speed + Double(index * 61)).truncatingRemainder(dividingBy: geometry.size.height + 50) - 25
                    let size = 2.0 + seed * 5.5

                    Circle()
                        .fill(Color.white.opacity(0.45 + seed * 0.45))
                        .frame(width: size, height: size)
                        .blur(radius: seed > 0.82 ? 0.8 : 0)
                        .position(x: x, y: y)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
