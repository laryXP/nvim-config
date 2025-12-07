# My Neovim Configuration ✨

一份精心打磨、追求极致性能与现代开发体验的 Neovim 配置。

[![Made with Lua](https://img.shields.io/badge/Made%20with-Lua-blue.svg?style=for-the-badge&logo=lua)](https://lua.org)
[![Powered by Neovim](https://img.shields.io/badge/Powered%20by-Neovim-green.svg?style=for-the-badge&logo=neovim)](https://neovim.io/)

这是一个基于 [lazy.nvim](https://github.com/folke/lazy.nvim) 进行插件管理的现代化 Neovim 配置，旨在提供一个开箱即用、高度可定制且响应迅速的开发环境。

<!-- 建议在此处添加一张您的 Neovim 界面的截图 -->
<!-- ![screenshot](./screenshot.png) -->

---

## 🌟 特性

*   **⚡️ 极速启动**: 通过 `lazy.nvim` 实现插件的懒加载，启动时间毫秒级。
*   **🧩 现代 UI**: 包含美观的颜色主题和界面增强插件，提供舒适的视觉体验。
*   **🧠 智能感知**: 集成 LSP（语言服务器协议），提供代码补全、定义跳转、悬浮提示和诊断等功能。
*   **🌳 语法高亮**: 使用 Tree-sitter 提供更快速、更精准的语法高亮和代码结构分析。
*   **💅 格式化与校验**: 内置代码格式化工具，保证代码风格一致。
*   **⌨️ 便捷键位**: 预设了一套符合直觉且高效的快捷键（详见下文）。

## 🛠️ 安装

### 依赖

在安装此配置之前，请确保您的系统已安装以下依赖：

1.  **Neovim**: `v0.9.0` 或更高版本。
2.  **Git**: 用于克隆配置和管理插件。
3.  **Nerd Font**: 用于正确显示文件图标和 UI 符号。推荐使用 [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads)。
4.  **构建工具**: 用于编译 Tree-sitter 解析器和部分 LSP。
    *   在基于 Debian/Ubuntu 的系统: `sudo apt-get install build-essential`
    *   在 Arch Linux: `sudo pacman -S base-devel`
    *   在 macOS: `xcode-select --install`
5.  **代码格式化工具**: （可选，但推荐）
    *   例如 `prettier`, `stylua`, `black` 等，可通过 Mason 自动或手动安装。

### 安装步骤

1.  **备份您现有的 Neovim 配置**：
    ```bash
    # 备份您的旧配置
    mv ~/.config/nvim{,.bak}
    # (可选) 备份您的旧插件数据
    mv ~/.local/share/nvim{,.bak}
    mv ~/.local/state/nvim{,.bak}
    mv ~/.cache/nvim{,.bak}
    ```

2.  **克隆此仓库**：
    ```bash
    git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git ~/.config/nvim
    ```
    > 请将 `YOUR_USERNAME/YOUR_REPO.git` 替换为您自己的仓库地址。

3.  **启动 Neovim**：
    ```bash
    nvim
    ```
    `lazy.nvim` 会自动开始同步和安装所有插件。首次启动时，这个过程可能需要几分钟。完成后，重启 Neovim 即可。

## ⌨️ 快捷键

我们使用 `<Space>` (空格键) 作为 `<Leader>` 键。

### 全局

| 快捷键          | 功能                   |
| --------------- | ---------------------- |
| `<Leader>w`     | 保存文件               |
| `<Leader>q`     | 退出当前窗口           |
| `<Leader>x`     | 保存并退出             |
| `<Leader>nh`     | 取消搜索结果高亮       |
| `<Leader>L`     | 打开 Lazy 管理面板     |
| `<Leader>M`     | 打开 Mason 安装面板    |
| `<C-r>`         | 在普通模式下，反向撤销 |

### 窗口管理

| 快捷键           | 功能               |
| ---------------- | ------------------ |
| `<Leader>wv`     | 水平分割窗口       |
| `<Leader>ws`     | 垂直分割窗口       |
| `<Leader>h/j/k/l`| 向左/下/上/右切换窗口 |
| `<Leader>=`      | 平均所有窗口大小   |
| `<Leader>\|`     | 最大化当前窗口     |

### 缓冲区 (Buffer) 管理

| 快捷键 | 功能             |
| ------ | ---------------- |
| `bn`   | 切换到下一个 Buffer |
| `bp`   | 切换到上一个 Buffer |
| `bd`   | 关闭当前 Buffer   |

### 文本操作

| 模式     | 快捷键   | 功能             |
| -------- | -------- | ---------------- |
| 插入模式 | `ei`     | 退出插入模式     |
| 可视模式 | `<C-c>`  | 复制到系统剪贴板 |
| 可视模式 | `<C-x>`  | 剪切到系统剪贴板 |
| 可视/插入模式 | `<C-v>`  | 从系统剪贴板粘贴 |
| 普通/可视模式 | `9`      | 跳转到行尾       |

## 📁 项目结构

```
.
├── init.lua                -- Neovim 配置主入口
├── lazy-lock.json          -- lazy.nvim 插件版本锁定文件
└── lua/
    ├── config/             -- 核心配置
    │   ├── autocmds.lua    -- 自动命令
    │   ├── keymaps.lua     -- 全局快捷键
    │   ├── options.lua     -- Neovim 编辑器选项
    │   └── lazy.lua        -- lazy.nvim 自身配置
    └── plugins/            -- 插件配置
        ├── colorschemes.lua-- 颜色主题
        ├── lsp.lua         -- LSP 相关配置
        ├── treesitter.lua  -- Tree-sitter 配置
        └── ...             -- 其他插件配置
```

## 📦 插件管理

本配置使用 `lazy.nvim` 管理插件。

*   **添加新插件**: 在 `lua/plugins/` 目录下创建一个新的 `.lua` 文件，并按照 `lazy.nvim` 的格式添加插件规格。
*   **更新插件**: 在 Neovim 中运行 `:Lazy sync` 命令来同步和更新所有插件。
*   **查看插件状态**: 运行 `:Lazy` 命令打开管理面板，您可以在此查看所有插件的加载状态、更新或卸载它们。

---
*This README was generated with love for Neovim.*
