//
//  ListView.swift
//  Repaso_del_Ordinario
//
//  Created by Zurisabdai Núñez Velázquez on 01/12/25.
//

import SwiftUI

struct ListView: View {
    @StateObject var RickList = RickListViewModel()
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack {
                Text("Listado de personajes")
                    .foregroundStyle(Color.white)
                    .font(Font.title.bold())
                    .padding(.top, 1)
                
                Spacer()
            }
            
            List(RickList.demonSlayer) { personaje in
                NavigationLink(destination: CharacterView(personaje: personaje)) {

                    HStack(spacing: 16) {
                        AsyncImage(url: URL(string: personaje.img)) { img in
                            img.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 100, height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                        VStack(alignment: .leading, spacing: 6) {
                            Text(" \(personaje.name)")
                                .foregroundColor(.white)
                                .font(.system(size: 14, weight: .bold))
                        }
                    }
                    .padding(.vertical, 8)
                }
                .listRowBackground(Color.gray)
            }
            }
            .scrollContentBackground(.hidden)
            .onAppear {
                RickList.getPersonajes()
            }
        }
    }


#Preview {
    ListView()
}
