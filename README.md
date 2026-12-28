🧊 一颗小冻

一款可以制作、养成和保存专属小冻的互动游戏。你可以自定义小冻的果汁颜色，照顾它的日常生活，也可以保存不同的小冻，随时切换或重新生成。

📱 操作说明

本游戏针对 iPhone 和 iPad 触屏操作设计：

* 轻点：选择物品、打开功能、与小冻互动。
* 按住并拖动：移动可拖动的物品。
* 松开：放下当前拖动的物品。
* 长按：使用游戏中支持长按的交互功能。

🧊 制作小冻

1. 进入冰箱制作界面。
2. 轻点模具，选择制作模具。
3. 轻点果汁，选择制作使用的果汁。
4. 在果汁选择区域自定义果汁颜色。
5. 将模具放回指定位置。
6. 关闭冰箱门，等待约一分钟。
7. 轻点生成的小冻。
8. 按照提示填写小冻名称并选择性别。

🎨 自定义颜色

* 可以选择自己喜欢的颜色。
* 生成的小冻身体会使用选定的颜色。
* 眼睛和其他装饰不受身体颜色设置影响。
* 重新制作小冻时，可以再次选择颜色。

💾 小冻存档

游戏支持保存多个独立的小冻存档。

保存当前小冻

将当前小冻保存为独立存档，方便以后重新使用。

已保存小冻

查看已经保存的小冻，并选择需要恢复的存档。

自动更新当前存档

游戏正常触发保存时，会同步更新当前存档中的小冻状态，包括名称、颜色、养成进度和房间布置等。

重新生成

重新生成一个新的小冻。当前小冻会先保存，不会直接覆盖之前已经保存的小冻。

存档说明

* 存档保存在当前 iOS App 的本地数据中。
* 不同小冻可以分别保存。
* 删除 App 或清除 App 数据可能导致本地存档丢失。
* 建议妥善保管重要存档，避免误删 App。

🏠 日常养成

你可以通过不同的互动方式照顾小冻：

* 🍎 喂食：给小冻提供食物。
* 💧 喝水：及时补充水分。
* 🛁 洗澡：保持小冻清洁。
* 🎮 玩耍：与小冻进行互动。
* 💌 写信：通过信件功能进行交流。
* 🏡 房间：布置和调整小冻的生活空间。

✨ 游戏特色

* iPhone / iPad 触屏交互。
* 自定义小冻身体颜色。
* 多个小冻独立存档。
* 保存、恢复和重新生成小冻。
* 日常照顾与互动养成。
* 房间布置与个性化体验。

⸻

🛠️ iOS IPA 构建说明

本项目支持通过 GitHub 和 Codemagic 云端 macOS 环境构建 iOS IPA，无需自行准备 Mac 电脑。

1. 准备项目文件

确保 GitHub 仓库中包含完整的 iOS 工程文件，例如：

* ios/：iOS 工程目录
* App.swift：App 入口及相关界面代码
* index.html：游戏主页面
* Assets.xcassets/：图片及资源文件
* Info.plist：App 配置信息
* *.xcodeproj 或 *.xcworkspace：Xcode 工程文件
* codemagic.yaml：Codemagic 构建配置（如使用该配置方式）

具体文件和目录以实际工程结构为准。

2. 上传到 GitHub

1. 打开 GitHub App。
2. 进入项目对应的仓库。
3. 上传或替换修改后的项目文件。
4. 保持原有文件夹层级和工程目录结构。
5. 提交本次修改。

注意：不要随意删除 iOS 工程配置文件或资源目录。

3. 配置 Codemagic

1. 打开 Codemagic 网站并登录。
2. 连接存放 iOS 工程的 GitHub 仓库。
3. 选择对应的 iOS 项目。
4. 选择 macOS 构建环境。
5. 检查构建配置、Bundle Identifier 和签名设置。
6. 启动构建任务。

4. 下载 IPA

构建完成后：

1. 进入 Codemagic 构建记录。
2. 找到本次构建任务。
3. 打开 Artifacts（构建产物）。
4. 找到生成的 .ipa 文件。
5. 下载并保存 IPA 文件。

5. IPA 安装说明

IPA 是否能够安装，取决于构建类型和签名情况：

* 未签名 IPA：通常不能直接安装到普通 iPhone，需要后续签名。
* 已签名 IPA：需要使用与设备和签名方式相匹配的安装流程。
* 开发或测试签名：需要满足相应的设备注册和证书配置要求。

6. 更新游戏版本

1. 替换 GitHub 仓库中的 index.html 或其他修改文件。
2. 提交 GitHub 更新。
3. 重新启动 Codemagic 构建。
4. 下载新生成的 IPA。
5. 按照对应签名方式安装更新版本。

注意：仅更新 GitHub 中的 HTML 文件，不会自动修改已经安装在 iPhone 上的 App。需要重新构建 IPA，才能将更新内容打包进新的安装包。

7. 常见构建问题

问题	检查方向
构建失败	检查工程文件和依赖配置
找不到 Xcode 工程	检查工程文件路径
找不到游戏页面	检查 index.html 是否在正确目录
签名失败	检查证书、描述文件和 Bundle Identifier
没有 IPA 文件	检查构建产物配置和构建日志

构建环境： GitHub + Codemagic + 云端 macOS。

输出文件： iOS IPA 安装包。

⸻

📄 开源许可（MIT License）

本项目采用 MIT License（MIT 许可证）进行授权。

在遵守 MIT 许可证条款的前提下，任何人均可：

* 使用本项目代码。
* 复制和分发本项目。
* 修改和改进项目代码。
* 将项目用于个人或商业用途。

使用、复制、修改或分发本项目时，必须保留原始版权声明和 MIT 许可证声明。

本项目按“现状”提供，不提供任何明示或暗示的担保。具体责任限制以 MIT License 条款为准。

MIT License

Copyright (c) 2026 灰泽满 hazel

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the “Software”), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.

⸻

一颗小冻

感谢使用与支持！
