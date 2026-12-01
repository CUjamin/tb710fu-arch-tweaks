# TB710FU Arch Tweaks

联想 TB710FU（小新 Pad Pro GT，SM8650）的 Arch Linux 优化与修复集合。

> 非官方社区项目，使用风险自负。  
> 本仓库只包含脚本和配置，不包含厂商固件、专有二进制、设备序列号或个人信息。

## 测试环境

- 设备：Lenovo TB710FU（SM8650）
- 系统：Arch Linux ARM
- 内核：`7.2.6-tb710fu`（机型专用内核）
- 桌面：GNOME / GDM
- systemd：262

其他内核或桌面版本可能需要调整路径、服务名或模块名。

## 可用修复

| 修复 | 问题 | 状态 |
|---|---|---|
| [`keyboard-suspend`](fixes/keyboard-suspend/) | pogo 键盘 `lenovo_keyboard` 的 UART/LCD 错误导致 suspend 失败，报 `Device or resource busy` | 已测试 |

每个修复都是独立目录，自带安装、验证和回滚说明。

## 目录结构

```text
.
├── README.md
├── LICENSE
├── docs/
│   └── TESTING.md
├── fixes/
│   └── keyboard-suspend/
│       ├── README.md
│       ├── install.sh
│       ├── uninstall.sh
│       ├── verify.sh
│       └── tb-keyboard
└── templates/
    └── fix/
        └── README.md
```

## 约定

- 每个问题放在 `fixes/<slug>/` 下，一个目录只解决一个问题。
- `<slug>` 使用小写 kebab-case。
- 每个修复必须有 `README.md`，写清问题、适用范围、安装、验证和回滚。
- 安装/卸载/验证脚本放在对应修复目录内。
- 不要把完整系统日志、个人路径、IP、用户名、序列号、MAC 地址提交进仓库。
- 不要提交厂商固件或专有二进制文件。
- 修复应尽量可回滚，避免直接改不可恢复的系统状态。

## 安装某个修复

先阅读对应目录的 README，再运行安装脚本：

```bash
cd fixes/keyboard-suspend
sudo ./install.sh
```

验证：

```bash
./verify.sh
```

回滚：

```bash
sudo ./uninstall.sh
```

有些修复还需要桌面设置（例如 GNOME 自动休眠），这些步骤会写在对应 README 里，不会由安装脚本偷偷修改。

## 新增修复

1. 创建 `fixes/<slug>/`。
2. 复制 `templates/fix/README.md`，按模板填写。
3. 只加入必要的最小脚本/配置。
4. 尽量提供 `install.sh`、`uninstall.sh`、`verify.sh`。
5. 提交前做脱敏检查。
6. 把新修复加入上面的“可用修复”表格。

## 脱敏检查

提交前确认没有：

- IP 地址、主机名、用户名、个人 home 路径
- 设备序列号、MAC 地址、蓝牙标识
- 包含个人数据的完整 `dmesg` / `journalctl`
- 可能识别具体设备的精确电池历史
- 指向本机私有诊断报告的链接

日志请截取短小、通用的片段，不要贴完整日志。

## English

Community-maintained Arch Linux tweaks for the Lenovo TB710FU
(Xiaoxin Pad Pro GT, SM8650). Unofficial; use at your own risk. The repository
contains scripts/configuration only, with no vendor firmware, proprietary
binaries, serial numbers, or personal data.

## License

MIT。见 [LICENSE](LICENSE)。
