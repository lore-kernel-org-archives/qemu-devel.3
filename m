Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00B1606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=feCcLepn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiPs-00013q-Pe; Sun, 29 Nov 2026 12:10:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPf-00012B-OL
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:09 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPb-00069S-KO
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:07 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so146196317b3.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972202; x=1796577002; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pq5bh5lcVgepzNdas43/n3fhqG79fX5zAkJg+Be647E=;
 b=feCcLepnYz5Z9/+YcOZ78y1dJOurx2IFgMcNXO0ufxjH+GHq2g8EQKcr9UIE9rNYVi
 /TYVUlIjO/Zh3zD53//YxB4JqtcAQymWKdQiu5OaQ/tX90GS+lT2G7ObkxVhdxNJuq1S
 boHk0Dmi6d0TGwdp6d2quLEVUv1xO1ta7k57jHGa1txd+TNa3zM+d0Q4QV7NfK5GQ55H
 jYhyLoNelQMHGKY3B2CJOkELl+PSgLVdnjk3ZYrxpQqzD29pHnVIFPH5UXHM+a5M6Sdq
 M6tKfCjJ+UkIbxtOE7fdSy3CQ5TzYcJedLsLtZ3fFGH6ldzVNes0iC/2QHEj6Z2CoVw6
 cKCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972202; x=1796577002;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pq5bh5lcVgepzNdas43/n3fhqG79fX5zAkJg+Be647E=;
 b=kFdgPMXaJAC9dZdFxrS15ALNdHEv03sIZVK9toQ0HYLW2Y7g4MLveBfF5IU/0VrW9K
 zl4IaNUP5J1LV/J46rCbmHlKNt54zwaOcfgsP7xUolMUKHLK/CX+Ho+XDPqZ1zsay/Nt
 dv/tCnEtMGQgjfYd17JOIFtfYbGvblqkf6rKJvLuDLlCEeWhaQg99J+0wXVbGZwDVtbj
 G98OABWd7InH9iDkd5CC9HurVBYn0GcJ6BD6i2L4dfSi+mByCwflzFS4mcyMjWNRMlZr
 1uzngq3oIBL3GsDF2I3HIxulXjEg7rn6tXbtZrt1rn45BE4NusUo7Z3ScIvsTdXV0wkU
 NvAw==
X-Gm-Message-State: APuU4Z+iRzCdoSx3vRZVKZYET1hKcCsjExHFgyNKqX93kztkHJIATHUK
 ToRLOhSRZ7zVOygrzrA335dXFxn3t5z04AnBKuLD48VySDF/zzQZCQDw/TuDLw7IUgk=
X-Gm-Gg: AZFdTZc1HigAiXtcOfj2tHRhZCJpogO+tGaeND/fD1vqX5Fnytf+L9lwKkaYimiQ5PE
 RpOQu32wdIbMH/a+9Pw8iztXqsRopWu6vr6evMVEOTA2P3qBIFH3m2hR6QAwRdcqcCUF5fVnM1R
 lhyx10KRDHi3i80V07Cc+3Lj1C38cWEmGdtagR9FNBhIHd9AcGf927ca4O7d/TwekPVszVnRKsz
 MRSWntSy3/ySNeHNXIKmO6wwzXkPlHAE5csMHbhAadW7Pyfim3BXUJ7txe82Ph76o/GozALJ1UH
 EbMDRp7yJ0r6yWL6sGU+IDXkSa5gc/BP43nBEG8FTSdvt/gKvd+iJUtpGZkASC9zu1sjDokax4S
 0/dJyoqJbwxpiENiioB+X0pT0iTqy5W/zmwgflnY6VpGaCDUNNvJqaL/zrKbfcPydI/EEA1LVrj
 TtKUP8MBVpClsJ/i+Rcv5VpH+rU1b+YhZk+EcLjzkDK61HSFUtfr+PLZBtvpFbdn3XJO/A+eLvi
 3ZStNI0LlYJqCcdQ20c4DNLLP/ihpwgrl85H7kKIpz4/FvE2I4SjUxgMt8xh5G3xFUFbYU8mAFE
 4dHtuEghHMzAD3C2ifUU+5C6VWhFfJbzAhOGhsEem4sDLsVYSJ9kX/c9AOdJETuUGXeNjscABRe
 fwlo3OrZn
