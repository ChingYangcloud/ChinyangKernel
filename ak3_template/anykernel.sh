properties() { '
kernel.string=ChingyangKernel by @ChingyangKernel & @qdykernel
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=
device.name2=
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

BLOCK=boot
IS_SLOT_DEVICE=auto
RAMDISK_COMPRESSION=auto
PATCH_VBMETA_FLAG=auto
NO_MAGISK_CHECK=1

AK3_BUILD_TIME="__BUILD_TIMESTAMP__"
GITHUB_VER_URL="https://raw.githubusercontent.com/ChingYangcloud/ChinyangKernel/main/latest_version.txt"
GITHUB_REL_URL="https://github.com/ChingYangcloud/ChinyangKernel/releases"

. tools/ak3-core.sh

chmod -R 755 $AKHOME/tools 2>/dev/null

# Auto-detect system language: zh* -> zh, everything else -> en
detect_lang() {
    SYS_LOCALE=$(getprop persist.sys.locale 2>/dev/null)
    [ -z "$SYS_LOCALE" ] && SYS_LOCALE=$(getprop ro.product.locale 2>/dev/null)
    [ -z "$SYS_LOCALE" ] && SYS_LOCALE=$(getprop persist.sys.language 2>/dev/null)
    [ -z "$SYS_LOCALE" ] && SYS_LOCALE="${LC_ALL:-$LANG}"
    case "$SYS_LOCALE" in
        zh*|ZH*) AK3_LANG="zh" ;;
        *) AK3_LANG="en" ;;
    esac
}
detect_lang

ui_lang() {
    if [ "$AK3_LANG" = "zh" ]; then
        ui_print "$1"
    else
        ui_print "$2"
    fi
}

abort_lang() {
    if [ "$AK3_LANG" = "zh" ]; then
        abort "$1"
    else
        abort "$2"
    fi
}

verify_integrity() {
    ui_lang "- 正在执行核心文件完整性校验..." "- Verifying core file integrity..."
    SHA_CMD=""
    if [ -x "$AKHOME/tools/busybox" ] && "$AKHOME/tools/busybox" sha256sum --help >/dev/null 2>&1; then
        SHA_CMD="$AKHOME/tools/busybox sha256sum"
    elif command -v sha256sum >/dev/null 2>&1; then
        SHA_CMD="sha256sum"
    elif command -v toybox >/dev/null 2>&1 && toybox sha256sum --help >/dev/null 2>&1; then
        SHA_CMD="toybox sha256sum"
    fi

    if [ -z "$SHA_CMD" ]; then
        ui_print " "
        ui_print "****************************************"
        ui_lang "* 请勿修改任意文件，脚本已退出         *" "* Do not modify any files, exiting     *"
        ui_print "****************************************"
        ui_print " "
        abort_lang "完整性校验环境异常，脚本已安全退出！" "Integrity check environment error, aborted!"
    fi

    EXP_IMAGE="__EXP_IMAGE__"
    EXP_CORE="__EXP_CORE__"
    EXP_BOOT="__EXP_BOOT__"
    EXP_BUSYBOX="__EXP_BUSYBOX__"

    CHK_FAIL=0
    [ "$($SHA_CMD "$AKHOME/Image" 2>/dev/null | awk '{print $1}')" = "$EXP_IMAGE" ] || CHK_FAIL=1
    [ "$($SHA_CMD "$AKHOME/tools/ak3-core.sh" 2>/dev/null | awk '{print $1}')" = "$EXP_CORE" ] || CHK_FAIL=1
    [ "$($SHA_CMD "$AKHOME/tools/magiskboot" 2>/dev/null | awk '{print $1}')" = "$EXP_BOOT" ] || CHK_FAIL=1
    [ "$($SHA_CMD "$AKHOME/tools/busybox" 2>/dev/null | awk '{print $1}')" = "$EXP_BUSYBOX" ] || CHK_FAIL=1

    if [ "$CHK_FAIL" -ne 0 ]; then
        ui_print " "
        ui_print "****************************************"
        ui_lang "* 请勿修改任意文件，脚本已退出         *" "* Do not modify any files, exiting     *"
        ui_print "****************************************"
        ui_print " "
        abort_lang "文件完整性校验失败，请勿修改任意文件，脚本已退出！" "File integrity check failed, aborted!"
    fi
    ui_lang "- 核心文件完整性校验通过 (SHA-256 Passed)" "- Core file integrity check passed (SHA-256 Passed)"
}
verify_integrity

