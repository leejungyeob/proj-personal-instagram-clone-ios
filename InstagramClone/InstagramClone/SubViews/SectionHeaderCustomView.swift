//
//  SectionHeaderCustomView.swift
//  InstagramClone
//
//  Created by 이중엽 on 8/15/25.
//

import SwiftUI

struct SectionHeaderCustomView: View {
    @Binding var selectedIndex: Int
    
    var body: some View {
        HStack {
            
            ForEach(0..<4) { index in
                Button {
                    print(index)
                    selectedIndex = index
                } label: {
                    Image(systemName: "person")
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(height: 50)
    }
}

#Preview {
    SectionHeaderCustomView(selectedIndex: .constant(0))
}
