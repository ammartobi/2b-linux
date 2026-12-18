#!/usr/bin/env bash
# سكربت بناء توزيعة 2b (مبنية على Debian 13 "Trixie")
# التشغيل:  sudo ./build.sh
# الناتج:   2b-linux-amd64.iso
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "شغّل السكربت بصلاحية root:  sudo ./build.sh"; exit 1
fi

echo "==> تثبيت أدوات البناء"
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso \
                   isolinux syslinux-common grub-pc-bin grub-efi-amd64-bin \
                   mtools dosfstools

cd "$(dirname "$(readlink -f "$0")")"

echo "==> تنظيف أي بناء سابق"
lb clean --purge 2>/dev/null || true

echo "==> إعداد live-build"
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free-firmware" \
  --binary-images iso-hybrid \
  --bootloaders "syslinux,grub-efi" \
  --debian-installer none \
  --iso-application "2b Linux" \
  --iso-publisher "2b Linux Project" \
  --iso-volume "2b" \
  --image-name "2b-linux" \
  --bootappend-live "boot=live components quiet splash locales=ar_OM.UTF-8 keyboard-layouts=us,ara" \
  --apt-recommends false \
  --memtest none

echo "==> بدء البناء (قد يستغرق 20-60 دقيقة حسب الإنترنت والجهاز)"
lb build 2>&1 | tee build.log

ls -lh *.iso
echo "تم! الملف جاهز. جرّبه بـ:  qemu-system-x86_64 -m 4G -enable-kvm -cdrom 2b-linux-amd64.hybrid.iso"
