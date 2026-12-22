Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E82606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0TAzEYL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9j-00051y-Qw; Mon, 21 Dec 2026 19:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9O-0004jm-CM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:47 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9M-0001jj-Ky
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:46 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso173452b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900883; x=1798505683; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ESE5/OJfIyOQ5Xei4Xhx+TY9wshR+aByn57wJva79NU=;
 b=V0TAzEYLAc3iwgeRencbbqXlquuGbjCbgNfX8kpWJotoX8SetQpK+p3bHJQ4m5XlTa
 npJAZ7Ud9bzbEV/7uTOUDU2yWfc52VwFFYmuo8Vp1W4JiP1V3Fz5PRb35uKkayvAB4pM
 5ga1MDUwMirZXWBdUJOHDedw6IykPF4Iy1E3FHjTrGvK/2Fc9aB3IfPq6z5heNq7q9E+
 EGMXjYA/9V160aDUonUxvRpXk8bSF9He8DdzopUJLv1II0vDzBTHrS4l9yaOKd8gcswN
 +y2wJgCTPCjlBvHMOu2KGnKrL+T+Haa7e/uHQS9wVPiTedGA42ZUTIOvvr3OAgOJbKgm
 E+pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900883; x=1798505683;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ESE5/OJfIyOQ5Xei4Xhx+TY9wshR+aByn57wJva79NU=;
 b=PPSk2yRSf6cofmoYrNhclh4hGhjUsg579GFgfv/xabcohU9IhkINzohDg4KQpNWDX0
 oymhvQU+YscATM4cEPKc3jsm3m4X4mp9YkiigtH3Wpra/7Wz6AMD2as4zxRIF7JjmW4Y
 6LjS/Tu+AfZ0ibBP0bn3eoUZu61WADoMAVYGhl4yaCcGsMBWU7A3+UlV8+f1ZfnNJ2Kc
 4/8uLjSljutFR6qEgVDJdsNXfXcXoL3cHW4SHnK9hsaVqeyfztPqoiuQWlB01DGnuPxG
 9bMAY4W6SjmB8ZbOCOXYg3kBYfKkA+EG6Y/byYv4B5Ag8qw6EPPRKJTxigTSYoJDmCj2
 PaHA==
X-Gm-Message-State: AB4q+uFdfjSlVRh85N2pp2qQU2GTWSSFue9tv4++mBCs5bJpYa4BDBnB
 C+w64zTOck1ZoYG+Xy5WgYWQ/ONfmqs0Epy/xPP5OVMXVeIVJ1GV89Fu1ZN8M0V8
X-Gm-Gg: AZFdTZflQnhXf9XGKNaA+JsoQX52DVNXlNx2+GlTz6LPE4DbHzi9WVfFtcPEqJLGbyz
 O7DdMQbYr/Gpl+C8gVfUzvYku5MPU0bCRyVBApi5h0Nf0pyVQP/qf7xPthIyFu/B5KWssZszwyA
 Zd4/NnOUrN8RdQ1Q5c2mdlG8HmGpcuzZNX52nyC/47mMOZ2GJw8zvmmhB/HD+K5wRtnS6JY3NIE
 UC3rqaSejrI3cYzEvcx+lDUhmFnqguMl6F+eCTV0VMeKZqsuHUPz1azUeeIaCfJP6eVFxoPlG6o
 LEA0Y2QjDw9KijSRuSBxkfjce1v3Pem/biOjzWLq0zL19RrnwEJUkwG8HOe0ui/i7BfnTjaKVA1
 r4lNNr3US35o5wvA24OenmeunP8tr/g3GKlHHBkQ32PqzllEveG3N9xEVV/3uvFSgliJAZQG85t
 eaIYM5bOsYa1E4W2h8J8fH7bFmIHgFnr5MRgYD6h+myGepHdeIfsMSruGK4IJNnoO8tW36c6/yH
 GXDInhQ0P36OSk8ea0Cr2kZF25YsFoJ5reBF4THltTzyRTiyL4JAuugnDGxZcz7zIMhtCsFBAlm
 ZALt/kVGri8iuP1E73mupybB0lvgKW5sHfJxBp+a45E5D0wS1MqjBEAYlZQPjZOWm8is
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id
 d2e1a72fcca58-8f26fc1f68bmr1033641b3a.20.1797900883399; 
 Mon, 21 Dec 2026 16:54:43 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:42 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Bin Meng <bin.meng@processmission.com>
Subject: [PULL 23/91] docs/system/riscv: simplify the K230 U-Boot boot flow
Date: Tue, 22 Dec 2026 10:50:14 +1000
Message-ID: <20261222005122.284896-24-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Update the firmware booting description in the documentation, and add
the QEMU boot arguments for the K230 images built with Buildroot.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <be072504dde1626cc88a489805be5a988580bff3.1793433265.git.chao.liu@processmission.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 docs/system/riscv/k230.rst | 60 +++++++++-----------------------------
 1 file changed, 14 insertions(+), 46 deletions(-)

