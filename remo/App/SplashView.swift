//
//  SplashView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack {
                Image(.logoRemo)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 290)
                
                Text("Never miss what matters")
                    .font(.system(.title3))
            }
        }
    }
}

#Preview {
    SplashView()
}
