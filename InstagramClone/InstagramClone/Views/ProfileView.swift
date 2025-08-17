//
//  ProfileView.swift
//  InstagramClone
//
//  Created by 이중엽 on 8/15/25.
//

import SwiftUI

struct ProfileView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State var sheetOpened = false
    @State var nextViewOpened = false
    @State var selectedIndex = 0
    
    let firstView = Text("0")
    let secondView = Text("1")
    let thirdView = Text("2")
    let fourthView = Text("3")
    
    @State var countaData: [CountaModel] = []
    
    var body: some View {
        NavigationStack {
            ScrollView {
                
                // MAKR: 상단 프로필
                HStack {
                    // 이미지
                    Image(systemName: "pencil")
                        .resizable()
                        .frame(width: 90, height: 90)
                        .background(Color.gray)
                        .cornerRadius(45)
                    
                    // 게시물 및 팔로잉 정보
                    VStack(alignment: .leading, spacing: 10) {
                        Text("이중엽")
                            .font(.caption)
                            .bold()
                        
                        HStack {
                            ForEach($countaData, id: \.self) { countaModel in
                                CountaView(model: countaModel)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                }
                .padding(.horizontal, 10)
                
                HStack(spacing: 5) {
                    Button {
                        sheetOpened.toggle()
                    } label: {
                        Text("프로필 편집")
                            .font(.caption)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .tint(.black)
                    .background(Color.black.opacity(0.1))
                    .cornerRadius(8)
                    
                    Button {
                        print("ddd")
                    } label: {
                        Text("프로필 편집")
                            .font(.caption)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .tint(.black)
                    .background(Color.black.opacity(0.1))
                    .cornerRadius(8)
                    
                    Button {
                        print("!23")
                    } label: {
                        Image(systemName: "person")
                    }
                    .frame(width: 30)
                    .frame(maxHeight: .infinity)
                    .background(Color.black.opacity(0.1))
                    .tint(.black)
                    .cornerRadius(8)
                    .aspectRatio(1, contentMode: .fit)
                }
                .frame(height: 30)
                .padding(10)
                
                LazyVStack(pinnedViews: .sectionHeaders) {
                    Section(header: SectionHeaderCustomView(selectedIndex: $selectedIndex)) {
                        // TabView
                        Group {
                            switch selectedIndex {
                            case 0:
                                firstView
                                    .transition(.slide) // Fade transition
                            case 1:
                                secondView
                                    .transition(.slide)
                            case 2:
                                thirdView
                                    .transition(.slide)
                            case 3:
                                fourthView
                                    .transition(.slide)
                            default:
                                Text("5")
                                    .transition(.slide)
                            }
                        }
                        .animation(.easeInOut(duration: 1), value: selectedIndex)
                    }
                }
            }
            .onAppear(perform: {
                self.countaData = [
                    CountaModel(count: "10", title: "게시물"),
                    CountaModel(count: "1.3K", title: "팔로워"),
                    CountaModel(count: "0", title: "팔로잉")
                ]
            })
            .navigationDestination(isPresented: $nextViewOpened, destination: {
                Text("네비열렸다.")
            })
            .navigationTitle(
                "DONOTINTO_X"
            )
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $sheetOpened) {
                Text("열렸다")
                    .presentationDetents([.medium])
            }
            .toolbar {
                ToolbarItem() {
                    Button {
                        nextViewOpened.toggle()
                        // countaData[0].count += 1
                    } label: {
                        Image(systemName: "plus")
                            .foregroundStyle(.black)
                            .font(.caption)
                    }
                }
            }
        }
    }
}

// #Preview {
//     ProfileView()
// }