diff --git a/docs/system/riscv/k230.rst b/docs/system/riscv/k230.rst
index 237611eddf82..a65cf02932c5 100644
--- a/docs/system/riscv/k230.rst
+++ b/docs/system/riscv/k230.rst
@@ -26,8 +26,8 @@ The ``k230`` machine supports the following devices:
 
 Boot options
 ------------
-The ``k230`` machine supports K230 SDK boot through M-mode U-Boot, which then
-starts OpenSBI/Linux with ``bootm``. It also supports direct Linux boot.
+The ``k230`` machine boots the Buildroot based K230 SDK Linux images through
+M-mode U-Boot. It also supports direct Linux boot.
 
 The DDRC CFG and DDR PHY models allow the K230 SDK U-Boot SPL to complete DDR
 initialization before loading the next boot stage.
@@ -67,53 +67,21 @@ not emulated by this machine.
 U-Boot boot
 ~~~~~~~~~~~
 
-This flow starts SDK U-Boot in M-mode with ``-bios``. Until the SDK storage
-path is modeled, place OpenSBI, Linux, initrd, and DTB in RAM with loader
-devices and run ``bootm`` manually. The Linux Image must be rebuilt with
-standard RISC-V PTE bits before running under QEMU.
+The K230 SDK build is based on Buildroot and provides the Xuantie toolchain
+that builds Linux for this machine. The images can also be built with the
+standard Buildroot flow while reusing that toolchain. The machine boots both
+the images produced by the K230 SDK build and the images produced by the
+Buildroot build.
+
+Start SDK U-Boot in M-mode with ``-bios`` and preload the OpenSBI and Linux
+FIT image with a loader device:
 
 .. code-block:: bash
 
-   $ SDK=k230_sdk/output/k230_canmv_defconfig
-   $ IMAGE=$SDK/images/little-core/Image
-   $ INITRD=$SDK/images/little-core/rootfs.cpio.gz
-   $ DTB=$SDK/images/little-core/k230.dtb
-   $ FWJUMP_UIMAGE=/tmp/k230-fw-jump.uImage
-   $ INITRD_END=$(printf "0x%x" $((0x0a100000 + $(stat -c %s "$INITRD"))))
-   $ "$SDK/little/buildroot-ext/host/bin/mkimage" \
-      -A riscv -O linux -T kernel -C none \
-      -a 0x8000000 -e 0x8000000 -n opensbi \
-      -d "$SDK/images/little-core/fw_jump.bin" "$FWJUMP_UIMAGE"
    $ qemu-system-riscv64 -machine k230 \
-      -bios "$SDK/little/uboot/u-boot" \
-      -device loader,file="$FWJUMP_UIMAGE",addr=0xc100000,force-raw=on \
-      -device loader,file="$IMAGE",addr=0x8200000,force-raw=on \
-      -device loader,file="$INITRD",addr=0xa100000,force-raw=on \
-      -device loader,file="$DTB",addr=0xa000000,force-raw=on \
+      -bios u-boot \
+      -device loader,file=boot.itb,addr=0xc100000,force-raw=on \
       -nographic
 
-The loader addresses mirror the SDK ``k230_canmv_defconfig`` output. Read the
-U-Boot addresses from the generated environment, and read the Linux RAM base
-from the generated ``hw/k230.dts.txt``. This replaces the SDK storage and
-decompression steps.
-
-Press Enter to stop autoboot. At the U-Boot prompt, run these commands:
-
-.. code-block:: bash
-
-   K230# setenv bootargs console=ttyS0,115200 earlycon=sbi cma=0
-   K230# fdt addr 0xa000000
-   K230# fdt resize 8192
-   K230# fdt set /chosen linux,initrd-start <0x0 0xa100000>
-   K230# fdt set /chosen linux,initrd-end <0x0 ${INITRD_END}>
-   K230# fdt set /soc/sdhci0@91580000 status disabled
-   K230# fdt set /soc/sdhci1@91581000 status disabled
-   K230# bootm 0xc100000 - 0xa000000
-
-Use ``setenv`` so ``bootm`` writes the kernel command line into
-``/chosen/bootargs``. The ``fdt`` commands select the loaded DTB, add space for
-edits, describe the initrd range in ``/chosen``, and disable SDHCI nodes because
-this machine does not emulate those controllers yet. Replace ``${INITRD_END}``
-with the host-calculated value above when typing the command. ``cma=0`` avoids
-the SDK kernel reserving too much of the little-core memory window for initramfs
-boot.
+The FIT image carries OpenSBI, Linux, the device tree, and the initramfs, so
+``-dtb`` and ``-append`` cannot be used with this flow.
-- 
2.56.1


