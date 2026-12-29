#!/bin/sh
set -eu; mkdir -p "$VM_DIR"; cd "$VM_DIR"; umask 077
[ -f disk.qcow2 ] || qemu-img create -q -f qcow2 -b "$LAB/ubuntu.img" -F qcow2 disk.qcow2 10G
{ echo '#cloud-config'; echo 'users: [{name: dev, sudo: "ALL=(ALL) NOPASSWD:ALL", shell: /bin/bash}]'; echo 'bootcmd:'
echo " - [bash, -c, \"mkdir -p /mnt/s; mount -L SEEDBIN /mnt/s; install -m755 /mnt/s/coder /usr/local/bin/coder\"]"
echo 'write_files:'; echo ' - {path: /etc/agent.env, permissions: "0600", content: "CODER_AGENT_TOKEN='"$TOKEN"'\nCODER_AGENT_URL=http://10.0.2.100:37080/\nCODER_AGENT_AUTH=token\n"}'
echo 'runcmd:'; echo ' - systemd-run --unit coder-agent --uid=dev --setenv=HOME=/home/dev -p WorkingDirectory=/home/dev -p EnvironmentFile=/etc/agent.env /usr/local/bin/coder agent'; } > user-data
printf 'instance-id: %s\nlocal-hostname: ws\n' "$(date +%s)" > meta-data
genisoimage -quiet -o seed.iso -V cidata -J -r user-data meta-data
[ -f "$LAB/bin.iso" ] || genisoimage -quiet -o "$LAB/bin.iso" -V SEEDBIN -J -r -graft-points coder="$LAB/coder"
setsid qemu-system-x86_64 -enable-kvm -cpu host -m 2048 -smp 2 -display none -serial file:console.log -pidfile qemu.pid \
 -drive file=disk.qcow2,if=virtio -drive file=seed.iso,media=cdrom,readonly=on -drive file="$LAB/bin.iso",media=cdrom,readonly=on \
 -netdev "user,id=n,restrict=on,guestfwd=tcp:10.0.2.100:37080-cmd:$(command -v nc) 127.0.0.1 37080" -device virtio-net-pci,netdev=n </dev/null >qemu.log 2>&1 &
sleep 2; kill -0 "$(cat qemu.pid)"
