#! /bin/bash

echo -e "-------------------- 开始部署 --------------------"

git submodule update --remote --merge source/_posts

time=$(date "+%Y%m%d%H%M%S")

git add .
git commit -m "$time"
git push -u origin main

echo -e "------------------- 上传完成 -------------------"

exec /bin/bash