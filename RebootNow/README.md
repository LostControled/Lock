# 一键重启（RebootNow）

面向 TrollStore 的极简 iOS / iPadOS 整机重启工具。

## 使用方式

打开 App 后点击「重启设备」，再在确认框中选择「确认重启」才会执行整机重启；选择「取消」不会执行。

桌面名称：一键重启。使用独立设计的蓝色重启图标。

## 要求

- iOS / iPadOS 16.0 或更新版本
- 通过 TrollStore 安装
- 支持 arm64 设备

## 实现来源

重启 Helper 基于 RebootTools 1.2.1 精简，使用 persona 99 / uid 0 启动独立 helper，并调用 reboot(0)。保留上游 Apache License 2.0，见本目录 LICENSE。

## 构建

GitHub Actions 的 Build RebootNow 自动构建 TIPA；成功后从 Artifacts 下载 RebootNow-tipa。
