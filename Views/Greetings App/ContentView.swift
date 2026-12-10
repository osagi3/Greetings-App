import SwiftUI


struct ContentView: View {
    var body: some View {
        
        ZStack{
            BackgroundView()
            
            VStack (alignment: .leading) {
                TittleView()
                
                Spacer()
               
                MessageView()
                Spacer()
                Spacer()
               
                    
                }
            
            .padding()
            
        }
            
       
        
      
    }
}

#Preview {
    ContentView()
}
