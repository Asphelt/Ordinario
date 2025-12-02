//
//  ContentView.swift
//  Repaso_del_Ordinario
//
//  Created by Zurisabdai Núñez Velázquez on 01/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            ZStack{
                Image("Fondo2")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack {
                    Text("Iniciar API")
                        .ignoresSafeArea()
                        .padding(.top,1)
                        .foregroundStyle(Color.white)
                        .font(.system(size: 25))
                        .underline(true)
                        .bold(true)
                    
                    Spacer()
                    
                    NavigationLink(destination: ListView()) {
                        Text("Ir a la API")
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                            .padding(6)
                            .bold()
                            .background(Color.green)
                            .cornerRadius(10)
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
