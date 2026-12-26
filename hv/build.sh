#!/bin/sh
# usage: build.sh virt|pi3|pi4  -> out/<board>.elf (and .img for Pi boards)
set -e
cd "$(dirname "$0")"
export RUSTC_BOOTSTRAP=1
CARGO=cargo
if [ -x /usr/lib/rust-1.97/bin/cargo ]; then CARGO=/usr/lib/rust-1.97/bin/cargo; export RUSTC=/usr/lib/rust-1.97/bin/rustc; fi
B=${1:-virt}
mkdir -p out
case $B in
  virt) sed 's/x/x/' link.ld > out/$B.ld; F="" ;;
  *) sed 's/0x40080000/0x80000/; s/0x40400000/0x400000/g' link.ld > out/$B.ld; F="--features $B" ;;
esac
RUSTFLAGS="-Clink-arg=-T$PWD/out/$B.ld" "$CARGO" build --release -q $F
cp target/aarch64-unknown-none-softfloat/release/pi4-16k-hv out/$B.elf
if [ $B != virt ]; then llvm-objcopy -O binary out/$B.elf out/$B.img; fi
