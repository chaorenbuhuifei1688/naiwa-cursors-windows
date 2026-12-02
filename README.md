# 奶蛙 Naiwa 鼠标光标（Windows）

> 🚀 **网盘高速下载（夸克网盘·更新站）**：<https://pan.quark.cn/s/3d014a7d52dc>
> 永久有效 · 无提取码 · 文件夹分享，后续更新自动同步到同一链接 · 下载后解压双击 `install.bat` 即可使用

![奶蛙光标总览（中英双语）](preview_bilingual.png)

一套原创「奶蛙 Naiwa」主题 Windows 鼠标光标，圆滚滚的奶黄色小青蛙陪你完成每一次点击。🐸

## ✨ 特性

- **17 个状态全覆盖**：正常选择、文本、链接、忙、后台运行、四向缩放、移动、手写、不可用、位置/人员选择等，日常使用无死角
- **七档内嵌尺寸**：每个 `.cur` 内嵌 32 / 48 / 64 / 96 / 128 / 192 / 256 px 七档高清帧，配合系统指针大小调节与高 DPI 缩放都清晰不糊
- **一键安装 / 一键还原**：双击 `install.bat` 立即生效，双击 `uninstall.bat` 恢复 Windows 默认光标，无需管理员权限、不改系统文件
- **适用系统**：Windows 10 / Windows 11
- **开源协议**：MIT，欢迎自由使用与二次创作

## 📦 安装方法

1. 点击仓库右上角 **Code → Download ZIP**（或到 [Releases](../../releases/latest) 下载 `NaiwaCursors-v1.0.zip`）
2. 解压到一个**固定位置**（例如 `D:\NaiwaCursors`）
3. 双击 `install.bat`，光标立即生效

> ⚠️ **注意**：安装后系统光标直接指向解压目录里的 `cursors\` 文件夹，请**不要移动或删除该文件夹**，否则光标会失效。想换位置时，先双击 `uninstall.bat` 还原，移动后再重新安装。

### 还原默认光标

双击 `uninstall.bat` 即可恢复 Windows 默认光标。

### 调节指针大小

Windows 11：**设置 → 辅助功能 → 鼠标指针和触控 → 大小**
Windows 10：**设置 → 轻松使用 → 鼠标指针 → 更改指针大小**

拖动滑块即可放大缩小，七档内嵌尺寸保证各个大小都清晰。

<details>
<summary>手动安装（PowerShell 方式）</summary>

也可以右键 `install.ps1` →「使用 PowerShell 运行」，或在 PowerShell 7 中执行：

```powershell
pwsh -File install.ps1
```

还原对应 `restore.ps1`。脚本原理：写入 `HKCU\Control Panel\Cursors` 各槽位指向 `cursors\` 下的文件，再调用 `SystemParametersInfoW(0x57)` 刷新，仅影响当前用户，无需管理员权限。

</details>

## 🐸 17 状态对照表

| 文件 | Windows 状态 | 说明 |
| --- | --- | --- |
| `Arrow.cur` | 正常选择 | 默认箭头 |
| `Help.cur` | 帮助选择 | 箭头 + 问号 |
| `AppStarting.cur` | 后台运行 | 箭头 + 加载圈 |
| `Wait.cur` | 忙 | 等待 / 加载 |
| `Crosshair.cur` | 精确选择 | 十字准星 |
| `IBeam.cur` | 文本选择 | 文本输入光标 |
| `NWPen.cur` | 手写 | 手写笔 |
| `No.cur` | 不可用 | 禁止符号 |
| `SizeNS.cur` | 垂直调整大小 | ↕ |
| `SizeWE.cur` | 水平调整大小 | ↔ |
| `SizeNWSE.cur` | 对角线调整大小 1 | ↖↘ |
| `SizeNESW.cur` | 对角线调整大小 2 | ↗↙ |
| `SizeAll.cur` | 移动 | 四向移动 |
| `UpArrow.cur` | 备用选择 | 向上箭头 |
| `Hand.cur` | 链接选择 | 小手 |
| `Pin.cur` | 位置选择 | 定位图钉 |
| `Person.cur` | 人员选择 | 人物 |

## 🖼️ 深色底预览

![奶蛙光标深色预览](preview.png)

## 📄 开源协议

[MIT License](LICENSE) © 2026 Naiwa Cursors

欢迎 Star ⭐ / Fork，也欢迎提 Issue 反馈想要的状态或配色！