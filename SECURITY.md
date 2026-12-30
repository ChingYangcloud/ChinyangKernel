# Security Policy / 安全政策

**Language / 语言**: [English](#english) | [简体中文](#简体中文)

---

## English

### Supported Releases
Only the **latest** build published under each device's release tag (`oneplus13-ak3`, `ak3`, `realmegt8pro-ak3`, `redmikpad-ak3`, `ogki-6.6.89-ak3`) receives active updates and compatibility verification.

### Verification Before Flashing
* Always verify the downloaded AnyKernel3 `.zip` against the `SHA-256` checksum published in the corresponding GitHub Release notes.
* Confirm your device matches the required Linux kernel major version (`6.6` or `6.12`) and `4K` memory page size, and back up your stock `boot.img` before flashing.

### Reporting a Vulnerability
If you discover a security issue, broken signature/checksum, or unintended network/script behavior in this repository or its release artifacts, please report it via:
* **GitHub Issues**: https://github.com/ChingYangcloud/ChinyangKernel/issues (for non-sensitive bugs and compliance reports)
* **Telegram Bot**: [@ChingyangKernel_bot](https://t.me/ChingyangKernel_bot) (for private reports)

---

## 简体中文

### 支持的版本
仅对各机型发布标签（`oneplus13-ak3`、`ak3`、`realmegt8pro-ak3`、`redmikpad-ak3`、`ogki-6.6.89-ak3`）下的**最新**构建提供持续更新与兼容性校验。

### 刷入前校验
* 刷入前请务必核对下载的 AnyKernel3 `.zip` 与对应 GitHub Release 中公布的 `SHA-256` 校验值是否完全一致。
* 请确认设备运行对应的 Linux 内核主版本（`6.6` 或 `6.12`）与 `4K` 内存页，并先备份原厂 `boot.img`。

### 安全问题反馈
如发现本仓库脚本或发布产物存在安全隐患、校验异常或未预期的网络行为，请通过以下渠道反馈：
* **GitHub Issues**：https://github.com/ChingYangcloud/ChinyangKernel/issues（非敏感缺陷与合规问题）
* **Telegram 机器人**：[@ChingyangKernel_bot](https://t.me/ChingyangKernel_bot)（私密反馈）
