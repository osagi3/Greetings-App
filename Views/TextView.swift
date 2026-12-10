import SwiftUI

struct TextView: View {
    
    let text : LocalizedStringKey
    
    @State var color : Color
    
    let colors : [Color] = [
        .myGreen,
        .myRed,
        .myOrange,
        .myBlue,
        Color(red: 0.2, green: 0, blue: 0.5),
        Color(red: 0, green: 0.5, blue: 0.5),
        Color(red: 139 / 255, green: 297 / 255, blue: 240 / 255.0),
    ]

    var body: some View {
        Text(text)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .padding()
            .background(color)
            .cornerRadius(19.0)
            .shadow(
                color: color,
                radius: 10,
                x: 5,
                y: 5
            )
            .onTapGesture {

                color = colors.randomElement() ?? .red
                }
            
    }
}

#Preview {
    VStack{
        TextView( text : "osa", color : .blue )
        TextView( text : "developer", color : .pink)
        TextView( text : "programmer", color : .red)
    }
    
    
}