ui_print " "
ui_print "========================================"
ui_print "       ChingyangKernel (輕颺)           "
ui_lang "   「舟遙遙以輕颺，風飄飄而吹衣。」     " "  "Lightly drifts the boat in the breeze.""
ui_print "========================================"
ui_lang "- 因秋刀鱼长期未更新，本项目由 輕颺 自主适配！" "- Independently adapted and maintained by Chingyang!"
ui_lang "- 衷心感谢秋刀鱼的开源项目与卓越贡献！" "- Special thanks to qdykernel for the open-source foundation!"
ui_lang "- 秋刀鱼频道: https://t.me/qdyKernel" "- qdykernel Channel: https://t.me/qdyKernel"
ui_lang "- 輕颺官方频道: https://t.me/ChingyangKernel" "- ChingyangKernel Channel: https://t.me/ChingyangKernel"
ui_print "----------------------------------------"
ui_lang "- 集成与引用开源项目清单:" "- Integrated Open-Source Stack:"
ui_lang "  * Xiaomi HyperOS GKI 6.1.138 (android14-6.1-4k)" "  * Xiaomi HyperOS GKI 6.1.138 (android14-6.1-4k)"
ui_lang "  * KernelSU / BakaSU (内核级 Root)" "  * KernelSU / BakaSU (Kernel Root)"
ui_lang "  * SuSFS v2.4.0 (内核隐匿与AVC伪装)" "  * SuSFS v2.4.0 (Kernel Hiding & AVC Spoofing)"
ui_lang "  * Baseband-Guard (LSM 基带安全防护)" "  * Baseband-Guard (LSM Baseband Protection)"
ui_lang "  * ADIOS 3.3.0 默认 I/O 调度器 / 存储优化" "  * ADIOS 3.3.0 Default I/O Scheduler"
ui_lang "  * 默认 BBR + FQ + CAKE 网络优化" "  * Default BBR + FQ + CAKE Network Tuning"
ui_lang "  * 已保留原厂模块签名与 CRC 校验 (防砖)" "  * Stock __ksymtab KABI CRC Parity (Anti-Brick)"
ui_lang "  * Unicode 零宽字符漏洞修补 (Unicode_bypass_Fix)" "  * Zero-Width Unicode Bypass Fix (Unicode_bypass_Fix)"
ui_lang "  * AnyKernel3 动态解包注入" "  * AnyKernel3 Dynamic Boot Repacking"
ui_print "========================================"
ui_print " "
ui_print "========================================"
ui_lang "     ChingyangKernel 环境与安全检查      " "   ChingyangKernel Environment & Safety   "
ui_print "========================================"

CURR_KVER=$(uname -r 2>/dev/null)
ui_lang "- 当前设备内核版本: ${CURR_KVER:-UNKNOWN}" "- Current device kernel: ${CURR_KVER:-UNKNOWN}"
case "$CURR_KVER" in
    6.1.*)
        ui_lang "- 内核主版本校验通过 (Linux 6.1)" "- Kernel major version check passed (Linux 6.1)"
        ;;
    *)
        ui_print " "
        ui_print "****************************************"
        ui_lang "* 拦截: 当前设备内核不是 Linux 6.1！   *" "* BLOCKED: Kernel is not Linux 6.1!   *"
        ui_lang "* 本刷机包仅支持 Android 14 GKI 6.1    *" "* Only Android 14 GKI 6.1 is supported!  *"
        ui_print "****************************************"
        ui_print " "
        abort_lang "版本不兼容：当前内核 [${CURR_KVER}] 非 6.1，已中止刷入以防变砖！" "Incompatible kernel [${CURR_KVER}], expected 6.1. Flashing aborted!"
        ;;
esac

PAGE_SIZE=$(getconf PAGESIZE 2>/dev/null || getconf PAGE_SIZE 2>/dev/null)
if [ -z "$PAGE_SIZE" ] && [ -r /proc/self/smaps ]; then
    KPS_KB=$(awk '/^KernelPageSize:/ {print $2; exit}' /proc/self/smaps 2>/dev/null)
    [ -n "$KPS_KB" ] && PAGE_SIZE=$((KPS_KB * 1024))
