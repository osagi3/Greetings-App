

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [
                .myBlue,
                .myBlue1,
                
            ],
            startPoint: .topTrailing,
            endPoint: .bottomLeading
        ).opacity(
            1
        ).ignoresSafeArea()
    
    }
}

#Preview {
    BackgroundView()
}
