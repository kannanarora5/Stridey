import SwiftUI

struct RootTabView: View {
    @State var selectedTab: Int

    var body: some View {
        TabView(selection: $selectedTab) {
            // 1️⃣ HOME TAB — MainView
            MainView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)

            // 2️⃣ GALLERY TAB
            galleryView()
                .tabItem {
                    Image(systemName: "photo.on.rectangle.angled.fill")
                    Text("Gallery")
                }
                .tag(1)

            // 3️⃣ PROGRESS TAB
            progressView()
                .tabItem {
                    Image(systemName: "chart.bar.fill")
                    Text("Progress")
                }
                .tag(2)
        }
        .accentColor(.strideyDeepGreen)  // sets selected item tint
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(Color.strideyCream)

            appearance.stackedLayoutAppearance.normal.iconColor = UIColor.gray
            appearance.stackedLayoutAppearance.selected.iconColor = UIColor(Color.strideyDeepGreen)

            UITabBar.appearance().standardAppearance = appearance

            if #available(iOS 15.0, *) {
                UITabBar.appearance().scrollEdgeAppearance = appearance
            }
        }
    }
}

#Preview {
    RootTabView(selectedTab: 0) // Now you must provide selectedTab!
}
