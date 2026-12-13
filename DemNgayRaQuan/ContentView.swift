import SwiftUI
import PhotosUI
import UserNotifications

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
            .padding(.top, 58)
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
