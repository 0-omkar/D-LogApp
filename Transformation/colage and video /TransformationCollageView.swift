//
//  TransformationCollageView.swift
//  phoniexV1.0
//
//  Created by SDC-USER on 23/02/26.
//

import SwiftUI
@available(iOS 17.0, *)

struct TransformationCollageView: View {
    @Environment(\.dismiss) var dismiss

    let imageNames = (1...30).map { "day\($0)" }
 
    let columns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]
    
    @State private var selectedImage: SelectedImage?
    @State private var showingTimeLapse = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Journey")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Button {
                                showingTimeLapse = true
                            } label: {
                                ZStack {
                                  
                                    Image(imageNames.last ?? "day1")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 220)
                                        .frame(maxWidth: .infinity)
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .fill(Color.black.opacity(0.4))
                                        )
                                    
                                    VStack(spacing: 8) {
                                        Image(systemName: "play.circle.fill")
                                            .font(.system(size: 54))
                                            .foregroundColor(.white)
                                            .shadow(radius: 4)
                                        
                                        Text("Play Time-Lapse")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                  
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Daily Captures")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                            
                            LazyVGrid(columns: columns, spacing: 8) {
                                ForEach(imageNames, id: \.self) { imageName in
                                    GeometryReader { geo in
                                        Image(imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: geo.size.width, height: geo.size.width)
                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                            .contentShape(Rectangle())
                                            .onTapGesture {
                                                selectedImage = SelectedImage(name: imageName)
                                            }
                                    }
                                    .aspectRatio(1, contentMode: .fit)
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("Transformation")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .tint(.orange)
                }
            }
     
            .fullScreenCover(isPresented: $showingTimeLapse) {
                if #available(iOS 17.0, *) {
                    TimeLapsePlayerView(imageNames: imageNames)
                } else {
                    // Fallback on earlier versions
                }
            }
         
            .fullScreenCover(item: $selectedImage) { item in
                FullScreenImageView(imageName: item.name)
            }
        }
        .preferredColorScheme(.dark)
    }
}
