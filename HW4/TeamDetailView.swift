import SwiftUI
import MapKit

struct TeamDetailView: View {
    let team: MLBTeam

    var body: some View {
        ZStack {
          
            
            ScrollView {
                VStack(spacing: 16) {
                    Map(initialPosition: .region(
                        MKCoordinateRegion(
                            center: team.coordinate,
                            span: MKCoordinateSpan(latitudeDelta: 0.3, longitudeDelta: 0.3)
                        )
                    )) {
                        Marker(team.name, coordinate: team.coordinate)
                    }
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .shadow(radius: 4)
                    
                    
                    Image(team.logo)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 160)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .shadow(radius: 6)
                    
                    Text(team.name)
                        .font(.largeTitle)
                        .bold()
                    
                    Text(team.intro)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }
            .navigationTitle(team.name)
            .navigationBarTitleDisplayMode(.inline)
            
        }
    }
    
}

#Preview {
    NavigationStack {
        TeamDetailView(
            team: MLBTeam(
                name: "紐約洋基",
                logo: "yankees",
                division: .alEast,
                coordinate: CLLocationCoordinate2D(latitude: 40.8296, longitude: -73.9262),
                intro: "位於紐約布朗克斯的美國職棒大聯盟球隊，主場為洋基球場。"
            )
        )
    }
}
