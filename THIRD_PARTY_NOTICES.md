# Third-Party Notices / 第三方开源组件声明

**Language / 语言**: [English](#english) | [简体中文](#简体中文)

---

## English

**ChingyangKernel** is distributed under the **GNU General Public License v2.0 (GPL-2.0)** — see [LICENSE](./LICENSE).  
This file documents every upstream open-source repository, patch, and script referenced by this repository's build workflows (`.github/workflows/*.yml`) and AnyKernel3 templates (`ak3_template/`). Please refer to each upstream repository's own `LICENSE` file for its exact copyright notices and license terms.

| Component | Upstream Repository / Source | Role in ChingyangKernel | Upstream License Reference |
| :--- | :--- | :--- | :--- |
| **AOSP Common Kernel** | https://android.googlesource.com/kernel/common | Android GKI `6.6` / `6.12` / `6.1` base kernel source | GPL-2.0 |
| **OnePlusOSS Kernel** | https://github.com/OnePlusOSS | Official OnePlus kernel source trees (selected via `build-oneplus-oss.yml`) | GPL-2.0 |
| **KernelSU** | https://github.com/tiann/KernelSU | Optional upstream KernelSU integration & architectural base | GPL-2.0 (kernel) / GPL-3.0 (userspace) |
| **BakaSU** | https://github.com/Baka-SU/BakaSU | Primary integrated kernel-level Root module (`setup.sh`) | See upstream `LICENSE` |
| **SuSFS (simonpunk)** | https://gitlab.com/simonpunk/susfs4ksu | Kernel-level filesystem hiding framework | See upstream `LICENSE` |
| **SuSFS (ShirkNeko mirror)** | https://github.com/ShirkNeko/susfs4ksu | Fallback mirror used in CI workflows when GitLab is unreachable | See upstream `LICENSE` |
| **Baseband-Guard (BBG)** | https://github.com/vc-teahouse/Baseband-guard | Standalone LSM baseband/partition protection layer | See upstream `LICENSE` |
| **ADIOS I/O Scheduler** | https://github.com/firelzrd/adios | Adaptive Deadline I/O Scheduler patch (`0001-linux6.12.44-ADIOS-3.3.0.patch`) | GPL-2.0 |
| **Unicode Bypass Fix** | https://github.com/ITxiao6666/Unicode_bypass_Fix | Patch (`unicode-bypass_fix_5.10-6.12通用.patch`) | See upstream repo |
| **hmbird_patch.c** | https://github.com/realthotboyshit/GKI_KernelSU_SUSFS | `HMBIRD_OGKI -> HMBIRD_GKI` compatibility source patch | See upstream repo |
| **AnyKernel3 (osm0sis)** | https://github.com/osm0sis/AnyKernel3 | Original dynamic Android kernel flashing framework | See upstream `LICENSE` |
| **AnyKernel3 (WildKernels)** | https://github.com/WildKernels/AnyKernel3 | `gki-2.0` template cloned during CI packaging | See upstream `LICENSE` |
| **qdykernel** | https://t.me/qdyKernel | Original architecture inspiration & community reference | Community credit |

> Note: No proprietary vendor blobs, stock `boot.img` images, or closed-source OEM kernel modules are redistributed in this repository's Git tree or Releases.

---

## 简体中文

**ChingyangKernel（輕颺）** 依据 **GNU 通用公共许可证第 2 版（GPL-2.0）** 发布（详见 [LICENSE](./LICENSE)）。  
本文件完整列出本仓库构建工作流（`.github/workflows/*.yml`）与刷机包模板（`ak3_template/`）所引用的全部上游开源项目、补丁与脚本。各项版权声明与具体授权条款请以对应上游仓库的 `LICENSE` 文件为准。

| 组件名称 | 上游仓库 / 来源 | 在本项目中的用途 | 上游许可证参考 |
| :--- | :--- | :--- | :--- |
| **AOSP Common Kernel** | https://android.googlesource.com/kernel/common | Android GKI `6.6` / `6.12` / `6.1` 基础内核源码 | GPL-2.0 |
| **OnePlusOSS Kernel** | https://github.com/OnePlusOSS | 一加官方开源内核源码树（`build-oneplus-oss.yml`） | GPL-2.0 |
| **KernelSU** | https://github.com/tiann/KernelSU | 可选上游 KernelSU 集成及架构基础 | GPL-2.0（内核）/ GPL-3.0（用户态） |
| **BakaSU** | https://github.com/Baka-SU/BakaSU | 主集成内核级 Root 模块（`setup.sh`） | 见上游 `LICENSE` |
| **SuSFS（simonpunk）** | https://gitlab.com/simonpunk/susfs4ksu | 内核文件系统隐匿框架 | 见上游 `LICENSE` |
| **SuSFS（ShirkNeko 镜像）** | https://github.com/ShirkNeko/susfs4ksu | CI 工作流备用镜像 | 见上游 `LICENSE` |
| **Baseband-Guard (BBG)** | https://github.com/vc-teahouse/Baseband-guard | 独立 LSM 基带与分区安全防护层 | 见上游 `LICENSE` |
| **ADIOS I/O 调度器** | https://github.com/firelzrd/adios | 自适应 I/O 调度补丁（`0001-linux6.12.44-ADIOS-3.3.0.patch`） | GPL-2.0 |
| **Unicode Bypass Fix** | https://github.com/ITxiao6666/Unicode_bypass_Fix | 通用补丁（`unicode-bypass_fix_5.10-6.12通用.patch`） | 见上游仓库 |
| **hmbird_patch.c** | https://github.com/realthotboyshit/GKI_KernelSU_SUSFS | `HMBIRD_OGKI -> HMBIRD_GKI` 兼容补丁 | 见上游仓库 |
| **AnyKernel3（osm0sis）** | https://github.com/osm0sis/AnyKernel3 | 原始动态内核刷写框架 | 见上游 `LICENSE` |
| **AnyKernel3（WildKernels）** | https://github.com/WildKernels/AnyKernel3 | CI 打包时克隆的 `gki-2.0` 模板 | 见上游 `LICENSE` |
| **qdykernel（秋刀鱼）** | https://t.me/qdyKernel | 基础架构灵感与社区致谢 | 社区鸣谢 |

> 说明：本仓库 Git 源码树与 Releases 均不包含厂商闭源固件、原厂 `boot.img` 或闭源硬件驱动模块（`.ko`）。
