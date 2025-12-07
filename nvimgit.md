# Neovim 配置 Git 管理系统设计文档

本文档为您的 Neovim 配置项目提供一套完整、专业的 Git 管理策略。该策略旨在实现版本控制、多设备同步、安全更新和轻松回滚。

## 1. 核心理念

1.  **只追踪“意图”，不追踪“状态”**：我们只将用户编写的配置文件（`.lua` 文件）和定义插件版本的锁定文件（`lazy-lock.json`）纳入版本控制。由插件管理器自动下载和生成的插件代码、缓存、临时文件等“状态”文件则应被忽略。
2.  **主分支的稳定性**：`main` (或 `master`) 分支应始终保持在一个稳定、可用的状态。所有实验性的改动和新插件的测试都应该在特性分支中进行。
3.  **原子化提交**：一次提交应该只包含一个相关的改动。例如，“添加一个新的 LSP 插件”或“修复一个快捷键冲突”，而不是“一堆杂乱的更新”。

## 2. `.gitignore` 文件配置

这是保证仓库干净的关键。在您的项目根目录（`/home/xpr/.config/nvim/`）下，一个健壮的 `.gitignore` 文件应包含以下内容，以排除所有自动生成和本地特有的文件：

```gitignore
# 插件管理器 (lazy.nvim)
/lazy/
/plugin/
/pack/

# Neovim 自动生成文件
*.swp
*.swo
*.swap
*.viminfo

# 缓存和会话文件
.cache/
sessions/

# 编译产物 (如果有使用如 fennel 等)
*.so
*.dll
*.o

# 操作系统生成的文件
.DS_Store
Thumbs.db
Desktop.ini

# 日志和临时文件
*.log
*.tmp
temp/
tmp/

# 本地测试文件 (例如您项目中的 test.html)
test.html

# 本地或私有配置 (如果需要)
# local.lua
```

**说明**:
*   `lazy.nvim` 会将插件下载到特定目录（默认为 `~/.local/share/nvim/lazy/`），`lazy-lock.json` 文件已经记录了所有插件的精确 commit hash，因此无需将插件代码本身提交到仓库。
*   `test.html` 这样的临时文件也应被忽略。

## 3. 分支管理策略

对于个人项目，推荐使用一个简单而高效的 **"Feature Branch"** 工作流。

*   **`main` 分支**: 这是您的主分支，代表了当前最稳定、日常使用的配置。不应直接在此分支上做任何修改。
*   **特性分支 (Feature Branches)**: 当您想进行任何改动时——无论是添加新插件、修改主题，还是重构快捷键——都应该从 `main` 分支创建一个新的特性分支。

    **分支命名惯例**:
    *   `feat/add-cmp-plugin` (添加新功能)
    *   `fix/keymap-conflict` (修复 Bug)
    *   `refactor/organize-lsp` (代码重构)
    *   `chore/update-docs` (非代码性改动)

## 4. 标准工作流程

以下是一个完整的从修改到提交的工作流程示例。

**场景**: 您想添加一个新的代码补全插件。

1.  **确保 `main` 分支是最新且干净的**。
    ```bash
    git switch main
    git pull origin main  # (如果使用了远程仓库)
    ```

2.  **创建新的特性分支**。
    ```bash
    git switch -c feat/add-completion-plugin
    ```

3.  **修改配置文件**。
    *   在 `lua/plugins/` 目录下创建一个新的 `completion.lua` 文件。
    *   在其中添加新插件的 `lazy.nvim` 配置。

4.  **测试配置**。
    *   重新启动 Neovim。
    *   `lazy.nvim` 会自动安装新插件。
    *   测试新插件的功能是否符合预期，是否与其他插件有冲突。

5.  **更新 `lazy-lock.json`**。
    *   一旦插件安装并运行正常，`lazy.nvim` 会自动更新 `lazy-lock.json` 文件以锁定新插件的版本。

6.  **进行原子化提交**。
    *   使用 `git status` 检查变更。您应该会看到修改过的 `.lua` 文件和 `lazy-lock.json`。
    *   将这些文件添加到暂存区。
    ```bash
    git add lua/plugins/completion.lua lazy-lock.json
    ```
    *   编写一个清晰的 Commit Message。推荐使用 **Conventional Commits** 规范。
    ```bash
    git commit -m "feat(completion): add new auto-completion plugin"
    ```
    **Commit Message 示例**:
    *   `feat(lsp): add rust-analyzer support`
    *   `fix(ui): correct color scheme for inactive windows`
    *   `refactor(keymaps): simplify movement key bindings`

7.  **合并到 `main` 分支**。
    *   当您对新功能完全满意后，切换回 `main` 分支并合并您的特性分支。
    ```bash
    git switch main
    git merge --no-ff feat/add-completion-plugin
    ```
    *   `--no-ff` (No Fast-Forward) 会创建一个合并提交，使得您的 Git 历史记录能清晰地看出每次功能的集成，便于追踪和回滚。

8.  **清理**。
    *   删除已经合并的特性分支。
    ```bash
    git branch -d feat/add-completion-plugin
    ```

9.  **推送到远程仓库**。
    *   强烈建议您将此配置仓库推送到 GitHub、GitLab 或其他代码托管平台。这不仅是绝佳的备份，也让您可以在多台设备间轻松同步配置。
    ```bash
    git push origin main
    ```

## 5. 总结

通过遵循以上策略，您的 Neovim 配置仓库将变得：
*   **干净**: 只包含必要的配置文件。
*   **稳定**: `main` 分支始终可用，实验性改动被隔离。
*   **可追溯**: 清晰的提交历史让您能轻松理解每个改动的目的。
*   **可移植**: 可以在任何新机器上通过 `git clone` 和 `lazy.nvim` 快速恢复您的开发环境。
