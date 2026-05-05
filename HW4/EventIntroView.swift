// EventIntroView.swift

import SwiftUI

struct EventIntroView: View {
    var body: some View {
        NavigationStack {
            ZStack  {
                Image("baseball")
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
                Color.black
                   .edgesIgnoringSafeArea(.all)
                   .opacity(0.9)
                   
                
                Image("MLB logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .padding()
                    .offset( y: -350)
                    
                
                VStack {
                    
                    Image("MLB")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .padding(90)
                        
                
                    NavigationLink("Intro"){
                        ZStack {
                            Rectangle()
                                .fill(Color.black.opacity(0.7))
                                .ignoresSafeArea()
                            ScrollView {
                                Image("MLB logo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 150, height: 150)
                                    .padding()
                                Text("""
                                     ⚾ 什麼是 MLB？
                                     
                                     美國職棒大聯盟成立於 1903 年，是目前世界上最高水準的職業棒球賽事。它由 30 支球隊組成，其中 29 支位於美國本土，1 支位於加拿大（多倫多藍鳥隊）。這 30 支球隊匯集了來自全球各地的頂尖棒球菁英，每一位球員都為了捧起象徵最高榮耀的冠軍獎盃而戰。

                                     ⚾ 兩大聯盟與分區制度

                                     MLB 的 30 支球隊被劃分為兩大聯盟，每個聯盟再細分為三個賽區：

                                     美國聯盟 (American League, AL)

                                     國家聯盟 (National League, NL)

                                     這兩個聯盟各自擁有 15 支球隊，並依據地理位置分為東區、中區、西區。過去，兩個聯盟在規則上最大的不同在於「指定打擊（DH）」制度（國聯原本由投手親自上場打擊），但自 2022 年起，兩個聯盟已全面實施指定打擊制度，讓比賽的進攻火力更加猛烈。

                                     ⚾ 漫長而熱血的賽季

                                     MLB 的賽季是一場對球員體力與意志力的終極考驗，主要分為三個階段：

                                     春訓 (Spring Training)： 每年 2 月底至 3 月，球隊會前往佛羅里達州（仙人掌聯盟）或亞利桑那州（葡萄柚聯盟）進行熱身賽，調整狀態並決定開季名單。

                                     例行賽 (Regular Season)： 從 3 月底一路打到 9 月底。每支球隊要在這半年內完成高達 162 場 的密集賽事，幾乎天天都有比賽！

                                     季後賽與世界大賽 (Postseason & World Series)： 進入 10 月，例行賽戰績最頂尖的球隊將晉級季後賽。經過外卡戰、分區系列賽、聯盟冠軍戰的層層淘汰，最終由美聯冠軍與國聯冠軍在世界大賽中進行七戰四勝制的巔峰對決，爭奪年度總冠軍。

                                     ⚾ 為什麼 MLB 如此迷人？

                                     百年歷史的底蘊： 從貝比·魯斯（Babe Ruth）的傳奇全壘打，到現今的各種神仙打架，MLB 累積了無數動人的故事與魔咒（例如著名的「貝比魯斯魔咒」或「山羊魔咒」），讓每一場比賽都可能成為歷史的一部分。

                                     怪物級的頂尖對決： 這裡有動輒飆出 160 公里火球的投手，也有能將球擊出超過 450 英尺遠的重砲手。看著大谷翔平（Shohei Ohtani）、亞倫·賈吉（Aaron Judge）等超級巨星在場上創造奇蹟，絕對是視覺上的極致享受。

                                     獨特的球場文化： MLB 的 30 座球場各有特色，像是波士頓芬威球場標誌性的「綠色怪物」高牆，或是舊金山甲骨文球場旁能讓球迷划船撿全壘打球的「麥考維灣」。搭配熱狗、啤酒與第七局的傳統大合唱《Take Me Out to the Ball Game》，看球本身就是一場嘉年華。
                                     """)
                                    .foregroundStyle(Color.white)
                                    .padding()
                                    .background(.gray)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .font(Font.subheadline.italic())

                            }
                        }
                        
                        
                    }
                    .font(Font.largeTitle.italic())
                    .foregroundStyle(Color.white)
                    .padding(8)
                    .border(Color.white, width: 4)
                    .clipShape(RoundedRectangle(cornerRadius: 4))
                
                }
            }
           
        }
    }
}

#Preview {
    EventIntroView()
}
