//
//  WantedPosterView.swift
//  Wanted
//
//  Created by Vinh Phan on 16/5/26.
//

import SwiftUI

struct WantedPosterView: View {
    var image: Image?
    var crime: String
    var reward: String
    var contact: String
    var paperOpacity: Double

    var body: some View {
        ZStack {
            Color.white

            Image(.paper)
                .resizable()
                .scaledToFill()
                .frame(minWidth: .zero, maxWidth: .infinity, minHeight: .zero, maxHeight: .infinity)
                .opacity(paperOpacity)

            VStack(spacing: 0) {
                Text("WANTED")
                    .font(.custom("Superclarendon", size: 60))
                    .fontWeight(.black)
                    .tracking(5)
                    .foregroundStyle(Color.darkBrown)
                    .padding(.bottom, -10)

                Text("DEAD OR ALIVE")
                    .font(.custom("Copperplate", size: 24))
                    .fontWeight(.bold)
                    .tracking(2)
                    .foregroundStyle(Color.darkBrown)

                image?.resizable()
                    .scaledToFill()
                    .frame(width: 270, height: 270)
                    .clipShape(.circle)
                    .grayscale(1)
                    .blendMode(.multiply)
                    .overlay {
                        Circle()
                            .stroke(.darkBrown, lineWidth: 8)
                    }
                    .padding(.vertical, 10)


                Text("For \(crime)")
                    .font(.custom("Copperplate", size: 22))
                    .fontWeight(.bold)
                    .tracking(1)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.darkBrown)

                Spacer()
                Text("REWARD")
                    .font(.custom("Copperplate", size: 30))
                    .fontWeight(.bold)
                    .tracking(3)
                    .foregroundStyle(Color.darkBrown)

                Text(reward)
                    .font(.custom("Copperplate", size: 44))
                    .fontWeight(.bold)
                    .tracking(2)
                    .foregroundStyle(Color.darkBrown)

                Spacer()
                Text(contact)
                    .font(.custom("Copperplate", size: 18))
                    .multilineTextAlignment(.center)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.darkBrown)
                    .padding(.bottom, 19)
            }
            .shadow(color: Color.white, radius: 3)
            .padding(.horizontal)
        }
        .frame(width: 420, height: 594)
    }
}

extension ShapeStyle where Self == Color {
    static var darkBrown: Color {
        Color(red: 0.3, green: 0.2, blue: 0.1)
    }
}

#Preview {
    WantedPosterView(image: Image(systemName: "photo"), crime: "Horse Thief", reward: "500$", contact: "Navy", paperOpacity: 0.7)
}
