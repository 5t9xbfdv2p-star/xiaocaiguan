# 小财罐 · 收入记账本

一个**单文件、完全离线、无任何外部依赖**的网页版收入记账 App。
国内网络可直接使用：不加载任何 CDN、字体或统计脚本。

## 打开方式

**方式 A：直接双击 `index.html`**（最简单，发给朋友也能用）

**方式 B：本地服务（推荐，持久化更稳定）**

```bash
./start.sh          # 自动打开 http://127.0.0.1:8080
```

启动后同一 WiFi 下的手机可访问：`http://<你的内网IP>:8080`（脚本会打印）。
桌面也可双击 `启动小财罐.command` 一键启动。

## 功能

- 记一笔收入：金额（¥ 人民币）、分类、日期、备注
- 分类：代打 / 陪玩 / 直播礼物 / 卖号·装备 / 其他
- 按月汇总：本月总收入、笔数、日均、环比上月
- 图表：近 6 个月柱状图、分类占比环形图
- 明细：按日期分组，可按分类筛选，支持修改 / 删除
- 导出：CSV（Excel 可直接打开）、JSON 备份

## 数据说明

- 数据只存在你这台设备的浏览器 `localStorage` 中，不上传任何服务器。
- 换浏览器 / 清理浏览器数据会丢失，请定期「备份」导出 JSON。
- 金额按「分」存储，避免浮点误差。
- 货币固定为人民币（CNY / ¥）。

## 文件结构

```
income-tracker/
├── index.html   # 整个 App（HTML + CSS + JS，无外部依赖）
├── start.sh     # 本地服务启动脚本
└── README.md
```

## 发给朋友

直接把 `index.html` 发过去即可，双击就能用。
如果对方浏览器不允许本地文件使用存储（少见），让对方用 `start.sh` 或在任意静态服务器上打开。


## 常驻部署（推荐）

已通过 macOS `launchd` 注册为常驻服务：

- 开机自动启动，进程崩溃 5 秒内自动重启
- 配置文件：`~/Library/LaunchAgents/com.jerryhuang.xiaocaiguan.plist`
- 服务脚本：`serve.py`（强制 `no-store`，改版后手机不会读到旧缓存）
- 日志：`server.log`

### 访问地址

- 本机：`http://127.0.0.1:8080`
- 同一 WiFi 的手机：`http://JerrydeMacBook-Pro.local:8080`（IP 变了也不受影响）

### 常用命令

```bash
# 看状态
launchctl print gui/$(id -u)/com.jerryhuang.xiaocaiguan | grep -E "state|pid"
# 重启
launchctl kickstart -k gui/$(id -u)/com.jerryhuang.xiaocaiguan
# 停止/卸载
launchctl bootout gui/$(id -u)/com.jerryhuang.xiaocaiguan
# 看日志
tail -n 50 ~/income-tracker/server.log
```

### 已知限制

- 手机必须与电脑在同一 WiFi；电脑需保持开机（可睡眠，但合盖断网则打不开）
- iOS 主屏幕图标会把地址固定下来；更换地址后需要删除旧图标重新添加