X-Received: by 2002:a05:690c:a90:b0:8b3:4729:aa00 with SMTP id
 00721157ae682-8b52048dda2mr118238597b3.18.1795972202310; 
 Sun, 29 Nov 2026 09:10:02 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.10.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:10:01 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 11:09:27 -0600
Subject: [PATCH v2 8/9] docs: Document spacemit-k3 machine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-spacemit_k3-v2-8-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document spacemit-k3 machine, how to build boot media for it and
how to boot it using the different boot modes it supports.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                       |   1 +
 docs/system/riscv/spacemit_k3.rst | 283 ++++++++++++++++++++++++++++++++++++++
 docs/system/target-riscv.rst      |   1 +
 3 files changed, 285 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0227d92be2..5c2ce76516 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1858,6 +1858,7 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: docs/system/riscv/spacemit_*.rst
 F: hw/misc/spacemit_*.c
 F: hw/riscv/spacemit_*.c
 F: hw/ssi/spacemit_*.c
diff --git a/docs/system/riscv/spacemit_k3.rst b/docs/system/riscv/spacemit_k3.rst
new file mode 100644
index 0000000000..3ea7d4a810
--- /dev/null
+++ b/docs/system/riscv/spacemit_k3.rst
@@ -0,0 +1,283 @@
+Spacemit K3 (``spacemit-k3``)
+======================================
+
+The Spacemit K3 is a RISC-V SoC from Spacemit, containing 8 RVA23 compliant
+X100 cores, 8 A100 cores with large vector len (1024), a real-time cpu (RCPU)
+and RISC-V AIA.
+
+The ``spacemit-k3`` QEMU machine can be used for firmware and OS development.
+This machine supports the same boot paths that real hardware does and can
+serve as a tool to test firmware images without access to hardware. It is
+possible to boot U-Boot SPL, OpenSBI and U-Boot/EDK2. Linux boot (defconfig
+kernel + busybox initrd) with UART is also possible, but most of the other
+peripherals (most notably UFS) don't work in Linux yet.
+
+spacemit-k3 QEMU model features
+-------------------------------
+
+* 8 Spacemit X100 Cores
+* RISC-V compliant Advanced Interrupt Architecture
+* 16550A compatible UART
+* Syscon/Clock Controllers
+* 1 QSPI Controller with NOR Flash
+* 2 SD and 1 EMMC Controllers
+* 1 UFS Controller
+
+Known limitations
+-----------------
+
+The 8 A100 cores and the Realtime CPU on the K3 SoC are not modelled.
+I2C, Networking and PCIe are not modelled. UFS doesn't work properly
+in Linux yet.
+
+Bootrom
+-------
+
+The spacemit-k3 machine optionally accepts a bootrom binary dumped
+from hardware via ``-bios``. If this file is supplied, the machine starts
+executing this, just as real hardware would. The bootrom can be dumped
+following `this <https://gist.github.com/asrinivasanTT/4498e3b37015cd5c6e8ca6641c2a3340>`_
+guide.
+
+In case the bootrom is not supplied, a fallback loading method is implemented.
+Look for more details at the end of the next section.
+
+Boot Modes
+----------
+
+The spacemit-k3 machine accepts a boot-mode machine property ``-M spacemit-k3,boot-mode=nor``
+that determines which boot media the bootrom loads the next boot stage from.
+This argument can be set to one of the following options:
+
+1. ``boot-mode=emmc`` - SD -> EMMC -> XMODEM
+2. ``boot-mode=nor`` - SD -> NOR -> XMODEM
+3. ``boot-mode=nand`` - SD -> NAND -> XMODEM
+4. ``boot-mode=ufs`` - SD -> UFS -> XMODEM
+5. ``boot-mode=usb`` - USB FASTBOOT
+6. ``boot-mode=uart`` - UART XMODEM
+
+All boot modes try SD first. ``boot-mode=nor`` is the default option. At the
+moment, the spacemit-k3 machine doesn't support NAND flash and USB, so those
+boot methods aren't supported.
+
+If a bootrom isn't supplied via ``-bios``, qemu loads the next stage from boot
+media in the same manner as the bootrom would, trying to load from one boot
+medium and falling back to the next if it fails to. Only the ``emmc``, ``nor``
+and ``ufs`` boot methods are supported in this case. The xmodem fallback for
+these methods isn't implemented either.
+
+
+Building Firmware Binaries from Vendor BSP
+------------------------------------------
+
+1. OpenSBI: A bug in vendor OpenSBI causes writes to an out of bound address
+and results in store faults. We need to patch 3 lines to use it
+
+.. code-block:: bash
+
+	$ git clone -b k3-br-v1.0.y https://github.com/spacemit-com/opensbi/
+	$ cd opensbi
+	$ # Patch out of bound writes
+	$ sed -i 's|^\([[:space:]]*\)\(cci_enable_snoop_dvm_reqs([456]);\)|\1// \2|' platform/generic/spacemit/spacemit_k3.c
+	$ CROSS_COMPILE=riscv64-unknown-linux-gnu- PLATFORM_RISCV_XLEN=64 make O=build PLATFORM=generic PLATFORM_DEFCONFIG=k3_defconfig BUILD_INFO=y -j$(nproc)
+	$ # Enable logging and rebuild
+	$ KCONFIG_CONFIG=build/platform/generic/kconfig/.config OPENSBI_PLATFORM_SRC_DIR=./platform/generic OPENSBI_SRC_DIR=./ OPENSBI_PLATFORM=generic ./scripts/Kconfiglib/setconfig.py ENABLE_LOGGING=y
+	$ CROSS_COMPILE=riscv64-unknown-linux-gnu- PLATFORM_RISCV_XLEN=64 make O=build PLATFORM=generic BUILD_INFO=y -j$(nproc)
+
+2. U-Boot
+
+.. code-block:: bash
+
+   $ git clone -b k3-br-v1.0.y https://github.com/spacemit-com/uboot-2022.10/
+   $ cd uboot-2022.10
+   $ make k3_defconfig
+   $ CROSS_COMPILE=riscv64-unknown-linux-gnu- make -j$(nproc)
+
+This produces 4 files ``bootinfo_block.bin``, ``bootinfo_spinor.bin``,
+``FSBL.bin`` and ``u-boot.itb``.
+
+3. EDK2: EDK2 can be used instead of U-Boot. You'll still have to use the FSBL
+and bootinfo from U-Boot.
+
+.. code-block:: bash
+
+	$ git clone -b k3 https://github.com/spacemit-com/edk2.git
+	$ git clone -b k3 https://github.com/spacemit-com/edk2-platforms.git
+	$ git -C edk2 submodule update --init
+	$ git -C edk2-platforms submodule update --init
+	$ export WORKSPACE=$PWD
+	$ export PACKAGES_PATH=$WORKSPACE/edk2:$WORKSPACE/edk2-platforms
+	$ export GCC5_RISCV64_PREFIX=riscv64-unknown-linux-gnu-
+	$ source edk2/edksetup.sh
+	$ make -C edk2/BaseTools
+	$ build -a RISCV64 -t GCC5 -b RELEASE -n $(nproc) -p Platform/Spacemit/K3/MUSE-Pico/MUSE-Pico.dsc
+
+This will produce a ``fitimage/MUSE-Pico/MUSE-Pico.itb``. Use this instead of
+``u-boot.itb``.
+
+Building Firmware Binaries from Upstream Sources
+------------------------------------------------
+
+While upstream OpenSBI is a drop-in replacement for vendor OpenSBI, support in
+upstream U-Boot is limited at the moment. The U-Boot build can only be loaded
+via YMODEM via U-Boot SPL. Build instructions for U-Boot will be added once
+support is more stable.
+
+1. OpenSBI
+
+.. code-block:: bash
+
+	$ git clone https://github.com/riscv-software-src/opensbi/
+	$ cd opensbi
+	$ CROSS_COMPILE=riscv64-unknown-linux-gnu- PLATFORM_RISCV_XLEN=64 make O=build PLATFORM=generic PLATFORM_RISCV_ISA=rv64gc FW_TEXT_START=0x100000000 BUILD_INFO=y -j$(nproc)
+	$ pushd build/platform/generic/firmware
+	$ wget https://github.com/spacemit-com/opensbi/raw/refs/heads/k3-br-v1.0.y/platform/generic/spacemit/fw_dynamic.its
+	$ mkimage -f fw_dynamic.its fw_dynamic.itb
+
+This should produce a ``build/platform/generic/firmware/fw_dynamic.itb``. This
+can replace the ``fw_dynamic.itb`` from vendor OpenSBI.
+
+Booting with firmware on NOR Flash
+----------------------------------
+
+Creating an image
+
+.. code-block:: bash
+
+	$ truncate -s 8M nor.img
+	$ dd if=bootinfo_spinor.bin of=nor.img bs=1 seek=0 conv=notrunc status=none
+	$ dd if=FSBL.bin of=nor.img bs=1 seek=$((0x20000)) conv=notrunc status=none
+	$ # esos at 0xb0000 is skipped as it is not needed
+	$ dd if=fw_dynamic.itb of=nor.img bs=1 seek=$((0x1b0000)) conv=notrunc status=none
+	$ dd if=u-boot.itb of=nor.img bs=1 seek=$((0x210000)) conv=notrunc status=none
+
+
+To boot the image
+
+.. code-block:: bash
+
+	$ ./build/qemu-system-riscv64 -M spacemit-k3 \
+		-nographic -drive if=mtd,format=raw,file=nor.img
+
+Booting with firmware on SD/EMMC/UFS
+------------------------------------
+
+Creating an image
+
+.. code-block:: bash
+
+	$ truncate -s 32M sd.img
+	$ echo 'label: gpt' | sfdisk sd.img
+	$ dd if=bootinfo_block.bin of=sd.img bs=1 seek=$((0x100000)) conv=notrunc status=none
+	$ dd if=FSBL.bin of=sd.img bs=1 seek=$((0x180000)) conv=notrunc status=none
+	$ # esos at 0x400000 is skipped as it is not needed
+	$ dd if=fw_dynamic.itb of=sd.img bs=1 seek=$((0x700000)) conv=notrunc status=none
+	$ dd if=u-boot.itb of=sd.img bs=1 seek=$((0x800000)) conv=notrunc status=none
+
+
+To boot the image with SD,
+
+.. code-block:: bash
+
+	$ ./build/qemu-system-riscv64 -M spacemit-k3 \
+		-nographic -drive if=sd,format=raw,file=sd.img,index=0
+
+To boot with EMMC, use ``-M spacemit-k3,boot-mode=emmc`` to set the boot mode
+and attach the image to the EMMC controller via ``if=sd,file=sd.img,index=2``.
+
+To boot with UFS, use ``-M spacemit-k3,boot-mode=ufs`` to set the boot mode and
+attach the image to the UFS controller via ``if=scsi,file=sd.img``.
+
+Rootfs on UFS
+-------------
+
+Most Spacemit K3 boards boot with the boot firmware on NOR flash and rootfs on
+UFS.
+
+The UFS image for this must be built with a block size of 4096. Most pre-built
+distro images off the internet are built with a block size of 512 and aren't
+compatible.
+
+To build an UFS image with a rootfs,
+
+.. code-block:: bash
+
+	$ truncate -s 8G ufs.img
+	$ # Attach this image to a loop device
+	$ sudo losetup --sector-size 4096 -fP --show ufs.img
+	$ # Loop device /dev/loopN
+	$ sudo sfdisk /dev/loopN <<EOF
+	label: gpt
+	start=2048, size=131072, type=uefi,  name=ESP
+	size=, type=linux, name=rootfs
+	EOF
+	$ # Create filesystems
+	$ sudo mkfs.vfat -F 32 -S 4096 /dev/loopNp1
+	$ sudo mkfs.ext4 -b 4096 /dev/loopNp2
+	$ # Mount partitions
+	$ sudo mkdir -p /mnt/k3/ /mnt/k3/boot/efi
+	$ sudo mount /dev/loopNp2 /mnt/k3/ && sudo mount /dev/loopNp1 /mnt/k3/boot/efi/
+	$ # Copy over rootfs/ESP to /mnt/k3/
+
+To boot with this UFS image,
+
+.. code-block:: bash
+
+	$ ./build/qemu-system-riscv64 -M spacemit-k3 \
+		-nographic -drive if=mtd,format=raw,file=nor.img \
+		-drive if=scsi,format=raw,file=ufs.img
+
+
+If you want to use the UFS image to store both the boot firmware and the
+rootfs, write the boot firmware binaries to the SD/EMMC/UFS offsets, then
+follow the steps in this section, substituting the start LBA of the ESP to a
+higher value like 4096 so that the first 16MB is free for the firmware
+partitions.
+
+Booting from XMODEM
+-------------------
+
+The Spacemit K3 bootrom implements UART boot via XMODEM as a fallback in case
+none of the boot media has a valid U-Boot SPL on it. This can be used in QEMU
+if you supply the bootrom via ``-bios``. You can boot the ``FSBL.bin`` from
+vendor U-Boot, or any M-mode payload wrapped in the header that vendor U-Boot
+wraps U-Boot SPL in using this method.
+
+To boot the ``FSBL.bin`` from the vendor U-Boot via XMODEM,
+
+.. code-block:: bash
+
+	$ ./build/qemu-system-riscv64 -M spacemit-k3,boot-mode=uart \
+		-bios k3.bin -nographic -serial pty
+	# QEMU prints a /dev/pts/N
+
+In a separate terminal,
+
+.. code-block:: bash
+
+	$ picocom -b 115200 --send-cmd sx /dev/pts/N
+	# Ctrl-A + Ctrl-S
+	# Select FSBL.bin to send
+
+Booting Linux
+-------------
+
+Linux boot using a busybox initramfs is possible as of Linux v7.3. UFS does
+not work properly in Linux yet. After fetching an ``Image``, ``k3-pico-itx.dtb``
+and a busybox ``rootfs.cpio``, Linux can be booted like this
+
+.. code-block:: bash
+
+	$ ./build/qemu-system-riscv64 -M spacemit-k3 \
+		-nographic -drive if=mtd,format=raw,file=nor.img \
+		-device loader,file=Image,addr=0x180000000 \
+		-device loader,file=k3-pico-itx.dtb,addr=0x160000000 \
+		-device loader,file=rootfs.cpio,addr=0x170000000
+	.
+	.
+	# Wait for U-Boot shell
+	=> setenv bootargs "earlycon=sbi console=ttyS0,115200n8"
+	=> booti 0x180000000 0x170000000:$initrd_size 0x160000000
+	.
+	.
+	[    0.000000] Booting Linux on hartid 0
diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
index cc0ef4b64f..d38ad98642 100644
--- a/docs/system/target-riscv.rst
+++ b/docs/system/target-riscv.rst
@@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
    riscv/riscv-server-ref
    riscv/shakti-c
    riscv/sifive_u
+   riscv/spacemit_k3
    riscv/tt_atlantis
    riscv/virt
    riscv/xiangshan-kunminghu

-- 
2.43.0


