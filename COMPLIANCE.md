# Open-Source Compliance & Privacy Disclosure / 开源合规与隐私披露

**Language / 语言**: [English](#english) | [简体中文](#简体中文)

---

## English

### 1. License & GPLv2 Corresponding Source

This repository distributes custom Android Linux kernel binaries (`Image` inside AnyKernel3 `.zip` release assets) under the **GNU General Public License v2.0 (GPL-2.0)** — see [LICENSE](./LICENSE).

In accordance with **GPLv2 Section 3**:
* **Complete Build Recipes**: All kernel fetching, patching, configuration, compilation, and AnyKernel3 packaging steps are publicly available in `.github/workflows/`:
  * `build-gki-all.yml` (AOSP GKI `6.6` / `6.12`)
  * `build-oneplus-oss.yml` (OnePlus OSS kernel trees)
  * `build-6.6.89-ogki.yml` (OnePlus ColorOS `6.6.89`)
  * `build-6.1.138-mi.yml` (Xiaomi `6.1.138`)
* **Third-Party Attribution**: Every upstream repository, patch, and script is listed in [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md).
* **Written Offer for Corresponding Source**: For a period of **3 years** from the publication date of any binary release, any recipient may request exact corresponding build scripts, `.config` details, or assistance identifying the exact upstream source revisions by opening an issue at [GitHub Issues](https://github.com/ChingYangcloud/ChinyangKernel/issues).

### 2. Installer Network & Privacy Disclosure (`anykernel.sh`)

To be transparent with users and auditors, `ak3_template/anykernel.sh` and `ak3_template/anykernel-6.6.sh` perform the following **client-side** checks during flashing:
* **Outbound HTTPS Requests** (no personal identifiers, device serials, or telemetry are uploaded or stored by this project):
  * `https://ipinfo.io/country` — read-only IP country-code lookup.
  * `https://ifconfig.co/country` — fallback read-only IP country-code lookup.
  * `https://raw.githubusercontent.com/ChingYangcloud/ChinyangKernel/main/latest_version.txt` — read-only version update check.
* **Local Environment Checks**: Checks locally for installed Telegram client packages/cache (`TG_CLIENTS`) and verifies the device's Linux kernel major version, `4K` page size, and embedded `Image` `SHA-256` checksum.
* All external requests strictly use **HTTPS** (no plaintext `http://` endpoints).

### 3. Self-Compliance Audit Status

| Item | Status | Notes |
| :--- | :--- | :--- |
| Root `LICENSE` (GPL-2.0) | ✅ PASS | Standard GPLv2 text present |
| Build Workflow Transparency | ✅ PASS | All 4 GitHub Actions workflows are public |
| Third-Party Component Inventory | ✅ PASS | Documented in [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) |
| GPLv2 §3 Written Offer | ✅ PASS | Published in this document |
| Installer Network/Privacy Disclosure | ✅ PASS | Pure HTTPS endpoints disclosed above |
| Security Reporting Policy | ✅ PASS | Documented in [SECURITY.md](./SECURITY.md) |
| Immutable Upstream Commit Pinning | ⚠️ RECOMMENDED | CI currently tracks floating branches (`main`) for components like `BakaSU` and `Baseband-Guard`; pinning exact commit SHAs per release is recommended for strict reproducible builds |
| Repository Topics / Description | ⚠️ MANUAL | Cannot be updated via the current fine-grained PAT (`403 Forbidden`); update manually in GitHub repository settings |

---

## 简体中文

### 1. 许可证与 GPLv2 对应源代码说明

本仓库发布的定制 Android Linux 内核二进制产物（AnyKernel3 `.zip` 中的 `Image`）遵循 **GNU 通用公共许可证第 2 版（GPL-2.0）**（详见 [LICENSE](./LICENSE)）。

依据 **GPLv2 第 3 条**：
* **完整构建配方**：所有拉取源码、打补丁、配置、编译及打包步骤均公开于 `.github/workflows/`：
  * `build-gki-all.yml`（AOSP GKI `6.6` / `6.12`）
  * `build-oneplus-oss.yml`（OnePlus OSS 内核源码树）
  * `build-6.6.89-ogki.yml`（OnePlus ColorOS `6.6.89`）
  * `build-6.1.138-mi.yml`（Xiaomi `6.1.138`）
* **第三方组件署名**：所有上游仓库、补丁与脚本均已列于 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
* **书面源码提供承诺（Written Offer）**：自任一二进制版本发布之日起 **3 年内**，任何用户均可通过 [GitHub Issues](https://github.com/ChingYangcloud/ChinyangKernel/issues) 申请获取对应的构建脚本、内核配置说明或具体上游源码版本定位协助。

### 2. 刷机脚本网络与隐私披露（`anykernel.sh`）

为保证透明度，`ak3_template/anykernel.sh` 与 `ak3_template/anykernel-6.6.sh` 在刷入过程中仅执行以下 **本地与只读 HTTPS** 检查：
* **外发 HTTPS 请求**（本项目不收集、不上传、不存储任何设备序列号、个人信息或遥测数据）：
  * `https://ipinfo.io/country` — 只读 IP 国家代码查询。
  * `https://ifconfig.co/country` — 备用只读 IP 国家代码查询。
  * `https://raw.githubusercontent.com/ChingYangcloud/ChinyangKernel/main/latest_version.txt` — 只读最新版本检测。
* **本地环境检查**：检测本地 Telegram 客户端及缓存目录（`TG_CLIENTS`），并校验设备内核主版本、`4K` 内存页与内置 `Image` 的 `SHA-256`。
* 所有外部请求均严格使用 **HTTPS**（无明文 `http://` 接口）。

### 3. 自我合规性审查结果

| 审查项 | 状态 | 说明 |
| :--- | :--- | :--- |
| 根目录 `LICENSE`（GPL-2.0） | ✅ 通过 | 已包含标准 GPLv2 文本 |
| 构建流程公开透明 | ✅ 通过 | 全部 4 个 GitHub Actions 工作流均公开 |
| 第三方开源组件清单 | ✅ 通过 | 已补齐至 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) |
| GPLv2 第 3 条书面源码承诺 | ✅ 通过 | 已在本文件中明确声明 |
| 刷机脚本网络与隐私披露 | ✅ 通过 | 已完整披露纯 HTTPS 接口与用途 |
| 安全漏洞报告政策 | ✅ 通过 | 已补齐至 [SECURITY.md](./SECURITY.md) |
| 上游组件 Commit SHA 固定 | ⚠️ 建议改进 | 当前 CI 对 `BakaSU`、`Baseband-Guard` 等仍拉取浮动分支 `main`，建议后续在发布说明或工作流中锁定具体 Commit SHA 以实现严格可复现构建 |
| 仓库简介与 Topics 标签 | ⚠️ 需手动 | 当前 Token 无仓库管理权限（`403 Forbidden`），可在 GitHub 仓库主页齿轮设置中手动补充 |
