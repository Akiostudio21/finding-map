# 找人地图 FAQ

腾讯广告游戏行业内部找人指南，部署在 GitHub Pages。

## 使用

直接访问站点即可，需要密码访问。

## 维护

数据源：企微智能表格（找人地图FAQ - 重整版）

更新流程：
1. 在企微表格里增删改
2. 本地跑 `python3 ../sync.py && cp ../../找人地图FAQ.html ./index.html`
3. `git add -A && git commit -m "update" && git push`

或一键脚本：`./publish.sh`
