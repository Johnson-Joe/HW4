// TeamIntroView.swift
// 中華職棒電子書 - 球隊介紹分頁（MLB 版本）
import SwiftUI
import CoreLocation

// 六個分區
enum MLBDivision: CaseIterable, Hashable {
    case alEast, alCentral, alWest, nlEast, nlCentral, nlWest

    var title: String {
        switch self {
        case .alEast: return "AL East"
        case .alCentral: return "AL Center"
        case .alWest: return "AL West"
        case .nlEast: return "NL East"
        case .nlCentral: return "NL Center"
        case .nlWest: return "NL West"
        }
    }
}

// 球隊資料模型（含座標與介紹文字）
struct MLBTeam: Identifiable {
    var id: String { name }
    let name: String      // 顯示名稱（中文）
    let logo: String      // 資產名稱（例如："yankees"）
    let division: MLBDivision
    let coordinate: CLLocationCoordinate2D // 主場球場座標
    let intro: String                      // 每隊專屬介紹
}

extension MLBTeam: Equatable {
    static func == (lhs: MLBTeam, rhs: MLBTeam) -> Bool {
        // Use the stable identifier for equality
        return lhs.id == rhs.id
    }
}

extension MLBTeam: Hashable {
    func hash(into hasher: inout Hasher) {
        // Hash the stable identifier
        hasher.combine(id)
    }
}

