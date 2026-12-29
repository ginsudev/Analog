import SwiftUI
import GSCore

struct RootView: View {
    @StateObject private var preferenceStorage = PreferenceStorage()
    @StateObject private var headerViewModel: GSCore.HeaderView.ViewModel = .init(title: "Analog", version: "v2.0.2", author: .ginsu)
    
    var body: some View {
        ZStack {
            Colors.formBackground
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 25) {
                    headerView
                    enableButton
                    sections
                    respringButton
                    Spacer()
                    CopywriteView()
                }
                .padding()
            }
        }
    }
    
    private var headerView: some View {
        HeaderView(viewModel: headerViewModel)
    }
    
    private var enableButton: some View {
        PreferenceCell(cell: .enabled(isEnabled: $preferenceStorage.isEnabled))
    }
    
    private var sections: some View {
        DetailedNavigationLinkGroupView(links: [
            DetailedNavigationLink(cell: .appearance) {
                AnyView(
                    AppearanceView()
                        .environmentObject(preferenceStorage)
                )
            }
        ])
    }
    
    private var respringButton: some View {
        Button {
            DeviceService().respring()
        } label: {
            PreferenceCell(cell: .respring)
        }
    }
}
