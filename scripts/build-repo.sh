#!/bin/bash
set -eu
repo=${1:?repository path required}
mkdir -p "$repo"
git init -q -b main "$repo"
cd "$repo"
git config user.name Cho
git config user.email cho@company.example
printf '# Company portal\nInternal development project.\n' > README.md
git add README.md
git commit -qm 'Initialize portal project'
git switch -qc feature-login
git config user.name Martina
git config user.email martina@company.example
cat > handover.txt <<'NOTE'
【Martina 的交接紀錄】
Cho 要的是正式驗收單，不是測試或草稿。
正式驗收單編號：QA-7319。
Patty 和 Ray 都曾留下驗收紀錄，但我忘了在哪個分支。
記得用正式編號比對，不要只看最新一筆。
請搜尋所有分支的提交訊息，以編號比對正確的 metis 密碼。
NOTE
git add handover.txt
git commit -qm 'Add login handover notes'
git switch -q main
git switch -qc feature-db
git config user.name Patty
git config user.email patty@company.example
printf 'Database migration checklist\n' > database.txt
git add database.txt
git commit -qm 'QA-7319 final acceptance: metis{YnJhbmNoX21hemVfY29tcGxldGVk}'
git switch -q main
git switch -qc feature-ui
git config user.name Ray
git config user.email ray@company.example
printf 'UI prototype\n' > ui.txt
git add ui.txt
git commit -qm 'QA-7318 acceptance: metis{dWlfdGVzdA==}'
printf 'UI preview updated\n' >> ui.txt
git add ui.txt
git commit -qm 'QA-7320 acceptance: metis{ZHJhZnRfb25seQ==}'
git switch -q main
git config --unset user.name
git config --unset user.email
