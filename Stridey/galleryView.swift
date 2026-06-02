//
//  galleryView.swift
//  Final

import SwiftUI

struct GalleryItem: Identifiable, Equatable {
    let id = UUID()
    let imageName: String
    let caption: String
}

struct galleryView: View {
    let columns = [
        GridItem(.flexible(), spacing: 4),
        GridItem(.flexible(), spacing: 4),
        GridItem(.flexible(), spacing: 4)
    ]

    let photos: [GalleryItem] = [
        .init(imageName: "gallery1", caption: ""),
        .init(imageName: "gallery2", caption: "Snap a photo of something pink.\nJuly 14, 2025 at 12:34 PM\n Fitzroy Gardens"),
        .init(imageName: "gallery3", caption: ""),
        .init(imageName: "gallery4", caption: ""),
        .init(imageName: "gallery5", caption: ""),
        .init(imageName: "gallery6", caption: ""),
        .init(imageName: "gallery7", caption: ""),
        .init(imageName: "gallery8", caption: ""),
        .init(imageName: "gallery9", caption: ""),
        .init(imageName: "gallery10", caption: ""),
        .init(imageName: "gallery11", caption: ""),
        .init(imageName: "gallery12", caption: ""),
        .init(imageName: "gallery20", caption: ""),
        .init(imageName: "gallery14", caption: ""),
        .init(imageName: "gallery15", caption: ""),
        .init(imageName: "gallery16", caption: ""),
        .init(imageName: "gallery17", caption: ""),
        .init(imageName: "gallery18", caption: ""),
        .init(imageName: "gallery19", caption: "")
        
    ]

    @Namespace private var animation
    @State private var selectedPhoto: GalleryItem? = nil
    @State private var showDetail = false

    var body: some View {
        ZStack {
            // Background
            Image("cloudbg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

//            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    ScrollView {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Stride Gallery")
                                .font(.largeTitle)
                                .bold()
                                .padding(.top, 20)
                                .foregroundColor(.black)
                            
                            Spacer().frame(height: 0.5)

                            Text("\(photos.count) photos")
                                .font(.headline)
                                .foregroundColor(.white.opacity(1))
                                
                        }

                        Spacer()
                        
                        HStack(spacing:8) {
                            Button(action: {
                                        // Search action placeholder
                                    }) {
                                        Image(systemName: "magnifyingglass")
                                            .foregroundColor(.white)
                                            .padding(8)
                                            .background(Color.white.opacity(0.15))
                                            .clipShape(Circle())
                                    }

                                    Button(action: {
                                        // Select action placeholder
                                    }) {
                                        Text("Select")
                                            .fontWeight(.semibold)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 8)
                                            .background(Color.white.opacity(0.2))
                                            .foregroundColor(.white)
                                            .cornerRadius(12)
                                            .shadow(radius: 2)
                                    }
                        }
                    }
                    .padding(.top, 28)
                    .padding(.horizontal)

                    Spacer().frame(height: 10) // space between title and grid

                    LazyVGrid(columns: columns, spacing: 4) {
                        ForEach(photos) { photo in
                            GeometryReader { geometry in
                                Image(photo.imageName)
                                    .resizable()
                                    .aspectRatio(1, contentMode: .fill)
                                    .frame(width: geometry.size.width, height: geometry.size.width)
                                    .clipped()
                                    .matchedGeometryEffect(id: photo.id, in: animation)
                                    .onTapGesture {
                                        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                                            selectedPhoto = photo
                                            showDetail = true
                                        }
                                    }
                            }
                            .frame(height: UIScreen.main.bounds.width / 3)
                        }
                    }
                    .padding(.horizontal, 4)
                }
                .padding(.top, 12)
                .padding(.bottom, 1)
            }
//            .safeAreaInset(edge: .bottom) {
//                Color.clear.frame(height: 80)
//            }

            // Photo detail popup
            if let selected = selectedPhoto, showDetail {
                ZStack {
                    Color.black.opacity(0.4)
//                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.easeInOut) {
                                showDetail = false
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                selectedPhoto = nil
                            }
                        }

                    VStack(spacing: 12) {
                        ZStack(alignment: .bottomTrailing) {
                            Image(selected.imageName)
                                .resizable()
                                .scaledToFit()
                                .matchedGeometryEffect(id: selected.id, in: animation)
                                .cornerRadius(20)
                                .shadow(radius: 10)

                            Button(action: {
                                // Share functionality placeholder
                            }) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.title2)
                                    .padding(12)
                                    .background(Color.white.opacity(0.85))
                                    .clipShape(Circle())
                                    .shadow(radius: 4)
                            }
                            .padding()
                        }

                        Text(selected.caption)
                            .font(.headline)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        Button(action: {
                            withAnimation(.easeInOut) {
                                showDetail = false
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                selectedPhoto = nil
                            }
                        }) {
                            Text("Close")
                                .fontWeight(.semibold)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 10)
                                .background(Color.white.opacity(0.8))
                                .foregroundColor(.black)
                                .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(30)
                    .padding(.horizontal, 30)
                    .transition(.scale)
                }
                .zIndex(1)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    galleryView()
}
