# Lenovo TB710FU pogo 键盘 suspend 修复

> 适用：Lenovo TB710FU（SM8650）  
> 系统：Arch Linux / 内核 `7.2.6-tb710fu`  
> 作用：解决 pogo 键盘接着时无法 suspend 的问题

## 问题

pogo 键盘接着时，`lenovo_keyboard` 的 UART/LCD suspend 回调失败：

```text
[lenovo_KB-err][lenovo_kb_read:494] get no reply data
[lenovo_KB-err][lenovo_kb_set_software_power:643] fail ret:0xffffffff status:0
[lenovo_KB-err][lenovo_kb_lcd_work:701] lcd on/off set software power on/off err!
```

导致：

```text
Failed to put system to sleep. System resumed again: Device or resource busy
```

也就是键盘接着时无法 suspend，熄屏后系统仍然保持唤醒，待机耗电明显增加。

## 解决方式

使用一个 **systemd sleep hook**，不是后台程序：

- suspend 前执行 `modprobe -r lenovo_keyboard`
- resume 后执行 `modprobe lenovo_keyboard`

这样内核 suspend 时不再进入有问题的键盘驱动回调；唤醒后重新加载驱动，键盘和触控板恢复。

脚本：本目录的 `tb-keyboard`。

## 安装

systemd 262 实际从 `/usr/lib/systemd/system-sleep/` 读取 hook；放在 `/etc/systemd/system-sleep/` 不会执行。

```bash
sudo install -m 755 tb-keyboard /usr/lib/systemd/system-sleep/tb-keyboard
```

也可以直接运行本目录的安装脚本：

```bash
sudo ./install.sh
```

确认：

```bash
ls -l /usr/lib/systemd/system-sleep/tb-keyboard
cat /usr/lib/systemd/system-sleep/tb-keyboard
```

## 启用自动 suspend（可选）

如果希望电池供电时自动休眠：

```bash
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'suspend'
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-timeout 900
gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type
```

注意：部分 TB710FU 镜像会在系统 dconf 中把该项默认设为 `nothing`，用户 dconf 会覆盖它。当前没有 dconf lock。

## 验证

一键检查：

```bash
./verify.sh
```

手动触发一次：

```bash
sudo systemctl suspend
```

唤醒后检查：

```bash
journalctl -t tb-keyboard-sleep --since '10 min ago'
journalctl -b --since '10 min ago' | grep -E 'PM: suspend|Device or resource busy'
sudo modprobe -r lenovo_keyboard && sudo modprobe lenovo_keyboard
grep -A5 -i 'Lenovo Keyboard' /proc/bus/input/devices
```

正常日志：

```text
tb-keyboard-sleep: unloading lenovo_keyboard before suspend
PM: suspend entry (s2idle)
PM: suspend exit
tb-keyboard-sleep: reloading lenovo_keyboard after suspend
```

## 实测结果

在 Lenovo TB710FU + Arch Linux / `7.2.6-tb710fu` 上验证：

- 自动 suspend 成功；
- 长时间 suspend 未出现 `Device or resource busy`；
- hook pre/post 正常执行；
- 唤醒后键盘和触控板恢复；
- 相比“熄屏但系统未 suspend”的状态，待机耗电明显下降。

具体电池数据和设备标识（序列号、MAC 等）不随仓库公开。

## 回滚

只关自动休眠：

```bash
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'
```

连 hook 一起回滚：

```bash
sudo rm /usr/lib/systemd/system-sleep/tb-keyboard
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'
```

或者直接运行：

```bash
sudo ./uninstall.sh
```

## 注意事项

- hook 只在 suspend/resume 时运行，不占常驻 CPU。
- 如果以后 `lenovo_keyboard` 模块改名，hook 里的 `modprobe` 名称也要改。
- `/usr/lib` 是包管理目录；这个文件不被 pacman 拥有，通常不会被自动删除，但 systemd 包大版本更新后建议检查一次是否还在。
- 如果 `modprobe -r` 失败，hook 会记录到 `journalctl -t tb-keyboard-sleep`，此时 suspend 可能仍会失败。
- 这是设备专用 workaround，不修复 `lenovo_keyboard` 驱动本身的 UART/LCD suspend 逻辑；请按自己的系统和风险自行验证。

## License

示例脚本按 MIT 使用；内核模块和驱动版权归各自权利人。
