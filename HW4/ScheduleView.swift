// ScheduleView.swift
// 中華職棒電子書 - 賽程分頁
import SwiftUI

struct ScheduleView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Rectangle()
                    .foregroundColor(.black.opacity(0.9))
                    .ignoresSafeArea(edges: .all)
                Image("MLB logo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 500, height: 100)
                    .offset(y: 100)
                
                VStack(spacing: 16) {
                   

                    Text("For more information")
                        .font(Font.title.bold().italic())
                        .foregroundStyle(Color.white)
                        .offset(y: 50)
                        .padding(40)
                        

                    
                    Link("Click here", destination: URL(string: "https://www.mlb.com/schedule")!)
                        .font(.title.bold())
                        .foregroundStyle(.white)
                        .accessibilityLabel("前往 MLB 官網查看賽程")
                        .padding(10)
                        .border(Color.white, width: 5)
                        .offset(y: 50)
                        

                    Spacer()
                }
                .padding()

            }
                        
        }
    }
}

#Preview {
    ScheduleView()
}
