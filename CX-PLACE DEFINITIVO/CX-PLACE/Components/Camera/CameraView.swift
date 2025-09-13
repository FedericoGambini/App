//
//  CameraView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 06/05/25.
//

import SwiftUI
import MijickCamera

struct CameraView: View {
    @Binding var capturedImage: UIImage?
    @Binding var isPresented: Bool
    var body: some View {
        VStack {
            MCamera()
                .onImageCaptured{ image, controller in
                    print("Image captured: \(image)")
                    capturedImage = image
                    controller.closeMCamera()
                    //isPresented.toggle()
                }
                .setCloseMCameraAction {
                    isPresented = false
                }
                .startSession()
        }
    }
}

