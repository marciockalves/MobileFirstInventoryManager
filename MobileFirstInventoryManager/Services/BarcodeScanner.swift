//
//  BarcodeScanner.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 03/04/26.
//

import SwiftUI
import VisionKit
internal import Vision

struct BarcodeScanner: UIViewControllerRepresentable {
    @Binding var scannedCode: String
    @Environment(\.dismiss) var dismiiss
    
    
    func makeUIViewController(context: Context) -> DataScannerViewController {
        
        let viewController = DataScannerViewController(
            recognizedDataTypes: [.barcode(symbologies: [.ean13, .upce, .code128])],
            qualityLevel: .balanced,
            isHighlightingEnabled: true
        )
        viewController.delegate = context.coordinator
        return viewController
           
    }
    
    func updateUIViewController(_ uiViewController: DataScannerViewController, context: Context) {
        print("Iniciando Scanner...")
        try? uiViewController.startScanning()
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, DataScannerViewControllerDelegate {
            var parent: BarcodeScanner
            
            init(_ parent: BarcodeScanner) {
                self.parent = parent
            }
            
            // ESTE É O MÉTODO PARA LEITURA AUTOMÁTICA (Sem precisar tocar na tela)
            func dataScanner(_ dataScanner: DataScannerViewController, didAdd addedItems: [RecognizedItem], allItems: [RecognizedItem]) {
                if let item = addedItems.first {
                    switch item {
                    case .barcode(let barcode):
                        let code = barcode.payloadStringValue ?? ""
                        print("Lido automaticamente: \(code)")
                        
                        // Usamos o Main Thread para garantir que a UI feche na hora
                        DispatchQueue.main.async {
                            self.parent.scannedCode = code
                            dataScanner.stopScanning()
                            self.parent.dismiiss() // Fecha o scanner
                        }
                    default:
                        break
                    }
                }
            }
            
            // Você pode manter o didTapOn como um "backup", mas o didAdd é o que você quer
            func dataScanner(_ dataScanner: DataScannerViewController, didTapOn item: RecognizedItem) {
                if case .barcode(let barcode) = item {
                    parent.scannedCode = barcode.payloadStringValue ?? ""
                    parent.dismiiss()
                }
            }
        }
}
