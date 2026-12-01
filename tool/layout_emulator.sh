#!/usr/bin/env bash
# An emulator that shows the layout bugs our own phones hide: a small tall
# screen (Galaxy A-class, 720x1600), three-button navigation, font size 130%
# and a larger display size. `hole` adds a punch-hole cutout and dark mode.
#
#   tool/layout_emulator.sh create   # once: makes the AVD
#   tool/layout_emulator.sh boot     # starts it (background)
#   tool/layout_emulator.sh worst    # 3-button nav, font 1.3, display size large
#   tool/layout_emulator.sh hole     # + punch-hole cutout + dark mode
#   tool/layout_emulator.sh reset    # gestures, font 1.0, default density, no cutout
#
# Then keep `flutter run -d emulator-5554` attached: layout asserts (overflow,
# unbounded height) blank a screen without ever reaching logcat. Open the
# keyboard on every form (tap the last field) and scroll to its button.
set -euo pipefail
SDK=${ANDROID_HOME:-$HOME/Library/Android/sdk}
AVD=Mamb_Small3Btn
IMG="system-images;android-36;google_apis;arm64-v8a"
sh() { adb shell "$@"; }

case "${1:-}" in
  create)
    echo no | "$SDK/cmdline-tools/latest/bin/avdmanager" create avd -n "$AVD" -k "$IMG" -d pixel --force
    C=~/.android/avd/$AVD.avd/config.ini
    sed -i '' -e '/^hw.lcd.width/d' -e '/^hw.lcd.height/d' -e '/^hw.lcd.density/d' \
      -e '/^skin\./d' -e '/^hw.keyboard/d' -e '/^hw.gpu/d' -e '/^hw.ramSize/d' "$C"
    cat >> "$C" <<CFG
hw.lcd.width=720
hw.lcd.height=1600
hw.lcd.density=280
skin.dynamic=yes
skin.name=720x1600
hw.keyboard=no
hw.gpu.enabled=yes
hw.gpu.mode=auto
hw.ramSize=3072
CFG
    ;;
  boot)
    nohup "$SDK/emulator/emulator" -avd "$AVD" -no-snapshot -no-boot-anim >/dev/null 2>&1 &
    adb wait-for-device
    until [ "$(adb shell getprop sys.boot_completed | tr -d '\r')" = 1 ]; do sleep 2; done
    ;;
  worst)
    sh cmd overlay enable-exclusive --category com.android.internal.systemui.navbar.threebutton
    sh settings put system font_scale 1.3
    sh wm density 336   # 280 * 1.2, Samsung's "large" display size
    ;;
  hole)
    "$0" worst
    sh cmd overlay enable-exclusive --category com.android.internal.display.cutout.emulation.hole
    sh cmd uimode night yes
    ;;
  reset)
    sh cmd overlay enable-exclusive --category com.android.internal.systemui.navbar.gestural
    sh cmd overlay disable com.android.internal.display.cutout.emulation.hole || true
    sh settings put system font_scale 1.0
    sh wm density reset
    sh cmd uimode night no
    ;;
  *) sed -n 2,15p "$0"; exit 1 ;;
esac