fi
if [ -z "$PAGE_SIZE" ]; then
    case "$CURR_KVER" in
        *-16k*|*16k*) PAGE_SIZE="16384" ;;
        *-64k*|*64k*) PAGE_SIZE="65536" ;;
        *) PAGE_SIZE="4096" ;;
    esac
fi

case "$CURR_KVER" in
    *-16k*|*-64k*)
        PAGE_SIZE="NON_4K"
        ;;
esac

ui_lang "- 当前设备内存页大小: ${PAGE_SIZE} Bytes" "- Current device page size: ${PAGE_SIZE} Bytes"
if [ "$PAGE_SIZE" != "4096" ]; then
    ui_print " "
    ui_print "****************************************"
    ui_lang "* 拦截: 检测到非 4K (4096) 内存页环境！*" "* BLOCKED: Non-4K (4096) page size!    *"
    ui_lang "* 本刷机包仅支持 4K 内存页 (4k pages)  *" "* Only 4K page size (4096B) supported! *"
    ui_print "****************************************"
    ui_print " "
    abort_lang "内存页不兼容：当前页大小 [${PAGE_SIZE}] 非 4096 (4K)，已中止刷入！" "Incompatible page size [${PAGE_SIZE}], expected 4096 (4K). Aborted!"
fi
ui_lang "- 4K 内存页校验通过 (4096 Bytes)" "- 4K page size check passed (4096 Bytes)"

ui_lang "- 正在连接服务器检测网络环境与IP归属..." "- Checking network connectivity & region..."

FETCH_CMD=""
if command -v curl >/dev/null 2>&1; then
    FETCH_CMD="curl -s --connect-timeout 8 -m 10"
elif [ -x "$AKHOME/tools/busybox" ] && "$AKHOME/tools/busybox" wget --help >/dev/null 2>&1; then
    FETCH_CMD="$AKHOME/tools/busybox wget -q -T 8 -O -"
elif command -v wget >/dev/null 2>&1; then
    FETCH_CMD="wget -q -T 8 -O -"
fi

if [ -z "$FETCH_CMD" ]; then
    ui_lang "! 错误: 未找到可用的网络工具 (curl/wget)。" "! Error: Neither curl nor wget found."
    abort_lang "网络工具缺失，安全策略检查未通过！" "Missing network tool, security check failed!"
fi

IP_COUNTRY=$($FETCH_CMD "https://ipinfo.io/country" 2>/dev/null | tr -d '[:space:]"')

