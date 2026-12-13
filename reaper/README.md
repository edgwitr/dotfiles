# REAPER

## Petit Fours

[プラグインとデモ](petit-fours/README.md) は独立したリポジトリで管理する。
初回はルートで `git submodule update --init --recursive` を実行する。
変更は子でコミットして push し、親で `git add reaper/petit-fours` して参照を更新する。
`reaper/Effects` と `reaper/Examples` は旧パスを維持するリンク。
`reaper/Scripts/live` は [Petit Fours Actions](petit-fours/Actions/README.md) の互換リンク。
[REAPER 本体テーマ](petit-fours/Themes/README.md) は各 Mac で生成して導入する。

## Mac での初回設定

REAPER を終了し、リポジトリのルートで次を実行する。既存の INI は同じ場所に .before-reaper-links 付きでバックアップされる。
別の Mac では先に設定を比較する。キーとマウスはファイル単位で置き換わる。

```sh
home-manager switch -b before-reaper-links --flake .#mac
```

Home Manager は `modules/home-mac.nix` で書き込み可能なシンボリックリンクを作る。
以後は dotfiles 側のファイルを直接編集する。普段の変更に switch や同期コマンドは不要。

| 編集先 | 用途 |
| --- | --- |
| reaper/reaper-kb.ini | キー割り当てと ReaScript 登録。KEY の末尾のコメントは説明用 |
| reaper/reaper-mouse.ini | マウス操作 |
| reaper/reaper.ini | MIDI、レンダー、デバイス、履歴。端末専用で Git 管理外 |
| reaper/Scripts/live/ | ⌘D・⌘E・⌘L・⌘3 の条件分岐 |
| reaper/petit-fours/Effects/ | Petit Fours の JSFX |

INI は REAPER を終了してから編集し、起動時に読み込ませる。アプリからの変更もリンク先に書き戻される。
初回に dotfiles 側の reaper.ini がなければ既存の設定をコピーする。既存設定もない場合だけ reaper.ini.example を使う。
履歴を含む reaper.ini は Git に強制追加しない。アプリの保存でリンクが通常ファイルに置き換わった場合は、
両方の内容を比較して必要な変更を dotfiles に残し、別のバックアップ名で初回設定をやり直す。

## EEL2 の編集

Home Manager は次のディレクトリを REAPER のリソースフォルダにリンクする。
既存の Cockos フォルダはそのまま残す。

| 編集先 | REAPER 内の場所 | 用途 |
| --- | --- | --- |
| Scripts/*.eel | Scripts/dotfiles/ | アクションとして実行する ReaScript |
| Effects/*.jsfx と Effects/*.jsfx-inc | Effects/dotfiles/ | 音声や MIDI を処理する JSFX |

- ReaScript は Actions → Show action list → New action → Load ReaScript で登録する。例の selection.eel は選択したトラックとアイテムの数を表示する。
- JSFX は FX ブラウザで「Petit Fours - Stereo trim」を検索する。表示されない場合は FX リストを更新する。例の trim.jsfx はステレオ信号を最大 36 dB 絞る。初期値は 0 dB。
- リンク作成後はファイルの編集ごとに Nix を再実行する必要はない。スクリプトを再実行するか、読み込んだ JSFX を再読み込みする。

## Live 風のキー操作（Mac）

[Live 12 のショートカット](https://www.ableton.com/en/manual/live-keyboard-shortcuts/)を基に、アレンジメントの編集操作を中心に割り当てる。

| キー | 動作 |
| --- | --- |
| ⌘D | 最後にフォーカスした領域に応じてトラックまたはアイテムを複製 |
| ⌘E | 選択したアイテムを時間選択の両端で分割。範囲がなければ編集カーソルで分割 |
| ⌘J | 選択アイテムを Glue で結合。音声は新しいファイルになる |
| ⌘L | 時間選択、次に選択アイテムの全長を優先してループ。同じ範囲ならオン・オフ |
| 0 | 選択トラックまたはアイテムのミュート反転。MIDI エディタでは選択した MIDI イベント（CC を含む）に適用 |
| ⌘1 / ⌘2 | プロジェクトのグリッド間隔を半分 / 2 倍にする |
| ⌘3 / ⌘4 | 通常と三連の切り替え / スナップの切り替え |
| ⌘T / ⇧⌘T | どちらも REAPER の通常トラックを作成。音源や MIDI 入力は自動設定しない |
| ⇧⌘M | 標準の Insert new MIDI item で作成。時間選択があればその長さを使う |
| Space / ⇧Space | 再生・停止 / 再生・一時停止 |
| F9 | 録音。Mac の設定によっては fn を併用 |

0 以外はメイン画面用。まず空のプロジェクトで ⌘T → 時間選択 → ⇧⌘M → ⌘L と試す。
時間選択を解除してアイテムの途中にカーソルを置き、⌘E で分割できるか確認する。
