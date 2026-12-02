# Neovim & Kitty 键位手册

> 基于这份 LazyVim 配置（main 分支）+ 已启用的 extras。更新日期：2026-10-13。
> 键位里 `leader` = 空格 Space，`localleader` = 反斜杠 `\`。

## 图例

| 记号 | 含义 |
| --- | --- |
| `leader` | 空格 Space |
| `localleader` | 反斜杠 `\` |
| `C-` / `A-` / `S-` / `M-` | Ctrl / Alt / Shift / Meta(Super) |
| `[x` / `]x` | 上一个 / 下一个 |
| `g…` | 以 `g` 开头的动作 |
| `n` / `x` / `i` / `v` | 普通 / 可视 / 插入 / 可视模式 |

> 忘了键位时按 `leader` + `sk` 会弹出所有键位清单，是这套配置最实用的入口。

---

## 移动与编辑

| 键位 | 说明 |
| --- | --- |
| `j` `k` | 视觉行移动（软折行时按显示行） |
| `A-j` `A-k` | 整行下移 / 上移 |
| `>` `<` | 可视模式缩进 / 反缩进，保持选中 |
| `S-h` `S-l` | 上一个 / 下一个 buffer |
| `[b` `]b` | 上一个 / 下一个 buffer |
| `leader` `bb` | 切换回上一个 buffer |
| `leader` `bd` | 删除当前 buffer |
| `leader` `bo` | 删除其他 buffer |
| `C-s` | 保存文件（所有模式） |
| `leader` `fn` | 新建空文件 |
| `n` `N` | 下一个 / 上一个搜索结果（自动居中） |
| `esc` | 退出并清除搜索高亮、停止 snippet |
| `leader` `ur` | 重绘 / 清除高亮 / 更新 diff |
| `gcc` | 注释 / 取消注释当前行（`gc` 作用于可视选区） |
| `gco` `gcO` | 在下方 / 上方新增一行注释 |

---

## 窗口 · 分屏 · 标签

### 移动与调整（smart-splits · 自定义）

| 键位 | 说明 |
| --- | --- |
| `C-h` `C-j` `C-k` `C-l` | 窗口间移动（Neovim 分屏） |
| `C-Left` `C-Right` `C-Up` `C-Down` | 调整窗口大小 |

### 分屏

| 键位 | 说明 |
| --- | --- |
| `leader` `-` | 在下方水平分屏 |
| `leader` `\|` | 在右侧垂直分屏 |
| `leader` `wd` | 关闭当前窗口 |
| `leader` `wm` | 缩放 / 最大化当前窗口（再按还原） |
| `leader` `uz` | 禅模式 |

### 标签页

| 键位 | 说明 |
| --- | --- |
| `leader` `tab` `tab` | 新建标签页 |
| `leader` `tab` `]` / `[` | 下一个 / 上一个标签页 |
| `leader` `tab` `f` / `l` | 首个 / 最后一个标签页 |
| `leader` `tab` `d` | 关闭标签页 |
| `leader` `tab` `o` | 只保留当前标签，关闭其他 |

---

## 文件 · 缓冲 · 查找

| 键位 | 说明 |
| --- | --- |
| `leader` `space` / `ff` | 查找文件（项目根目录） |
| `leader` `fF` | 查找文件（当前目录 cwd） |
| `leader` `fg` | 查找文件（仅 git 跟踪文件） |
| `leader` `fr` | 最近打开的文件 |
| `leader` `fb` / `,` | 缓冲列表 |
| `leader` `fp` | 项目列表 / 切换项目 |
| `leader` `fc` | 查找配置文件 |
| `leader` `/` / `sg` | 全文搜索 Grep（项目根目录） |
| `leader` `sG` | 全文搜索（当前目录） |
| `leader` `sw` | 搜索当前选中 / 光标下的词 |
| `leader` `sr` | 全局搜索替换（grug-far） |
| `leader` `:` | 命令历史 |
| `leader` `e` / `E` | 文件树（根目录 / 当前目录） |
| `leader` `sk` | 查看所有键位（最实用） |
| `leader` `sh` | 帮助页面 |
| `leader` `sC` | 命令列表 |
| `leader` `sd` | 诊断列表 |
| `leader` `sj` | 跳转历史 |
| `leader` `sm` | 标记列表 |
| `leader` `n` | 通知历史 |

---

## 补全（blink.cmp + Codeium）

> `ai_cmp=true` 已把 Codeium 并入补全菜单，`Tab` 会一并接受 Codeium 建议。

| 键位 | 说明 |
| --- | --- |
| `Tab` | 接受补全 / 下一个 snippet 位置 / 接受 Codeium |
| `S-Tab` | 上一个 snippet 位置 |
| `C-n` / `C-p` | 下一个 / 上一个候选项 |
| `C-y` | 接受当前选中候选 |
| `C-e` | 关闭补全菜单 |
| `C-space` | 手动触发补全 |

---

## LSP · 代码

### 跳转

| 键位 | 说明 |
| --- | --- |
| `gd` | 跳到定义 |
| `gr` | 查找引用 |
| `gI` | 跳到实现 |
| `gy` | 跳到类型定义 |
| `gD` | 跳到声明 |
| `[[` `]]` | 上一个 / 下一个引用 |
| `gai` `gao` | 呼入 / 呼出调用（call hierarchy） |
| `K` | 悬停文档（hover） |
| `gK` | 签名帮助（插入模式为 `C-k`） |

### 操作与重构

| 键位 | 说明 |
| --- | --- |
| `leader` `ca` | 代码操作（code action） |
| `leader` `cr` | 重命名符号 |
| `leader` `cR` | 重命名文件 |
| `leader` `cf` | 格式化当前文件 |
| `leader` `cF` | 格式化注入语言 |
| `leader` `co` | 整理 import |
| `leader` `cc` | 运行 Codelens |
| `leader` `cA` | 源操作（source action） |
| `leader` `cl` | LSP 信息 |
| `leader` `ch` | C/C++ 源文件 ↔ 头文件切换（clangd） |

### 符号与诊断

| 键位 | 说明 |
| --- | --- |
| `leader` `cs` | 文档符号（Trouble 大纲） |
| `leader` `cS` | 引用 / 定义 / 实现（Trouble） |
| `leader` `ss` | 文档符号（picker） |
| `leader` `sS` | 工作区符号 |
| `leader` `cd` | 查看当前行诊断（浮窗） |
| `]d` / `[d` | 下一个 / 上一个诊断 |
| `]e` / `[e` | 下一个 / 上一个错误 |
| `]w` / `[w` | 下一个 / 上一个警告 |
| `leader` `xx` | 诊断列表（Trouble） |
| `leader` `xq` / `xl` | Quickfix / Location 列表 |

---

## AI（Claude Code + Codeium）

> Codeium 已并入补全，这里只列 Claude Code。

| 键位 | 说明 |
| --- | --- |
| `leader` `ac` | 开关 Claude Code |
| `leader` `af` | 聚焦 Claude 窗口 |
| `leader` `ar` | 恢复会话（--resume） |
| `leader` `aC` | 继续会话（--continue） |
| `leader` `ab` | 把当前文件加入 Claude |
| `leader` `as` | 发送选中内容给 Claude（可视模式） |
| `leader` `aa` | 接受 Claude 的 diff |
| `leader` `ad` | 拒绝 Claude 的 diff |

---

## Git

### hunk 与差异（gitsigns）

| 键位 | 说明 |
| --- | --- |
| `]c` / `[c` | 下一个 / 上一个改动块（hunk） |
| `leader` `ghs` | 暂存当前 hunk |
| `leader` `ghr` | 撤销当前 hunk |
| `leader` `ghu` | 撤销 hunk 的暂存 |
| `leader` `ghp` | 行内预览 hunk |
| `leader` `ghb` | 查看当前行责任人（blame） |
| `leader` `ghB` | 查看整个文件的 blame |

### 日志 · 状态 · 浏览

| 键位 | 说明 |
| --- | --- |
| `leader` `gg` / `gG` | 打开 GitUi（根目录 / cwd） |
| `leader` `gs` | Git 状态 |
| `leader` `gd` / `gD` | Git diff（本地 / 相对 origin） |
| `leader` `gb` | 当前行 blame（picker） |
| `leader` `gB` / `gY` | 浏览器打开 / 复制当前行 GitHub 链接 |

> gitui extra 把 `leader gg`/`gG` 指向 GitUi，并移除了默认的 `leader gf`（文件历史）与 `leader gl`（git log）。

---

## 调试 DAP

| 键位 | 说明 |
| --- | --- |
| `leader` `db` | 断点开关 |
| `leader` `dB` | 条件断点 |
| `leader` `dc` | 运行 / 继续 |
| `leader` `da` | 带参数运行 |
| `leader` `dC` | 运行到光标 |
| `leader` `di` | 单步进入 |
| `leader` `dO` | 单步跳过 |
| `leader` `do` | 单步跳出 |
| `leader` `dj` / `dk` | 调用栈下 / 上移 |
| `leader` `dl` | 运行上次配置 |
| `leader` `dP` | 暂停 |
| `leader` `dt` | 终止调试 |
| `leader` `dr` | 打开 / 关闭 REPL |
| `leader` `du` | 打开 / 关闭 DAP UI |
| `leader` `de` | 求值（选中表达式 / 光标） |
| `leader` `ds` | 会话管理 |
| `leader` `dw` | 悬停控件（widgets） |
| `leader` `dPt` | 调试当前方法（Python） |
| `leader` `dPc` | 调试当前类（Python） |

---

## 测试 Neotest

| 键位 | 说明 |
| --- | --- |
| `leader` `tr` | 运行最近的测试 |
| `leader` `tt` | 运行当前文件的测试 |
| `leader` `tT` | 运行全部测试文件 |
| `leader` `tl` | 重新运行上次测试 |
| `leader` `to` | 显示测试输出 |
| `leader` `tO` | 输出面板开关 |
| `leader` `ts` | 测试摘要开关 |
| `leader` `tS` | 停止测试 |
| `leader` `tw` | 文件变化自动重跑（watch） |
| `leader` `ta` | 附加到最近的测试 |
| `leader` `td` | 调试最近的测试 |

---

## 任务 · CMake

### Overseer

| 键位 | 说明 |
| --- | --- |
| `leader` `oo` | 运行任务 |
| `leader` `ow` | 任务列表 |
| `leader` `ot` | 任务操作（重启 / 停止等） |

### CMake 命令（cmake-tools，无默认键位）

| 命令 | 说明 |
| --- | --- |
| `:CMakeGenerate` | CMake 配置 |
| `:CMakeBuild` / `:CMakeQuickBuild` | 构建 / 快速构建 |
| `:CMakeRun` / `:CMakeRunCurrentFile` | 运行 / 运行当前文件 |
| `:CMakeSelectBuildTarget` | 选择构建目标 |
| `:CMakeSelectLaunchTarget` | 选择启动目标 |
| `:CMakeSelectBuildPreset` | 选择预设 |
| `:CMakeSelectBuildType` / `:CMakeSelectKit` | 选择构建类型 / 工具链 |
| `:CMakeStopExecutor` | 停止 |
| `:CMakeClean` | 清理 |

> 完整命令列表在命令行输入 `:CMake` 后用 `Tab` 补全查看。

---

## 注释 · 杂项

| 键位 | 说明 |
| --- | --- |
| `leader` `cn` | 生成注释 / 注解（Neogen） |
| `leader` `ut` | 切换代码上下文（treesitter-context） |
| `leader` `um` | 切换 Markdown 渲染（render-markdown） |
| `leader` `cv` | 选择 Python 虚拟环境（venv-selector） |
| `leader` `st` / `sT` | 列出 TODO / TODO+FIX+FIXME 注释 |
| `[t` / `]t` | 上一个 / 下一个 TODO 注释 |
| `leader` `xt` | TODO 列表（Trouble） |
| `leader` `K` | 查询光标下关键字（keywordprg） |

---

## 开关大全（`leader` `u`）

| 键位 | 说明 |
| --- | --- |
| `leader` `uf` / `uF` | 自动格式化（全局 / 当前缓冲） |
| `leader` `us` | 拼写检查 |
| `leader` `uw` | 折行 |
| `leader` `ul` / `uL` | 行号 / 相对行号 |
| `leader` `ud` | 诊断显示 |
| `leader` `uh` | Inlay hints |
| `leader` `ub` | 深色背景 |
| `leader` `uC` | 切换配色方案 |
| `leader` `ua` | 动画 |
| `leader` `ug` | 缩进线 |
| `leader` `uS` | 平滑滚动 |
| `leader` `uD` | 变暗（非活动行） |
| `leader` `uT` | Treesitter 语法高亮 |
| `leader` `uA` | 标签栏显示 |
| `leader` `uc` | Conceal（隐藏级） |
| `leader` `ui` / `uI` | 检查光标位置 / 语法树 |
| `leader` `dpp` / `dph` | 性能分析 / 高亮分析 |
| `leader` `un` | 清空所有通知 |

---

## 命令速查

| 命令 | 说明 |
| --- | --- |
| `:Lazy` | 插件管理界面 |
| `:Mason` | 安装 LSP / DAP / linter / formatter |
| `:ClaudeCode` | 启动 Claude Code（可加 `--resume` 等） |
| `:VenvSelect` | 选择 Python 虚拟环境 |
| `:OverseerRun` | 运行任务 |
| `:checkhealth` | 检查各插件健康状态 |
| `:KittyScrollbackGenerateKittens` | 生成 kitty-scrollback 的 kitty 配置 |

---

# Kitty 部分

## Kitty 快捷键

> Kitty 默认修饰键 `kitty_mod` = `ctrl+shift`。标「自定义」是本仓库的 kitty.conf 里显式配置的，「默认」是 Kitty 自带未改的。

### 自定义（kitty.conf）

| 键位 | 说明 |
| --- | --- |
| `C-S-t` | 新建标签（带当前目录） |
| `C-S-q` | 关闭标签 |
| `C-S-[` / `C-S-]` | 上一个 / 下一个窗口 |
| `C-S-Enter` | 水平分屏 |
| `C-S-d` | 垂直分屏 |
| `C-S-w` | 关闭窗口 |
| `C-S-Left` / `Right` / `Up` / `Down` | 在相邻窗口间移动 |
| `F1` | 保存会话（可迁移路径） |

### Kitty 默认常用

| 键位 | 说明 |
| --- | --- |
| `C-S-c` / `C-S-v` | 复制 / 粘贴 |
| `C-S-n` | 新建 OS 窗口 |
| `C-S-=` / `C-S--` / `C-S-Backspace` | 字体放大 / 缩小 / 复位 |

### Kitty 配置要点

- 字体 **JetBrainsMono Nerd Font Mono 13**（连字 `+calt +liga +ss13`）
- 光标 beam · 背景透明度 0.9 + 模糊 30 · 回滚 20000 行
- 布局 `splits,stack,tall` · 主题 **Eldritch dark**

---

## Kitty ↔ Neovim 集成

| 配置 | 作用 |
| --- | --- |
| `clipboard_control ...` | OSC 52 剪贴板：SSH 远程时也能互通剪贴板 |
| `shell_integration enabled` | Shell 集成：目录跟踪 / 命令状态 / 光标定位 |

> smart-splits：Neovim 内 `C-hjkl` 由它接管。目前 Kitty 侧用 `ctrl+shift+方向键` 切窗口，与 Neovim 的 `ctrl+hjkl` 不一致。若想两侧统一，在 kitty.conf 加：
>
> ```
> map ctrl+h neighboring_window left
> map ctrl+j neighboring_window down
> map ctrl+k neighboring_window up
> map ctrl+l neighboring_window right
> ```

---

## kitty-scrollback

> 插件已装，但 **kitty.conf 尚未配置触发键**。启用两步：
> 1. Neovim 里运行 `:KittyScrollbackGenerateKittens`
> 2. kitty.conf 加 `map ctrl+shift+h kitty_scrollback_nvim`

### 触发后（粘贴窗口内）的键位

| 键位 | 说明 |
| --- | --- |
| `leader` `y` / `yy` | 复制到系统剪贴板（OSC 52） |
| `C-CR` | 执行粘贴窗口里的内容 |
| `S-CR` | 仅粘贴到 Kitty，不执行 |
| `g?` | 切换底部键位提示栏 |
| `q` | 关闭粘贴窗口 |
| `C-c` | 退出 |
