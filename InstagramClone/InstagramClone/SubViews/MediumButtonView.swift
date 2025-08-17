//
//  MediumButtonView.swift
//  InstagramClone
//
//  Created by 이중엽 on 8/15/25.
//

import SwiftUI

struct MediumButtonView: View {
    var title: String
    
    var body: some View {
        Text(title)
            .font(.callout)
    }
}

#Preview {
    MediumButtonView(title: "프로필 편집")
}
