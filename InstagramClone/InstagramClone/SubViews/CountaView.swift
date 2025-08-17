//
//  CountaView.swift
//  InstagramClone
//
//  Created by 이중엽 on 8/15/25.
//

import SwiftUI

struct CountaView: View {
    
    @Binding var model: CountaModel
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(model.count)
                .font(.caption)
                .bold()
            
            
            
            Button {
                model.count = "123"
            } label: {
                Text(model.title)
                    .font(.caption)
            }
        }
    }
}

// #Preview {
//     CountaView(model: .init(count: "123", title: "123")!)
// }
