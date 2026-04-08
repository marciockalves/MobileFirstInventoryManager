import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ProductViewModel()
    @State private var showImagePicker = false
    
    var body: some View {
        NavigationStack {
            Form {
               
                Section(header: Text("Foto do Produto")) {
                    VStack {
                        if let image = viewModel.productimage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .frame(maxHeight: 200)
                                .cornerRadius(10)
                        } else {
                            ContentUnavailableView("Nenhuma Foto",
                                systemImage: "camera.fill",
                                description: Text("Toque no botão abaixo para capturar"))
                        }
                        
                        Button(action: { showImagePicker = true }) {
                            Label(viewModel.productimage == nil ? "Tirar Foto" : "Trocar Foto",
                                  systemImage: "camera")
                        }
                        .buttonStyle(.bordered)
                        .padding(.top, 5)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical)
                }
                
                
                Section(header: Text("Informações")) {
                    TextField("Nome do Produto", text: $viewModel.name)
                    
                    HStack {
                        TextField("Código de Barras", text: $viewModel.barcode)
                        Button(action: { viewModel.generateInternalBarcode() }) {
                            Image(systemName: "plus.square.fill.on.square.fill")
                        }
                    }
                    
                    HStack {
                        Text("R$")
                        TextField("Preço", text: $viewModel.price)
                            .keyboardType(.decimalPad)
                    }
                    
                    Stepper("Estoque: \(viewModel.stockQuantity)", value: $viewModel.stockQuantity, in: 0...999)
                }
                
              
                Section {
                    Button(action: { viewModel.CreateProduct() }) {
                        if viewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Cadastrar no Sistema")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .listRowBackground(viewModel.isLoading ? Color.gray : Color.blue)
                    .foregroundStyle(.white)
                    .disabled(viewModel.isLoading)
                }
            }
            .navigationTitle("Novo Item")
            
            .alert("Atenção", isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { _ in viewModel.errorMessage = nil }
            )) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
            .alert("Sucesso!", isPresented: Binding(
                get: { viewModel.successMessage != nil },
                set: { _ in viewModel.successMessage = nil }
            )) {
                Button("Maravilha!") { }
            } message: {
                Text(viewModel.successMessage ?? "")
            }
           
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $viewModel.productimage)
            }
        }
    }
}

#Preview {
    ContentView()
}