// 靜態資料來源：30 隊，六區各五隊（座標以主場球場為準）
enum MLBData {
    static let teamsByDivision: [MLBDivision: [MLBTeam]] = [
        .alEast: [
            MLBTeam(name: "Baltimore Orioles", logo: "orioles", division: .alEast,
                    coordinate: CLLocationCoordinate2D(latitude: 39.2839, longitude: -76.6217),
                    intro: "金鶯隊主場位於坎登球場，是美聯東區的傳統勁旅之一，近年來以年輕化陣容快速崛起。"),
            MLBTeam(name: "Boston Red Sox", logo: "red sox", division: .alEast,
                    coordinate: CLLocationCoordinate2D(latitude: 42.3467, longitude: -71.0972),
                    intro: "紅襪隊以芬威球場與綠色怪物聞名，擁有多座世界大賽冠軍，歷史底蘊深厚。"),
            MLBTeam(name: "New York Yankees", logo: "yankees", division: .alEast,
                    coordinate: CLLocationCoordinate2D(latitude: 40.8296, longitude: -73.9262),
                    intro: "洋基隊是MLB最具代表性的球隊，擁有27座世界大賽冠軍，明星雲集。"),
            MLBTeam(name: "TampaBay Rays ", logo: "rays", division: .alEast,
                    coordinate: CLLocationCoordinate2D(latitude: 27.7683, longitude: -82.6534),
                    intro: "光芒隊以數據化與創新戰術著稱，近年在美聯東區長期具競爭力。"),
            MLBTeam(name: "Toronto Blue Jays", logo: "blue jay", division: .alEast,
                    coordinate: CLLocationCoordinate2D(latitude: 43.6414, longitude: -79.3894),
                    intro: "藍鳥隊是加拿大唯一的MLB球隊，主場羅渣士中心擁有可開闔式屋頂。")
        ],
        .alCentral: [
            MLBTeam(name: "Chicago White Sox", logo: "whitesox", division: .alCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 41.8300, longitude: -87.6339),
                    intro: "白襪隊歷史悠久，主場位於芝加哥南區，曾多次於美聯寫下輝煌戰績。"),
            MLBTeam(name: "Cleveland Guardians", logo: "guardians", division: .alCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 41.4962, longitude: -81.6852),
                    intro: "守護者隊以投手傳統見長，近年以速度與守備見稱，持續在分區競逐。"),
            MLBTeam(name: "Detroit Tigers", logo: "tigers", division: .alCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 42.3390, longitude: -83.0485),
                    intro: "老虎隊位於底特律市中心的科美利卡球場，曾培養出多位名人堂球星。"),
            MLBTeam(name: "Kansas City Royals", logo: "royals", division: .alCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 39.0517, longitude: -94.4803),
                    intro: "皇家隊以小球戰術與速度見長，2015年奪下世界大賽冠軍。"),
            MLBTeam(name: "Minnesota Twins", logo: "twins", division: .alCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 44.9817, longitude: -93.2776),
                    intro: "雙城隊主場目標球場以開放式設計著稱，球迷文化熱情。")
        ],
        .alWest: [
            MLBTeam(name: "Houston Astros", logo: "astros", division: .alWest,
                    coordinate: CLLocationCoordinate2D(latitude: 29.7571, longitude: -95.3555),
                    intro: "太空人隊近年戰績穩定，主場美粒果球場擁有可開闔式屋頂。"),
            MLBTeam(name: "Los Angels", logo: "angels", division: .alWest,
                    coordinate: CLLocationCoordinate2D(latitude: 33.8003, longitude: -117.8827),
                    intro: "天使隊位於阿納海姆，曾擁有多位超級球星，球迷基礎龐大。"),
            MLBTeam(name: "Oakland Athletics", logo: "athletics", division: .alWest,
                    coordinate: CLLocationCoordinate2D(latitude: 37.7516, longitude: -122.2005),
                    intro: "運動家隊以『魔球』理念聞名，長年以有限資源維持競爭力。"),
            MLBTeam(name: "Seattle Mariners", logo: "mariners", division: .alWest,
                    coordinate: CLLocationCoordinate2D(latitude: 47.5914, longitude: -122.3325),
                    intro: "水手隊主場T-Mobile Park擁有可移動屋頂，曾孕育多位日籍名將。"),
            MLBTeam(name: "Texas Rangers", logo: "rangers", division: .alWest,
                    coordinate: CLLocationCoordinate2D(latitude: 32.7473, longitude: -97.0842),
                    intro: "遊騎兵隊位於阿靈頓，2023年奪下隊史首座世界大賽冠軍。")
        ],
        .nlEast: [
            MLBTeam(name: "Atlanta Braves", logo: "braves", division: .nlEast,
                    coordinate: CLLocationCoordinate2D(latitude: 33.8907, longitude: -84.4677),
                    intro: "勇士隊長年在國聯東區具統治力，主場為Truist Park。"),
            MLBTeam(name: "Miami Marlins", logo: "marlins", division: .nlEast,
                    coordinate: CLLocationCoordinate2D(latitude: 25.7781, longitude: -80.2197),
                    intro: "馬林魚隊以年輕化與速度著稱，球場擁有現代化設計與可開闔屋頂。"),
            MLBTeam(name: "New York Mets", logo: "mets", division: .nlEast,
                    coordinate: CLLocationCoordinate2D(latitude: 40.7571, longitude: -73.8458),
                    intro: "大都會隊主場花旗球場，以深厚的投手傳統與忠誠球迷聞名。"),
            MLBTeam(name: "Philadelphia Phillies", logo: "phillies", division: .nlEast,
                    coordinate: CLLocationCoordinate2D(latitude: 39.9057, longitude: -75.1665),
                    intro: "費城人隊歷史長久，主場市民銀行球場以熱情的主場氛圍著稱。"),
            MLBTeam(name: "Washington Nationals", logo: "nationals", division: .nlEast,
                    coordinate: CLLocationCoordinate2D(latitude: 38.8730, longitude: -77.0074),
                    intro: "國民隊於2019年奪下世界大賽冠軍，主場位於華府河畔。")
        ],
        .nlCentral: [
            MLBTeam(name: "Chicago Cubs", logo: "cubs", division: .nlCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 41.9484, longitude: -87.6553),
                    intro: "小熊隊主場瑞格利球場歷史悠久，以常春藤外野牆聞名。"),
            MLBTeam(name: "Cincinnati Reds", logo: "reds", division: .nlCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 39.0979, longitude: -84.5071),
                    intro: "紅人隊是MLB創始球隊之一，主場位於俄亥俄河畔。"),
            MLBTeam(name: "Milwaukee Brewers", logo: "brewers", division: .nlCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 43.0280, longitude: -87.9712),
                    intro: "釀酒人隊主場擁有可開闔式屋頂，長年在國聯中區具競爭力。"),
            MLBTeam(name: "Pittsburgh Pirates", logo: "pirates", division: .nlCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 40.4469, longitude: -80.0057),
                    intro: "海盜隊主場PNC Park以美麗河景與橋景著稱，是球迷心中的經典球場。"),
            MLBTeam(name: "St. Louis Cardinals", logo: "cardinals", division: .nlCentral,
                    coordinate: CLLocationCoordinate2D(latitude: 38.6226, longitude: -90.1928),
                    intro: "紅雀隊為國聯名門，擁有多座世界大賽冠軍，球迷文化濃厚。")
        ],
        .nlWest: [
            MLBTeam(name: "Arizona Diamondbacks", logo: "dbacks", division: .nlWest,
                    coordinate: CLLocationCoordinate2D(latitude: 33.4455, longitude: -112.0667),
                    intro: "響尾蛇隊成立於1998年，2001年即奪下世界大賽冠軍。"),
            MLBTeam(name: "Colorado Rockies", logo: "rockies", division: .nlWest,
                    coordinate: CLLocationCoordinate2D(latitude: 39.7559, longitude: -104.9942),
                    intro: "落磯隊主場高海拔，打者天堂聞名，進攻火力強勁。"),
            MLBTeam(name: "Los Angeles Dodgers", logo: "dodgers", division: .nlWest,
                    coordinate: CLLocationCoordinate2D(latitude: 34.0739, longitude: -118.2400),
                    intro: "道奇隊是國聯豪門之一，投打均衡，球迷遍布全球。"),
            MLBTeam(name: "San Diego Padres", logo: "padres", division: .nlWest,
                    coordinate: CLLocationCoordinate2D(latitude: 32.7073, longitude: -117.1566),
                    intro: "教士隊主場Petco Park以市中心開放式設計與美景著稱。"),
            MLBTeam(name: "San Francisco Giants", logo: "giants", division: .nlWest,
                    coordinate: CLLocationCoordinate2D(latitude: 37.7786, longitude: -122.3893),
                    intro: "巨人隊於2010年代拿下三次世界大賽冠軍，灣區經典強隊。")
        ]
    ]
}

