# dotfiles

## Mac で初めて反映する場合

リポジトリのルートで実行する。分割直後は、新しいファイルを Git が認識できるようにする。すでに登録済みならこの手順は不要。

```sh
git add -N modules archive/editors bin/sh/check-nix.sh
```

まずロック済みの構成を検証し、Mac 用のビルドを確認する。

```sh
bin/sh/check-nix.sh
nix build --no-link --no-update-lock-file .#homeConfigurations.mac.activationPackage
nix build --no-link --no-update-lock-file .#darwinConfigurations.mini.system
```

Ghostty は Mac 標準の設定ファイルを Home Manager で管理する。初回は手元のファイルを確認し、必要な設定があれば `modules/home-mac.nix` に移す。
現在の設定はフォント指定のみ。初回の切り替えでは既存ファイルをバックアップする。
同名のバックアップがある場合は別の拡張子を使う。

```sh
cat "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
home-manager switch -b before-home-manager --flake .#mac
```

次回からは `home-manager switch --flake .#mac` で反映できる。
macOS や Homebrew の変更を反映するときは別途 `sudo darwin-rebuild switch --flake .#mini` を実行する。

新しいログインシェルで `type -a uv uvx vim nvim` を実行し、Nix プロファイルが先頭になっていることを確認する。
Homebrew と `~/.local/bin` に残る uv は自動削除しない。
この変更以前にコメントアウトされていた tmux と direnv は無効のままなので、切り替え後も使う場合は事前に `modules/home.nix` で有効にする。

## 設定の編集先

| 対象 | ファイル |
| --- | --- |
| ホスト構成・入力・互換性設定 | `flake.nix` |
| Vim・Neovim のパッケージ | `modules/editors.nix` |
| Vim の設定 | `vim/vimrc` → `~/.vimrc` |
| Neovim の設定 | `nvim/init.lua` → `~/.config/nvim/init.lua` |
| 共通の CLI・Zsh・Git | `modules/home.nix`、`zsh/`、`git/` |
| Ghostty・Karabiner | `modules/home-mac.nix` |
| macOS・Homebrew | `modules/darwin.nix` |
| Linux デスクトップのユーザー設定 | `modules/home-linux.nix` |
| NixOS・Lenovo・WSL | `modules/nixos.nix`、`modules/desktop.nix`、`modules/hardware.nix`、`modules/wsl.nix` |

Vim は標準機能のみ。Neovim は Tokyo Night だけを追加し、Zsh の `v` で起動する。
旧構成は `archive/editors/` に保存してあり、起動時には読み込まない。
Karabiner はアプリから書き込めるように `~/.local/dotfiles/karabiner` を参照する。

## 依存関係の更新

```sh
bin/sh/check-nix.sh --update
git diff -- flake.lock
```

公開入力を一時ディレクトリで更新する。非公開の `certs` は固定する。
Home Manager の mac・lnx・wsl、nix-darwin の mini、NixOS の lenovo・wsl・wsldkr を評価し、
全件成功した場合だけ `flake.lock` を置き換える。wsldkr には certs のキャッシュまたは SSH アクセスが必要。
評価後に利用する環境のビルドを確認する。更新時に `stateVersion` を自動で引き上げる必要はない。

検証スクリプトは Git 登録前のモジュールも含め、構成に使うファイルだけをコピーする。
新たに modules 外のファイルを参照するときはコピー対象にも追加する。

## REAPER

[REAPER のリンク設定と EEL2・JSFX の編集](reaper/README.md)
