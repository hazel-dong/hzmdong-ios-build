import SwiftUI
import WebKit

@main
struct HZMDongApp: App {
    var body: some Scene {
        WindowGroup {
            GameRootView()
                .ignoresSafeArea()
        }
    }
}

struct GameRootView: View {
    @State private var gameLoaded = false

    var body: some View {
        ZStack {
            GameWebView {
                withAnimation(.easeOut(duration: 0.65)) {
                    gameLoaded = true
                }
            }
            .ignoresSafeArea()

            if !gameLoaded {
                LaunchScreenView()
                    .transition(.opacity)
                    .zIndex(1)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct LaunchScreenView: View {
    @State private var titleVisible = false
    @State private var snowMoving = false
    @State private var progress: CGFloat = 0.12

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.08, green: 0.13, blue: 0.23),
                        Color(red: 0.13, green: 0.23, blue: 0.37),
                        Color(red: 0.20, green: 0.34, blue: 0.48)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                // Falling snowflakes
                ForEach(0..<24, id: \.self) { index in
                    Circle()
                        .fill(Color.white.opacity(index.isMultiple(of: 3) ? 0.85 : 0.48))
                        .frame(
                            width: CGFloat((index % 4) + 2),
                            height: CGFloat((index % 4) + 2)
                        )
                        .position(
                            x: CGFloat((index * 47 + 19) % max(Int(geometry.size.width), 1)),
                            y: snowMoving
                                ? geometry.size.height + CGFloat(index * 17)
                                : CGFloat((index * 61) % max(Int(geometry.size.height), 1))
                        )
                        .animation(
                            .linear(duration: Double(5 + index % 5))
                                .repeatForever(autoreverses: false)
                                .delay(Double(index) * 0.13),
                            value: snowMoving
                        )
                }

                VStack(spacing: 18) {
                    Spacer()

                    Text("❄")
                        .font(.system(size: 58))
                        .foregroundStyle(Color.white)
                        .shadow(color: .white.opacity(0.45), radius: 18)

                    Text("一颗小冻")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .opacity(titleVisible ? 1 : 0)
                        .scaleEffect(titleVisible ? 1 : 0.82)
                        .animation(.spring(response: 0.8, dampingFraction: 0.68), value: titleVisible)

                    Text("欢迎来到小小世界")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.82))
                        .opacity(titleVisible ? 1 : 0)
                        .animation(.easeIn(duration: 0.7).delay(0.2), value: titleVisible)

                    Spacer()

                    VStack(spacing: 10) {
                        GeometryReader { barGeometry in
                            ZStack(alignment: .leading) {
                                Capsule()
                                    .fill(Color.white.opacity(0.22))
                                Capsule()
                                    .fill(Color(red: 0.72, green: 0.90, blue: 1.0))
                                    .frame(width: barGeometry.size.width * progress)
                            }
                        }
                        .frame(height: 6)

                        Text("正在加载游戏……")
                            .font(.system(size: 12))
                            .foregroundStyle(Color.white.opacity(0.75))
                    }
                    .padding(.horizontal, 58)
                    .padding(.bottom, 54)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onAppear {
                snowMoving = true
                titleVisible = true
                withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                    progress = 0.88
                }
            }
        }
        .ignoresSafeArea()
    }
}

struct GameWebView: UIViewRepresentable {
    let onGameLoaded: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onGameLoaded: onGameLoaded)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.navigationDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = .black

        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(
                url,
                allowingReadAccessTo: url.deletingLastPathComponent()
            )
        } else {
            webView.loadHTMLString(
                "<html><body style='background:#17243b;color:white;font-family:sans-serif;text-align:center;padding:40px'><h2>Resources/index.html not found</h2></body></html>",
                baseURL: nil
            )
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        private let onGameLoaded: () -> Void
        private var didNotifyLoaded = false

        init(onGameLoaded: @escaping () -> Void) {
            self.onGameLoaded = onGameLoaded
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            guard !didNotifyLoaded else { return }
            didNotifyLoaded = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                self.onGameLoaded()
            }
        }
    }
}
