#!/bin/bash

# 删除luci-app-iptv
rm -rf feeds/openwrt-pon-userspace/luci-app-iptv

# luci-app-iptv
git clone https://github.com/cc201008/iptv-nd package/iptv-nd
