# dotfiles

For Linux and macOS. 以 `git bare repo` 管理。

## 在新機器上安裝

先裝好 git，並把這台機器的 SSH key 加到 GitHub。

```sh
curl -fsSL https://raw.githubusercontent.com/hhschen/dotfiles/main/.github/bootstrap.sh | sh
```

腳本會執行：

1. 把 repo 以 bare 的方式 clone 到 `~/.local/share/dotfiles`。
2. 列出 `.config/` 和 `.local/` 底下所有設定的選單。有裝 fzf 就用 Tab 多選，沒有的話輸入編號。
3. 把會被覆蓋的既有檔案搬到 `~/.cache/dotfiles-backup-<date>/`。
4. 只 checkout 選到的設定（使用 `git sparse-checkout`）。

用不到的設定就不要選。在 macOS 上，`foot`、`umbriel`、`noctalia` 和 `.local/bin` 裡跟 pacman 有關的腳本都只能在 Linux 上用。

裝完後重開 shell。

若日後要再次選擇，則再跑一次同一個指令，新選的設定會寫進 `$HOME`，取消選的會被移除。改過但還沒 commit 的檔案會保留下來。

## 使用

```fish
dot status                 # 看哪些檔案有變動
dot diff                   # 看變動內容
dot add -u                 # 把已追蹤檔案的變動加入暫存
dot commit -m "訊息"
dot push
```

未追蹤的檔案預設不顯示（`status.showUntrackedFiles no`），所以 `dot status` 只會列出已經被追蹤的檔案。

### 同步

```fish
dot pull                   # 拉下其他機器的變更
dot push                   # 推送本機的 commit
```

### 加入新的設定

```fish
dot add ~/.config/<app>
dot commit -m "feat(<app>): add config"
dot push
```
新增的目錄，會自動出現在 bootstrap 的選單裡。

### 停止追蹤

```fish
dot rm -r --cached ~/.config/<app>   # 停止追蹤，但保留硬碟上的檔案
dot commit -m "chore(<app>): remove config"
```

## 手動設定（不用腳本）

```sh
git clone --bare git@github.com:hhschen/dotfiles.git ~/.local/share/dotfiles
alias dot='git --git-dir=$HOME/.local/share/dotfiles --work-tree=$HOME'
dot config status.showUntrackedFiles no
dot config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*'
dot fetch origin
dot branch --set-upstream-to=origin/main main
dot checkout   # 如果有檔案已經存在會失敗，先把它們搬走
```
