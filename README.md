# METIS 分支迷宮（Branch Maze）

## 關卡編輯器設定

- 目標：Linux 主機
- 映像：`ghcr.io/<GitHub帳號>/metis-git-branch-maze:v1.0.0`（發布後替換帳號）
- 登入使用者：student
- Shell：/bin/bash
- 難度：easy；預估：5m；不需 sudo
- 題數：1；提示：1（建議扣 0.1，待確認）；答案區分大小寫
- 地圖：一間辦公室、一台電腦、一個出口；答對才開門。

### 題目標題：分支迷宮

距離專案驗收只剩五分鐘，組員各自建立了不同的 Git 分支，卻沒人記得正式驗收密碼放在哪裡。

Cho：「驗收快開始了，誰知道正式密碼在哪？」

Martina：「我有留下交接文件，應該在登入功能的分支裡。」

Patty：「我記得有把正式驗收紀錄寫在某次 Commit 裡。」

Ray：「我之前也建立了幾筆測試紀錄，別拿錯了！」

請接手辦公室電腦，進入 `~/project`：

1. 查看專案目前有哪些分支。
2. 找到 Martina 負責的分支，切換過去並閱讀交接文件。
3. 根據正式驗收單編號，查看所有分支的歷史提交紀錄，找出正確的驗收密碼。

請完整輸入 metis 格式的密碼（包含大括號），不必解碼。

### 唯一扣分提示

```bash
cd ~/project
git branch
git switch feature-login
ls
cat handover.txt
git log --all --oneline
```

branch：分支；switch：切換分支；ls（List）：列出檔案；cat（Concatenate）：查看檔案內容；log：提交紀錄；--all：包含所有參照可到達的提交；--oneline：每筆提交以一行顯示。比對交接文件的驗收單編號，不要選錯紀錄。如果進入分頁畫面，按 q 離開。

### 答案（教師設定，不放入玩家題目）

`metis{YnJhbmNoX21hemVfY29tcGxldGVk}`

原始字串：`branch_maze_completed`。只編碼大括號內的字串。

## 本機測試

```bash
docker build -t branch-maze:dev .
docker run --rm -it -u student -w /home/student branch-maze:dev bash
```

在容器內按照提示解題，確認 main 沒有 handover.txt，切換 feature-login 後可讀取，並能從全部提交中找到 QA-7319 的答案。

## 發布

建立公開 GitHub repository `metis-git-branch-maze`，將此資料夾內容推送上去，再建立 tag：

```bash
git init -b main
git add .
git commit -m "Initial branch maze"
git remote add origin https://github.com/<GitHub帳號>/metis-git-branch-maze.git
git push -u origin main
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions 完成後，到 Packages 的 Package settings 確認可見性為 Public，再將 Image 名稱填入 METIS。GitHub 倉庫公開不代表 GHCR package 自動公開。

## 限制

此關卡以找密碼為主，不驗證每條指令是否執行。公開原始碼可直接看見答案；其他 Git 查詢方法也可能取得答案。五分鐘為設計預估，仍須實際試玩。Linux 目標不依賴 CMD 或 ENTRYPOINT。
