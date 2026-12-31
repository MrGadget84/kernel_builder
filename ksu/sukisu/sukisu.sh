#!/bin/bash
#
# UwU

export maindir="$(pwd)"
export outside="${maindir}/.."
source "${outside}/$1env"

curl -LSs "https://raw.githubusercontent.com/NovaTeam-Git/NovaSU/main/kernel/setup.sh" | bash
git add . && git commit -am "drivers: KernelSU"
SUKI_DIR="drivers/kernelsu"
KSU_git_ver=$(cd $SUKI_DIR && git rev-list --count HEAD)
KSU_ver=$KSU_git_ver

# patchesdir="$outside/ksu/sukisu/hooks/"

#if [[ -d "$patchesdir" ]]; then
#  for patch_file in "$patchesdir"/*.patch ; do
#    patch -p1 < "$patch_file"
#  done
#else
#  echo "patching ksu failed, the kernel version you want to patch doesnt have patches here yet"
#  exit 1
#fi

sed -i "s/\(CONFIG_LOCALVERSION=\)\(.*\)/\1\"-${kernel_name}-BakaSU${KSU_ver}\"/" "${defconfig_file}"
echo "$(grep 'CONFIG_LOCALVERSION=' ${defconfig_file})"
echo -e " \nincludes BakaSU ${KSU_ver}" >> banner_append
