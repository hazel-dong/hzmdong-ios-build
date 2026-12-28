# 一颗小冻 — iOS 工程骨架

本仓库提供 SwiftUI + WKWebView 的 iOS 容器，以及 GitHub Actions 云端 macOS 未签名构建流程。

## 当前状态
- [x] iOS 工程配置（XcodeGen）
- [x] 本地 HTML 入口占位页
- [x] GitHub Actions 未签名 IPA 打包工作流
- [ ] 实际游戏页面、脚本、字体、音频、图片等离线资源
- [ ] 将真实入口页面接入 `Resources/index.html`
- [ ] 在真实 iPhone 上完成兼容性测试

**当前只是可构建的工程骨架，不是完整游戏，也不包含游戏资源。** 要实现完整离线版，需要将你有权使用的全部资源放入 `Resources/Game/`，并让页面只引用本地文件。不要提交账号密码、签名私钥、证书或其他机密。

## 构建
1. 在 GitHub 仓库的 **Actions** 页面运行 **Build unsigned iOS IPA**，或向 `main` 分支推送提交。
2. 构建成功后，在该次 workflow 的 Artifacts 下载 `HZMDong-unsigned-IPA`。
3. 产物为未签名 IPA；未签名 IPA 不能直接安装到 iPhone，后续需要使用合法的 Apple 开发者签名流程。

## 本地资源目录约定
将自有或已获授权的离线资源放在 `Resources/Game/`，并从 `Resources/index.html` 使用相对路径引用。仓库不预置第三方游戏内容。
