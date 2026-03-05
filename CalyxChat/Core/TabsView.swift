//
//  TabsView.swift
//  CalyxChat
//
//  Created by Ilker Ugur Kaya on 5.03.2026.
//

// TabsView.swift
import SwiftUI

struct TabsView: View {
    @State private var selected: Tab = .home
    @Namespace private var tabNS

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selected {
                case .home: HomeView()
                case .chat: ChatView()
                case .search: SearchView()
                case .settings: SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            LiquidGlassTabBar(selected: $selected, ns: tabNS)
                .padding(.horizontal, 10)
        }
        .safeAreaInset(edge: .bottom) {
            Color.clear.frame(height: 10)
        }
    }
}

enum Tab: Int, CaseIterable, Identifiable {
    case home, chat, search, settings
    var id: Int { rawValue }

    var title: String {
        switch self {
        case .home: return "Ana"
        case .chat: return "Sohbet"
        case .search: return "Ara"
        case .settings: return "Ayarlar"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .chat: return "bubble.left.and.bubble.right.fill"
        case .search: return "magnifyingglass"
        case .settings: return "gearshape.fill"
        }
    }
}

struct LiquidGlassTabBar: View {
    @Binding var selected: Tab
    let ns: Namespace.ID

    var body: some View {
        HStack(spacing: 14) {
            ForEach(Tab.allCases) { tab in
                TabItem(
                    tab: tab,
                    isSelected: selected == tab,
                    ns: ns
                ) {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                        selected = tab
                    }
                }
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(.white.opacity(0.22), lineWidth: 1)
        )
        .shadow(radius: 14, y: 6)
    }
}

struct TabItem: View {
    let tab: Tab
    let isSelected: Bool
    let ns: Namespace.ID
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                if isSelected {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.white.opacity(0.22))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .strokeBorder(.white.opacity(0.18), lineWidth: 1)
                        )
                        .matchedGeometryEffect(id: "tab_sel_bg", in: ns)
                }

                HStack(spacing: 8) {
                    Image(systemName: tab.icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(isSelected ? .primary : .secondary)

                    if isSelected {
                        Text(tab.title)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.primary)
                            .transition(.opacity.combined(with: .move(edge: .trailing)))
                    }
                }
                .padding(.horizontal, isSelected ? 14 : 14)
                .padding(.vertical, 10)
            }
        }
        .buttonStyle(.plain)
        .frame(height: 44)
        .fixedSize(horizontal: true, vertical: false)
        .contentShape(Rectangle())
    }
}

struct HomeView: View {
    var body: some View {
        LinearGradient(
            colors: [.blue.opacity(0.25), .purple.opacity(0.22), .pink.opacity(0.18)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .overlay(
            VStack(spacing: 10) {
                Text("Ana Sayfa")
                    .font(.system(size: 28, weight: .bold))
                Text("Liquid glass tabbar")
                    .foregroundStyle(.secondary)
            }
        )
    }
}

struct ChatView: View {
    var body: some View {
        Color.black.opacity(0.04)
            .ignoresSafeArea()
            .overlay(Text("Sohbet").font(.system(size: 28, weight: .bold)))
    }
}

struct SearchView: View {
    var body: some View {
        Color.black.opacity(0.03)
            .ignoresSafeArea()
            .overlay(Text("Ara").font(.system(size: 28, weight: .bold)))
    }
}

struct SettingsView: View {
    var body: some View {
        Color.black.opacity(0.02)
            .ignoresSafeArea()
            .overlay(Text("Ayarlar").font(.system(size: 28, weight: .bold)))
    }
}

#Preview {
    TabsView()
}
