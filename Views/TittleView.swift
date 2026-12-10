

import SwiftUI

struct TittleView: View {
    
    @State private var isRotated :  Bool = false
    
    
    let diameta = 70.0
    let linewidth = 15.0
    var angle : Angle {
        isRotated ? .zero : Angle(degrees: 360)
    }
    var angularGradient : AngularGradient {
        AngularGradient(gradient: Gradient(colors: [.blue, .black, .red, .yellow]), center: .center, angle: .zero)
    }
    
    @State var subtitle : LocalizedStringKey = "im new"
    
    let subtitles : [LocalizedStringKey] = ["im new","hello here", "go home", "this place"]
    
    
    var body: some View {
         
        HStack{
            
            VStack (alignment: .leading, spacing: 0 ){
                
                Text("Greeting")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text( subtitle)
                    .font(.headline)
                    .fontWeight(.thin)
                
            }
            .onTapGesture {
                subtitle = subtitles
                    .randomElement() ?? LocalizedStringKey("im new")
            }
            
            Spacer()
            
            Circle()
                .strokeBorder( angularGradient
                     ,lineWidth: linewidth
                   
                )
                .rotationEffect( angle )
                .frame(
                    width: diameta,
                    height: diameta
                )
                .onTapGesture {
                    withAnimation {
                        isRotated.toggle()
                    }
                }
            
        }
        Spacer()
       
        }
    
        }
     


#Preview {
    TittleView()
        .padding()
}
