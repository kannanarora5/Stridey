import SwiftUI
import MapKit
import UIKit
import HealthKit

struct ActivityView: View {
    var selectedLocation: Garden
    @EnvironmentObject var viewModel: GardenViewModel
    
    let healthManager = HealthManager()
    @StateObject private var locationManager = LocationManager()
    
    @State private var isCameraOn = false
    @State private var isShowingPhotoLibrary = false
    @State private var selectedImage: UIImage? = nil
    
    @State private var stepCount: Int = 0
    @State private var distance = 0.0
    
    @State private var isRunning = false
    @State private var timeElapsed: Int = 0
    @State private var timer: Timer? = nil
    //@State private var iconName = "play.fill"
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631), // Melbourne example
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    private var formattedTime: String {
        let hours = Int(timeElapsed) / 3600
        let minutes = Int(timeElapsed) % 3600 / 60
        let seconds = Int(timeElapsed) % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
    
    @State private var navigateToReward = false
    
    
    
    //body of the code
    
    //newly added line 😳
    @State private var navigateToStatus = false
    var body: some View {
//        NavigationStack {
            ZStack {
                //cream: Color(red: 0.937, green: 0.898, blue: 0.847)
                //green: Color(red: 0.651, green: 0.635, blue: 0.416)
                //black: Color(red: 0.055, green: 0.153, blue: 0.145)
                //blue: Color(red: 0.651, green: 0.812, blue: 0.886)
                //brown: Color(red: 0.761, green: 0.651, blue: 0.549)
                
                Color(red: 0.616, green: 0.769, blue: 0.710)
                    .ignoresSafeArea()
                //            Image("cloudbg")
                //                .resizable()
                //                .scaledToFill()
                //                .ignoresSafeArea()
                VStack(spacing: 20) {
                    Spacer()
                    
                    Text("Carlton Gardens")
                        .font(.system(size: 36))
                        .fontWeight(.semibold)
                        .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                    Text("Photograph a bee or an insect at work")
                    // Later: show path from current location to garden.coordinate
                    
                    
                    //link with Marco page
                    
                    //                Map(coordinateRegion: $region)
                    //                    .frame(width: 330, height: 380)
                    //                    .cornerRadius(15)
                    
                    Map {
                        
                    }
                    .frame(width: 330, height: 380)
                    .cornerRadius(15)
                    
                    HStack {
                        Spacer()
                        
                        Button(action: {
                            isCameraOn = true
                        }) {
                            Image(systemName: "camera")
                                .font(.system(size: 28))
                                .fontWeight(.bold)
                                .foregroundColor(Color(red: 0.282, green: 0.506, blue: 0.118))
                            //.foregroundStyle(Color(red: 0.937, green: 0.898, blue: 0.847))
                            //.foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                        }
                        .sheet(isPresented: $isCameraOn) {
                            ImagePicker(sourceType: .camera, selectedImage: $selectedImage)
                        }
                        
                        Spacer()
                        
                        Button(action: {
                            isShowingPhotoLibrary = true
                        }) {
                            Image(systemName: "photo.on.rectangle")
                                .font(.system(size: 28))
                                .fontWeight(.bold)
                                .foregroundColor(Color(red: 0.282, green: 0.506, blue: 0.118))
                            //.foregroundStyle(Color(red: 0.937, green: 0.898, blue: 0.847))
                        }
                        .sheet(isPresented: $isShowingPhotoLibrary) {
                            ImagePicker(sourceType: .photoLibrary, selectedImage: $selectedImage)
                        }
                        
                        Spacer()
                    }
                    
                    Text(String(formattedTime))
                        .font(.system(size: 48))
                        .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                    //这里也要注意一下。这是timer☝️
                    
                    
                    HStack {
                        Spacer()
                        VStack {
                            Text("\(stepCount)")
                                .font(.system(size: 28))
                                .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                            Text("Step Count")
                                .font(.caption)
                                .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                        }
                        .onAppear {
                            healthManager.requestAuthorization { success in
                                if success {
                                    healthManager.getTodayStepCount { steps in
                                        self.stepCount = steps
                                    }
                                }
                            }
                        }
                        
                        Spacer()
                        //method 1:
                        
                        Button(action: toggleTimer) {
                            Image(systemName: isRunning ? "pause.fill" : "play.fill")
                                .font(.system(size: 28))
                                .foregroundColor(Color(red: 0.282, green: 0.506, blue: 0.118))
                        }
                        .padding(.leading, 15)
                        
                        // method 2: using 2 buttons
                        
                        //                    if iconName == "play.fill" {
                        //                        Button {
                        //                            startTimer()
                        //                            iconName = "pause.fill"
                        //                        } label: {
                        //                            Image(systemName: iconName)
                        //                                .foregroundStyle(Color(red: 0.651, green: 0.635, blue: 0.416))
                        //                        }
                        //                    }else {
                        //                            Button {
                        //                                startTimer()
                        //                                iconName = "play.fill"
                        //                            } label: {
                        //                                Image(systemName: iconName)
                        //                                    .foregroundStyle(Color(red: 0.651, green: 0.635, blue: 0.416))
                        //                            }
                        //                        }
                        
                        
                        Spacer()
                        
                        VStack {
                            Text(String(format: "%.1f m", distance))
                                .font(.system(size: 28))
                                .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                            Text("Distance")
                                .font(.caption)
                                .foregroundStyle(Color(red: 0.055, green: 0.153, blue: 0.145))
                        }
                        .onAppear {
                            locationManager.startUpdatingLocation()
                        }
                        .onDisappear {
                            locationManager.stopUpdatingLocation()
                        }
                        
                        Spacer()
                    }
                    
                    //Spacer()
                    Button(action: {
                        isRunning = false
                        finishWalk()
                        navigateToStatus = true
                    }) {
                        Text("Finish")
                            .font(.system(size: 24))
                            .fontWeight(.semibold)
                            .foregroundStyle((Color(hex: "0E2725")))
                            .padding(.horizontal, 40)
                            .padding(.vertical, 10)
                            .background((Color(hex: "EFE5D8")))
                        //.background(Color(red: 0.937, green: 0.898, blue: 0.847))
                            .cornerRadius(10)
                    }
                    .padding(.bottom)
                    
                    // Invisible NavigationLink triggered by navigateToStatus
                    NavigationLink(destination: StatusView(), isActive: $navigateToStatus) {
                        EmptyView()
                    }
                }
                .navigationTitle("Activity")
                
                Spacer()
                
            }
            .navigationBarHidden(true)
        }
//    }
    
    private func startTimer() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            DispatchQueue.main.async {
                timeElapsed += 1
            }
        }
    }
    
    private func stopTimer() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    private func toggleTimer() {
        if isRunning {
            stopTimer()
        } else {
            startTimer()
        }
    }
    
    func finishWalk() {
        timer?.invalidate()
    }
    
}


//    NavigationLink(destination: RewardView(), isActive: $navigateToReward) {
//        EmptyView()
//    }

#Preview {
    ActivityView(selectedLocation: Garden(
        id: UUID(),
        name: "Preview Garden",
        coordinate: CLLocationCoordinate2D(latitude: -37.81, longitude: 144.96)
    ))
}


