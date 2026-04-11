//
//  SettingsView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 11/04/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("server_host") private var host = "192.168.0.50"
    @AppStorage("server_port") private var port = "8000"
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack{
            Form {
                Section(header: Text("Servidor Backend")){
                    LabeledContent("Host"){
                        TextField("Ex: 192.168.1.50", text: $host)
                            .keyboardType(.numbersAndPunctuation)
                            .multilineTextAlignment(.trailing)
                    }
                    
                    LabeledContent("Porta"){
                        TextField("Ex: 8000", text: $port)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                }
                
                Section{
                    Text("Endpoint Atual: ")
                        .font(.caption)
                    Text("\(APIConfig.baseURL)")
                        .font(.caption).bold()
                        .foregroundStyle(.blue)
                }
            }
        }
        .navigationTitle("Configurações")
        .toolbar{
            Button("Concluído"){
              dismiss()
            }
        }
    }
}

#Preview {
    SettingsView()
}
