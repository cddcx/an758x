#!/bin/bash

echo "开始 DIY3 配置……"
echo "========================="

## 修改luci-app-pon显示位置
sed -i 's#network/pon#pon#g' feeds/pon_userspace/luci-app-pon/root/usr/share/luci/menu.d/luci-app-pon.json
sed -i 's/85/31/g' feeds/pon_userspace/luci-app-pon/root/usr/share/luci/menu.d/luci-app-pon.json

echo '# 启用 eBPF 支持
CONFIG_DEVEL=y
CONFIG_KERNEL_DEBUG_INFO=y
CONFIG_KERNEL_DEBUG_INFO_REDUCED=n
CONFIG_KERNEL_DEBUG_INFO_BTF=y
CONFIG_KERNEL_CGROUPS=y
CONFIG_KERNEL_CGROUP_BPF=y
CONFIG_KERNEL_BPF_EVENTS=y
CONFIG_BPF_TOOLCHAIN_HOST=y
CONFIG_KERNEL_XDP_SOCKETS=y
CONFIG_PACKAGE_kmod-xdp-sockets-diag=y

CONFIG_PACKAGE_kmod-sched-bpf=y
CONFIG_PACKAGE_kmod-sched-core=y
CONFIG_PACKAGE_kmod-veth=y
' >>  ./.config

./scripts/feeds install -a

echo "========================="
echo " DIY3 配置完成……"
