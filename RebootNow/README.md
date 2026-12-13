# 一键重启（RebootNow）

一个面向 TrollStore 的极简 iOS / iPadOS 整机重启工具。

## 使用方式

安装 TIPA 后，点击桌面上的“一键重启”图标，即调用系统级重启 helper，重启整台设备。没有设置页、菜单或锁屏功能。

## 要求

- iOS / iPadOS 16.0 或更新版本
- 通过 TrollStore 安装
- 支持 arm64 设备

## 实现来源

本项目基于 [RebootTools 1.2.1](https://github.com/DevelopCubeLab/RebootTools/tree/1.2.1) 的整机重启实现进行精简：
- 使用 posix_spawnattr_set_persona_np 设置 persona 99 / uid 0 启动独立 helper。
- helper 调用 reboot(0) 执行整机重启。
- 保留上游 Apache License 2.0 授权与署名要求。

上游作者及项目：DevelopCubeLab / RebootTools。完整许可证见本目录 LICENSE。
