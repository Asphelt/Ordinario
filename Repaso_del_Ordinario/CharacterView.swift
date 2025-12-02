//
//  CharacterView.swift
//  Repaso_del_Ordinario
//
//  Created by Zurisabdai Núñez Velázquez on 01/12/25.
//

import SwiftUI

struct CharacterView: View {
    let personaje: DemonSlayer

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            HStack(spacing: 20) {

                AsyncImage(url: URL(string: personaje.img)) { img in
                    img
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 100, height: 250)

                VStack(alignment: .leading, spacing: 10) {
                    HStack{
                        Spacer()
                        Text("Id: \(personaje.id)")
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .bold))
                        Spacer()
                    }
                    
                    HStack{
                        Spacer()
                        Text("\(personaje.name)")
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .bold))
                            .underline(true)
                        Spacer()
                    }


                    VStack{
                        HStack{
                            VStack{
                                VStack{
                                    Text("Edad")
                                        .foregroundColor(.white)
                                        .font(.system(size: 18))
                                }
                                Text("\(personaje.age ?? 0)")
                                    .foregroundColor(.white)
                                    .font(.system(size: 18))
                            }
                            Spacer()
                            VStack{
                                VStack{
                                    Text("Raza")
                                        .foregroundColor(.white)
                                        .font(.system(size: 18))
                                }
                                Text("\(personaje.race ?? "Desconocida")")
                                    .foregroundColor(.white)
                                    .font(.system(size: 18))
                            }
                        }

                
                    }
                
                    VStack{
                        Text("\(personaje.quote ?? "Sin frase")")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                            .italic()
                    }.offset(y:100)
                }
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    CharacterView(personaje: DemonSlayer(id: 1, name: "Tanjiro", age: 16, race: "Human", quote: "Work hard!", img: "https://www.demonslayer-api.com/api/v1/combat-styles/images/sun-breathing.webp"))
}
