# dotfiles-public

Minimal chezmoi dotfiles - 仅包含 `zshrc` 与 Claude Code 相关配置。

## 结构

```
.
├── .chezmoi.toml.tmpl              # chezmoi 初始化模板（仅 region 提示）
├── .chezmoiignore                  # 忽略 README
├── dot_zshrc                       # → ~/.zshrc
└── dot_config/
    └── zsh/
        └── config.d/
            └── common/
                └── cc.zsh.tmpl     # → ~/.config/zsh/config.d/common/cc.zsh
```

## 使用

```sh
chezmoi init --apply https://github.com/yanickxia/dotfiles-public.git
```

or 

```sh
sh -c "$(curl -fsLS https://get.chezmoi.io)" -- init --apply https://github.com/yanickxia/dotfiles-public.git
```



初始化时会提示选择 `region`（`cn` 或 `global`），用于 `cc.zsh.tmpl` 选择火山方舟 API 的 endpoint。

## 依赖

- [oh-my-zsh](https://ohmyz.sh/)（`dot_zshrc` 使用 `ys` 主题及 `chezmoi`/`git` 插件）
- [chezmoi](https://www.chezmoi.io/)
- `claude`（Claude Code CLI，供 `cc.zsh` 中的 alias 调用）