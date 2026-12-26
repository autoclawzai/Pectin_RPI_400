#!/bin/sh
# Test on an emulator: run.sh [virt|pi3]
set -e
cd "$(dirname "$0")"
B=${1:-virt}
./build.sh $B
if [ $B = virt ]; then
  timeout 30 qemu-system-aarch64 -M virt,virtualization=on -cpu cortex-a72 -smp 4 -m 256 -nographic -kernel out/virt.elf
else
  timeout 12 qemu-system-aarch64 -M raspi3b -display none -serial stdio -monitor none -kernel out/pi3.img || true
fi