if [ -z "$IP_COUNTRY" ] || [ ${#IP_COUNTRY} -ne 2 ]; then
    IP_COUNTRY=$($FETCH_CMD "https://ifconfig.co/country" 2>/dev/null | tr -d '[:space:]"')
fi

ui_lang "- 当前 IP 归属地代码: [${IP_COUNTRY:-UNKNOWN}]" "- Current IP country code: [${IP_COUNTRY:-UNKNOWN}]"

if [ "$IP_COUNTRY" = "CN" ]; then
    ui_print " "
    ui_print "****************************************"
    ui_lang "* 拦截: 检测到当前IP归属于中国大陆(CN)  *" "* BLOCKED: Mainland China (CN) IP!     *"
    ui_lang "* 该内核仅限海外/非中国大陆环境使用！  *" "* Non-CN network required to flash!    *"
    ui_print "****************************************"
    ui_print " "
    abort_lang "安全策略拦截：禁止在CN网络环境下刷入！" "Security policy block: flashing in CN network is not allowed!"
fi

if [ -z "$IP_COUNTRY" ] || [ ${#IP_COUNTRY} -ne 2 ]; then
    ui_print " "
    ui_print "****************************************"
    ui_lang "* 错误: 无法验证IP归属地 (无网络/超时) *" "* Error: Cannot verify IP region!      *"
    ui_lang "* 必须处于联网状态且为非CN IP方可刷入  *" "* Online non-CN network is required!   *"
    ui_print "****************************************"
    ui_print " "
    abort_lang "网络验证失败：无法连接至IP验证服务器！" "Network check failed: cannot reach IP verification server!"
fi

ui_lang "- 网络区域校验通过 (${IP_COUNTRY})！" "- Network region check passed (${IP_COUNTRY})!"

# Check GitHub latest version timestamp
check_github_update() {
    ui_lang "- 正在从 GitHub 检查最新版本..." "- Checking for updates from GitHub..."
    REMOTE_TS=$($FETCH_CMD "$GITHUB_VER_URL" 2>/dev/null | tr -d '[:space:]')
    case "$REMOTE_TS" in
        ''|*[!0-9]*)
            ui_lang "- 暂未获取到远程版本时间戳，跳过更新检查。" "- Remote version timestamp unavailable, skipping update check."
            return 0
            ;;
    esac

    LOCAL_TS="$AK3_BUILD_TIME"
    case "$LOCAL_TS" in
        ''|*[!0-9]*)
            if command -v stat >/dev/null 2>&1; then
                LOCAL_TS=$(stat -c %Y "$AKHOME/Image" 2>/dev/null)
            fi
            ;;
    esac
    case "$LOCAL_TS" in
        ''|*[!0-9]*) LOCAL_TS=0 ;;
    esac

    ui_lang "- 本地构建时间戳: ${LOCAL_TS} | GitHub 最新阈值: ${REMOTE_TS}" "- Local build timestamp: ${LOCAL_TS} | GitHub latest threshold: ${REMOTE_TS}"

    if [ "$LOCAL_TS" -lt "$REMOTE_TS" ]; then
        ui_print " "
        ui_print "****************************************"
        ui_lang "* 提示：GitHub 上存在更新的内核版本！  *" "* Update Available on GitHub Releases! *"
        ui_lang "* [音量下 -] 继续刷入当前版本          *" "* [Vol Down -] Continue flashing       *"
        ui_lang "* [音量上 +] 前往 GitHub 下载更新      *" "* [Vol Up +]   Open GitHub Releases    *"
        ui_print "****************************************"
        ui_print " "

        GETEVENT_BIN=""
        if [ -x "$AKHOME/tools/getevent" ]; then
            GETEVENT_BIN="$AKHOME/tools/getevent"
        elif command -v getevent >/dev/null 2>&1; then
            GETEVENT_BIN="getevent"
        fi

        if [ -z "$GETEVENT_BIN" ]; then
            ui_lang "- 未检测到 getevent，默认继续刷入当前版本..." "- getevent not found, continuing with current version..."
            return 0
        fi

        KEY_CHOICE=""
        KEY_TMP="$AKHOME/.ak3_key_choice"
        rm -f "$KEY_TMP"
        if command -v timeout >/dev/null 2>&1; then
            KEY_LINE=$(timeout 15 "$GETEVENT_BIN" -ql 2>/dev/null | awk '/KEY_VOLUMEUP.*DOWN/ {print "UP"; exit} /KEY_VOLUMEDOWN.*DOWN/ {print "DOWN"; exit}')
            KEY_CHOICE="$KEY_LINE"
        else
            ( "$GETEVENT_BIN" -ql 2>/dev/null | awk '/KEY_VOLUMEUP.*DOWN/ {print "UP"; exit} /KEY_VOLUMEDOWN.*DOWN/ {print "DOWN"; exit}' > "$KEY_TMP" ) &
            GE_PID=$!
            WAIT_SEC=0
            while [ "$WAIT_SEC" -lt 15 ]; do
                if [ -s "$KEY_TMP" ]; then
                    KEY_CHOICE=$(cat "$KEY_TMP" 2>/dev/null)
                    break
                fi
                sleep 1
                WAIT_SEC=$((WAIT_SEC + 1))
            done
            kill -9 "$GE_PID" 2>/dev/null
            rm -f "$KEY_TMP"
        fi

        if [ "$KEY_CHOICE" = "UP" ]; then
            ui_lang "- 已选择前往 GitHub 更新: $GITHUB_REL_URL" "- Opening GitHub Releases: $GITHUB_REL_URL"
            if command -v am >/dev/null 2>&1; then
                am start -a android.intent.action.VIEW -d "$GITHUB_REL_URL" >/dev/null 2>&1 &
            fi
            abort_lang "已跳转 GitHub 更新页面，当前刷入已中止！" "Redirected to GitHub Releases, flashing aborted!"
        elif [ "$KEY_CHOICE" = "DOWN" ]; then
            ui_lang "- 已确认继续刷入当前版本..." "- Continuing with current version..."
        else
            ui_lang "- 等待按键超时 (15s)，默认继续刷入当前版本..." "- Key wait timed out (15s), continuing with current version..."
        fi
    else
        ui_lang "- 当前已是最新版本！" "- You are flashing the latest version!"
    fi
}
check_github_update

TG_URL="https://t.me/ChingyangKernel"
TG_URI="tg://resolve?domain=ChingyangKernel"

TG_CLIENTS="
org.telegram.messenger
org.telegram.messenger.web
org.telegram.messenger.beta
org.thunderdog.challegram
tw.nekomimi.nekogram
nekox.messenger
uz.unnarsx.cherrygram
com.radolyn.ayugram
xyz.nextalone.nnngram
org.forkgram.messenger
org.telegram.plus
com.iMe.android
it.belloworld.mercurygram
"

TG_CACHE_IMGS="
-4904459628624678084_97.jpg
-4904459628624678084_98.jpg
-5149986317478333721_97.jpg
-5152291705598971221_97.jpg
-5170449083569737072_97.jpg
-5170449083569737072_99.jpg
"

TG_CACHE_HIT=""
TG_CACHE_FILE=""
for base in /storage/emulated/0/Android/data /sdcard/Android/data /data/media/0/Android/data; do
    [ -d "$base" ] || continue
    for pkg in $TG_CLIENTS; do
        cache_dir="$base/$pkg/cache"
        [ -d "$cache_dir" ] || continue
        for img in $TG_CACHE_IMGS; do
            if [ -f "$cache_dir/$img" ]; then
                TG_CACHE_HIT="$cache_dir/$img"
                TG_CACHE_FILE="$img"
                break 3
            fi
        done
        if command -v find >/dev/null 2>&1; then
            for img in $TG_CACHE_IMGS; do
                found=$(find "$cache_dir" -maxdepth 3 -type f -name "$img" 2>/dev/null | head -n 1)
                if [ -n "$found" ]; then
                    TG_CACHE_HIT="$found"
                    TG_CACHE_FILE="$img"
                    break 3
                fi
            done
        fi
    done
done

if [ -n "$TG_CACHE_HIT" ]; then
    ui_lang "- 检测到 Telegram 缓存图片 (${TG_CACHE_FILE})，已跳过 TG 验证！" "- Telegram cache detected (${TG_CACHE_FILE}), skipping TG check!"
else
    ui_lang "- 正在执行浏览器与客户端安全审查 (防止国产浏览器拦截/上报 t.me)..." "- Checking installed Telegram clients & safe browsers..."

    is_pkg_installed() {
        [ -d "/data/data/$1" ] || [ -d "/data/user/0/$1" ] || (command -v pm >/dev/null 2>&1 && pm path "$1" >/dev/null 2>&1)
    }

    CN_BROWSERS="
    com.heytap.browser
    com.coloros.browser
    com.oplus.browser
    com.android.browser
    com.mi.globalbrowser
    com.huawei.browser
    com.hihonor.browser
    com.vivo.browser
    com.UCMobile
    com.ucmobile.lite
    com.quark.browser
    com.tencent.mtt
    com.baidu.searchbox
    com.baidu.browser.apps
    com.qihoo.browser
    com.qihoo.contents
    sogou.mobile.explorer
    com.ijinshan.browser_fast
    com.oupeng.mini.android
    com.oupeng.browser
    cn.mzbrowser
    mark.via
    com.xbrowser.play
    "

    SAFE_BROWSERS="
    com.android.chrome
    com.chrome.beta
    com.chrome.dev
    com.chrome.canary
    org.mozilla.firefox
    org.mozilla.firefox_beta
    org.mozilla.fenix
    com.brave.browser
    com.microsoft.emmx
    com.vivaldi.browser
    com.duckduckgo.mobile.android
    org.cromite.cromite
    org.bromite.bromite
    us.spotco.fennec_dos
    org.torproject.torbrowser
    com.opera.browser
    com.opera.mini.native
    mark.via.gp
    "

    DETECTED_CN_BROWSERS=""
    for pkg in $CN_BROWSERS; do
        if is_pkg_installed "$pkg"; then
            DETECTED_CN_BROWSERS="$DETECTED_CN_BROWSERS $pkg"
        fi
    done

    if [ -n "$DETECTED_CN_BROWSERS" ]; then
        ui_lang "- 识别到本地存在国产/系统浏览器:$DETECTED_CN_BROWSERS (已加入隔离黑名单)" "- Detected CN/OEM browsers:$DETECTED_CN_BROWSERS (isolated)"
    fi

    TARGET_APP=""
    LAUNCH_MODE=""

    for pkg in $TG_CLIENTS; do
        if is_pkg_installed "$pkg"; then
            TARGET_APP="$pkg"
            LAUNCH_MODE="TG_CLIENT"
            break
        fi
    done

    if [ -z "$TARGET_APP" ]; then
        for pkg in $SAFE_BROWSERS; do
            if is_pkg_installed "$pkg"; then
                TARGET_APP="$pkg"
                LAUNCH_MODE="SAFE_BROWSER"
                break
            fi
        done
    fi

    if [ -z "$TARGET_APP" ]; then
        ui_print " "
        ui_print "****************************************"
        ui_lang "* 拦截: 未检测到 Telegram 或安全浏览器 *" "* BLOCKED: No Telegram or safe browser *"
        ui_lang "* 严禁使用国产/自带浏览器打开 t.me 链接 *" "* OEM/CN browsers are blocked for t.me *"
        ui_lang "* 请先安装 Telegram 或 Chrome/Firefox  *" "* Install Telegram or Chrome/Firefox!  *"
        ui_print "****************************************"
        ui_print " "
        abort_lang "安全策略拦截：缺少安全访问客户端，已阻止国产浏览器打开 t.me！" "Security block: no safe client found for opening t.me!"
    fi

    if [ "$LAUNCH_MODE" = "TG_CLIENT" ]; then
        ui_lang "- 已锁定安全 Telegram 客户端: [$TARGET_APP]" "- Locked safe Telegram client: [$TARGET_APP]"
        ui_lang "- 欢迎关注輕颺官方频道: $TG_URL" "- Follow ChingyangKernel channel: $TG_URL"
        if command -v am >/dev/null 2>&1; then
            (am start -a android.intent.action.VIEW -d "$TG_URI" -p "$TARGET_APP" >/dev/null 2>&1 || am start -a android.intent.action.VIEW -d "$TG_URL" -p "$TARGET_APP" >/dev/null 2>&1) &
        fi
    else
        ui_lang "- 已锁定安全国际浏览器: [$TARGET_APP] (已绕过国产默认浏览器)" "- Locked safe browser: [$TARGET_APP] (bypassed OEM browser)"
        ui_lang "- 欢迎关注輕颺官方频道: $TG_URL" "- Follow ChingyangKernel channel: $TG_URL"
        if command -v am >/dev/null 2>&1; then
            am start -a android.intent.action.VIEW -d "$TG_URL" -p "$TARGET_APP" >/dev/null 2>&1 &
        fi
    fi
fi
sync
sleep 0.5
chmod -R 755 $AKHOME/tools

split_boot
if [ -f "split_img/ramdisk.cpio" ]; then
    unpack_ramdisk
    write_boot
else
    flash_boot
fi

if [ -f "$AKHOME/zram.zip" ]; then
    MODULE_PATH="$AKHOME/zram.zip"
    KSUD_PATH="/data/adb/ksud"
    if [ -f "$KSUD_PATH" ]; then
        ui_lang "正在安装 zram 模块..." "Installing zram Module..."
        /data/adb/ksud module install "$MODULE_PATH"
        ui_lang "安装完成！" "Installation Complete!"
    else
        ui_lang "未找到 ksud，跳过安装..." "KSUD Not Found, skipping installation..."
    fi
else
    ui_lang "未找到 ZRAM 模块，跳过安装..." "ZRAM module Not Found, skipping ZRAM module installation..."
fi
if [ -f "$AKHOME/kpn.zip" ]; then
    MODULE_PATH="$AKHOME/kpn.zip"
    KSUD_PATH="/data/adb/ksud"
    if [ -f "$KSUD_PATH" ]; then
        ui_lang "正在安装 KP-N 模块..." "Installing KP-N Module..."
        /data/adb/ksud module install "$MODULE_PATH"
        ui_lang "安装完成！" "Installation Complete!"
    else
        ui_lang "未找到 ksud，跳过安装..." "KSUD Not Found, skipping installation..."
    fi
else
    ui_lang "未找到 KP-N 模块，跳过安装..." "KP-N module Not Found, skipping KP-N module installation..."
fi
