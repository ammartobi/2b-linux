# 2b Linux

توزيعة لينكس مبنية على **Debian 13 (Trixie)** مع XFCE ومثبّت Calamares ودعم عربي.

## المتطلبات
- جهاز يعمل عليه Debian أو Ubuntu (أو آلة افتراضية منهما)
- 25 جيجابايت مساحة فارغة، 4 جيجابايت رام، اتصال إنترنت

## البناء
    sudo ./build.sh

الناتج: ملف `2b-linux-amd64.hybrid.iso` في نفس المجلد.

## التجربة
    qemu-system-x86_64 -m 4G -enable-kvm -cdrom 2b-linux-amd64.hybrid.iso

## الحرق على فلاشة
    sudo dd if=2b-linux-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress oflag=sync
(استبدل sdX بفلاشتك، وانتبه لأن الأمر يمسح كل محتواها. أو استخدم Balena Etcher / Ventoy.)

## التخصيص
- `config/package-lists/*.list.chroot`  ← أضف أو احذف الحزم
- `config/hooks/normal/`                ← سكربتات تنفذ داخل النظام أثناء البناء
- `config/includes.chroot/`             ← ملفات تنسخ كما هي إلى النظام (مثل /etc/skel)

المستخدم الحي: `user` وكلمة المرور `live`.

## البناء على الإنترنت بدون جهاز لينكس (GitHub Actions)
1. أنشئ مستودعاً جديداً في github.com وارفع محتويات هذا المجلد (بما فيه .github).
2. افتح تبويب Actions ثم "Build 2b Linux ISO" ثم Run workflow.
3. بعد انتهاء البناء (30-60 دقيقة) نزّل الـ ISO من قسم Artifacts.