struct TeamIntroView: View {
    // 兩欄表格；在 iPad 或寬螢幕可以改為三欄或使用 .adaptive
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ZStack {
               Image("stadium")
                    .resizable()
                    .scaledToFit()
                    .ignoresSafeArea()
                    .frame(width:400, height: 500)
                    
                
                Rectangle()
                    .ignoresSafeArea()
                    .opacity(0.8)
                
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 24) {
                        ForEach(MLBDivision.allCases, id: \.self) { division in
                            VStack(alignment: .leading, spacing: 12) {
                                Text(division.title)
                                    .font(.title2)
                                    .bold()
                                    .padding(.horizontal)
                                    .foregroundStyle(Color.white)
                                
                                let teams: [MLBTeam] = MLBData.teamsByDivision[division] ?? []
                                LazyVGrid(columns: columns, spacing: 12) {
                                    ForEach(teams) { team in
                                        NavigationLink {
                                            TeamDetailView(team: team)
                                        } label: {
                                            HStack(spacing: 12) {
                                                Image(team.logo)
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 36, height: 36)
                                                    .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                                                    .shadow(radius: 2)
                                                
                                                Text(team.name)
                                                    .font(.headline)
                                                    .foregroundStyle(Color.white.opacity(0.9))
                                                
                                                Spacer(minLength: 0)
                                            }
                                            .padding(12)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(
                                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                    .fill(Color.white.opacity(0.2))
                                            )
                                            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.vertical)
                }
            }
        }
    }
}

#Preview {
    TeamIntroView()
}
