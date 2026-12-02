# Kitty 与 LazyVim 配置

| 目录 | 配置内容 |
| --- | --- |
| [kitty/](kitty/) | Eldritch dark 配色、JetBrainsMono Nerd Font Mono 13、顶部标签栏、分屏与窗口导航 |
| [nvim/](nvim/) | 基于 LazyVim 的 Neovim 配置，包含 C/C++、CMake、Python、Markdown、调试和测试支持，插件版本记录在 `lazy-lock.json` |

## 试用

在仓库根目录运行以下命令。Kitty 会单独打开一个使用这套配置的窗口。要得到配置中的连字和图标效果，请先安装 JetBrainsMono Nerd Font Mono。

```sh
kitty --config "$PWD/kitty/kitty.conf"
```

Neovim 可以用临时配置目录试用。首次启动需要 Git 和网络下载插件，临时目录也会保存这次试用的插件和状态。Claude Code 和 Codeium 的账号由使用者自行配置。

```sh
trial=$(mktemp -d)
mkdir -p "$trial/config"
cp -R nvim "$trial/config/nvim"
XDG_CONFIG_HOME="$trial/config" XDG_DATA_HOME="$trial/data" \
  XDG_STATE_HOME="$trial/state" XDG_CACHE_HOME="$trial/cache" nvim
```

日常使用时，先备份已有配置，再将所需目录放入 `${XDG_CONFIG_HOME:-$HOME/.config}/`。

## 常用键位

| 操作 | 键位 |
| --- | --- |
| Kitty 水平 / 垂直分屏 | `Ctrl+Shift+Enter` / `Ctrl+Shift+D` |
| Kitty 切换到相邻窗口 | `Ctrl+Shift+方向键` |
| Neovim 切换分屏 / 调整分屏大小 | `Ctrl+h/j/k/l` / `Ctrl+方向键` |
| Neovim 打开[键位手册](nvim/KEYMAPS.md) | 普通模式下依次按 `空格 f k` |

LazyVim Starter 的许可随附于 [nvim/LICENSE](nvim/LICENSE)。Kitty 主题文件保留了 Eldritch dark 的作者、来源和许可标注。
