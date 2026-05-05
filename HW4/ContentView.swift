import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            EventIntroView()
                .tabItem {
                    Image(systemName: "baseball")
                    Text("Intro")
                }
            TeamIntroView()
                .tabItem {
                    Image(systemName: "person.3.fill")
                    Text("Teams")
                }
            PickView()
                .tabItem {
                    Image(systemName: "heart")
                    Text("Favorite")
                }
            ScheduleView()
                .tabItem {
                    Image(systemName: "book")
                    Text("information")
                }
        }
    }
}

#Preview {
    ContentView()
}
