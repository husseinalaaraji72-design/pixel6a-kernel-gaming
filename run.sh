#!/bin/bash
# جلب سورس كود النواة الرسمي لبيكسل 6a كيرنال 6.1 المتوافق مع جهازك
git clone https://android.googlesource.com/kernel/common -b android14-6.1 --depth=1

# الدخول وتعديل الحمايات المسببة لترسيت الهاتف (Kernel Panic)
cd common
sed -i 's/CONFIG_CFI_CLANG=y/CONFIG_CFI_CLANG=n/g' arch/arm64/configs/gki_defconfig
sed -i 's/CONFIG_RANDOMIZE_BASE=y/CONFIG_RANDOMIZE_BASE=n/g' arch/arm64/configs/gki_defconfig
echo "CONFIG_SECURITY_SELINUX_DEVELOP=y" >> arch/arm64/configs/gki_defconfig

echo "تم تعطيل الحمايات بنجاح!"
