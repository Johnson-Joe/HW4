// StadiumIntroView.swift
// 中華職棒電子書 - 球場介紹分頁（改為可挑選喜歡的球隊）
import SwiftUI

// 可重用的最愛儲存鍵
private let favoriteTeamsKey = "favoriteTeamsIDs"

struct PickView: View {
    // 使用球隊名稱作為穩定 ID（與 MLBTeam.id 一致）持久化
    @AppStorage(favoriteTeamsKey) private var favoriteIDsData: Data = Data()
    @State private var favoriteIDs: Set<String> = []
    @State private var searchText: String = ""

    // 兩欄顯示收藏
    private let favoriteColumns: [GridItem] = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            
                List {
                    // 收藏區
                    if !favoriteIDs.isEmpty {
                        Section("Favorite") {
                            LazyVGrid(columns: favoriteColumns, spacing: 12) {
                                ForEach(Array(favoriteIDs.sorted()), id: \.self) { id in
                                    if let team = allTeams.first(where: { $0.id == id }) {
                                        NavigationLink {
                                            TeamDetailView(team: team)
                                        } label: {
                                            FavoriteTeamCard(team: team, onRemove: {
                                                toggleFavorite(team)
                                            })
                                        }
                                    }
                                }
                            }
                            .listRowInsets(EdgeInsets())
                            .padding(.vertical, 4)
                        }
                    }
                    
                    // 可挑選清單（依分區分段）
                    ForEach(MLBDivision.allCases, id: \.self) { division in
                        let teams = (MLBData.teamsByDivision[division] ?? [])
                            .filter { searchText.isEmpty ? true : $0.name.localizedCaseInsensitiveContains(searchText) }
                        
                        if !teams.isEmpty {
                            Section(division.title) {
                                ForEach(teams) { team in
                                    NavigationLink {
                                        TeamDetailView(team: team)
                                    } label: {
                                        HStack(spacing: 12) {
                                            Image(team.logo)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 32, height: 32)
                                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                                            
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(team.name)
                                                    .font(.headline)
                                                Text(team.division.title)
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                            
                                            Spacer()
                                            
                                            Button(action: { toggleFavorite(team) }) {
                                                Image(systemName: isFavorite(team) ? "heart.fill" : "heart")
                                                    .foregroundStyle(isFavorite(team) ? .red : .secondary)
                                                    .imageScale(.large)
                                                    .contentTransition(.symbolEffect)
                                            }
                                            .buttonStyle(.plain)
                                            .accessibilityLabel(isFavorite(team) ? "移除最愛" : "加入最愛")
                                        }
                                        
                                        
                                    }
                                }
                            }
                        }
                    }
                }
                .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .automatic), prompt: "Search")
                .onAppear { loadFavorites() }
                .onChange(of: favoriteIDs) { _, _ in saveFavorites() }
                
            }
        
    }

    // MARK: - 資料
    private var allTeams: [MLBTeam] {
        MLBDivision.allCases.flatMap { MLBData.teamsByDivision[$0] ?? [] }
    }

    // MARK: - 最愛邏輯
    private func isFavorite(_ team: MLBTeam) -> Bool {
        favoriteIDs.contains(team.id)
    }

    private func toggleFavorite(_ team: MLBTeam) {
        if favoriteIDs.contains(team.id) {
            favoriteIDs.remove(team.id)
        } else {
            favoriteIDs.insert(team.id)
        }
    }

    private func loadFavorites() {
        guard !favoriteIDsData.isEmpty else { return }
        do {
            let decoded = try JSONDecoder().decode([String].self, from: favoriteIDsData)
            favoriteIDs = Set(decoded)
        } catch {
            // 若解碼失敗，清空資料避免持續錯誤
            favoriteIDs = []
        }
    }

    private func saveFavorites() {
        do {
            let data = try JSONEncoder().encode(Array(favoriteIDs))
            favoriteIDsData = data
        } catch {
            // 失敗就先忽略，避免阻塞 UI
        }
    }
}

// MARK: - 小卡片元件
private struct FavoriteTeamCard: View {
    let team: MLBTeam
    var onRemove: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(team.logo)
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            Text(team.name)
                .font(.subheadline)
                .lineLimit(1)
                .truncationMode(.tail)

            Spacer(minLength: 0)

            Button(action: onRemove) {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.red)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("移除最愛")
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

#Preview {
    PickView()
}
