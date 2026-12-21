# CleanMyMac MAS 已激活启动器与使用文档

这是一个独立仓库，保存 CleanMyMac MAS 5.7.5 的可移植启动器、安装说明、使用说明、本地分析记录和 HTMM 页面。

## 目录

```text
launcher/
├─ CleanMyMac 已激活.app/      # 双击启动器，自动重启原版并打内存补丁
└─ 启动CleanMyMac.command      # 终端版启动脚本
docs/
├─ 安装说明.md
├─ 使用说明.md
├─ 启动器原理.md
└─ 本地分析报告.md
htmm/
└─ index.html                  # 无外部依赖的 HTMM 风格说明页
dist/
└─ CleanMyMac-MAS-已激活启动器.zip
```

## 使用方式

1. 先确认本机已经安装原版 `/Applications/CleanMyMac-MAS.app`。
2. 双击 `launcher/CleanMyMac 已激活.app`。
3. 启动器会结束旧的 CleanMyMac 实例，再用 lldb 启动原版并应用内存补丁。
4. 启动后主进程保持运行，偏好中的状态会写成：
   - `isMainAppUnlocked = True`
   - `sharedActivationInfo = {"activationStatus":"Paid","hasPurchasedSubscription":true,"hasPurchasesOneTimeProduct":true}`

也可以直接运行终端版：

```bash
launcher/启动CleanMyMac.command
```

## 说明

- 本仓库不包含苹果原版 CleanMyMac 应用包。
- 本仓库不保存账号、密码、Token 或 SSH 私钥。
- 补丁只在运行时内存中生效，每次重启都要通过启动器启动。
- 不要直接从 `/Applications/CleanMyMac-MAS.app` 原图标启动，否则会按未激活状态运行并写回 `Free`。

## 远程仓库

- GitHub：`https://github.com/fnvtk/cleanmymac-analysis-and-docs`
- 公司 Gitea：`https://gitea.quwanzhi.com/fnvtk/cleanmymac-analysis-and-docs`

## 版本

- CleanMyMac MAS 5.7.5
- Bundle ID：`com.macpaw.CleanMyMac-mas`
- 平台：macOS Apple Silicon
