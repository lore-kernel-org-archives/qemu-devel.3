Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886EB606A6A4
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBI6fSao
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBJ-0002fT-K2; Mon, 21 Dec 2026 19:56:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBH-0002ON-Br
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:43 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBF-0008IB-6k
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:43 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8f2468a852dso132662b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901000; x=1798505800; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nK5dZmCPHkSsRS6ntjI8BoyySmEQqV62480kTYiHDso=;
 b=WBI6fSaoLUEc/U4i2o1gBWhX9fEMldcRqUPrurmKZqAzRRoM6evI8DcuMZjiJWrx/z
 lxvsOvDQuw45B+XHaYKkHqIxT3q2CBxBysg+W7hbFgggHVEA/Q7OVtpxjNA02aTGNiir
 X7c0lmuh4DsUIpCrV7LFboSKOyVry6KPYbtiOcW0ClKkP77GNpcvYSbFgO5beqREYxsD
 bKf5/dCXT2LGGQqAztIErf/Twe6Oefw1yz2oRCTyMPSXXgjyvOZR71GztwVnepPIsJ68
 yOixas8gP0GNcqAAALj8XyOg+djia31nvfJZuINwlY0hrwop56wT3gro9+DDIV80eaXS
 MFFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901000; x=1798505800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nK5dZmCPHkSsRS6ntjI8BoyySmEQqV62480kTYiHDso=;
 b=n10+Oc4xA+lGvkWqgqGxEu4+rWWnrit+QmAHJl45aRNVpFgP3f+NABy7OZxeXlf71c
 nekzH92u4CvoFb4zwYsGa3TojTBhdT3JrroJjtErdN1UFO5vYf+dIRiOZxOJhd6MHLLM
 LSLgLclY9/il7bMgDrNV6yWmUjyPV5gwiF13orVbO3lVTM64ECsM5k+0SV8hbcmpFl5l
 KADffF3BxSCoVFG8mnVuUJE6gf4F04QbpXXdZAVM1QDuHj4FnSlNKp83OFnZie3Fr6sa
 9DNd5/OO5waqfHzIkYN35AoyyL39yzds21p2NeNnGiH1ZjX86QsIEC/oAMVQH/0A9L+l
 DW8A==
X-Gm-Message-State: AB4q+uGEREVa2iqiRd0vxCE+4A5VzcP4qfF5uE2qmgFofmLN+wMd2D1S
 xzLYAbe5ZilCxQrZyUrL0X3naYEadxTj3vLRzoSrAvBS1C7NQFgPseFTgWeUFbKg
X-Gm-Gg: AZFdTZcgWK+O4hApB3vufkXsmuxbhZNlvgL2vzOO8OCeUyMu6iTkU4lLHG96V4f1Zyj
 PrIi597j4IDwcZfowrAzyM+Zs7iDXorPMfKd9FsI8F2bsDWvlJZ+ZGoqLNfhkHxLvkuHlYU7QSp
 xhLlOmiag4HMwSzNYADRp+9x3vue2hSj9CPIwBK7mMDd41XzJsYvxqdQ4TGWlgTgEMWBUg24Dzh
 bZGrPZ/NaE2QncI6yyTfYl+IgE/i4vj6L7lvSgpLOlnmnASpHAJoAqcPB/R459VaHn73sVuaS+5
 8SY73v5oCkcGRvqYdEEHWalZMyI+A5Vr99S/NIfnIHqCKsuUsSzHzla0oS3mz24MTmhKpngIaeE
 M1uXg0ghEPBghBbjUHGjvaXVaxN0S4360m6H1dWA0iAYrGmNXArFbXVE/IlPUTfz72fNdJ68r1w
 fer+0YakzkDKIfWfxt3pBpRrgsjtwGZF5Hoc7UyasSX7bFTiWFrnZnvNskAV/sWhxl0RKpe2S/t
 CfMHiffQjorJkV00qGhc/Ys0MwOeJZY/47V3pD28b56pxN16PetVMRkh3OhaP8tsmhPaoV7BsJC
 0uh7T1IJv6ZW/Uxn93gexclvSToG4IGEq8zDFCiG4EMRbwm/mMKb37mwz+ZmfA6WE+W4
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id
 d2e1a72fcca58-8f274e08084mr312977b3a.38.1797900999668; 
 Mon, 21 Dec 2026 16:56:39 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:39 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 66/91] docs/atlantis: Update Atlantis documentation to include
 the RCPU
Date: Tue, 22 Dec 2026 10:50:57 +1000
Message-ID: <20261222005122.284896-67-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x430.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Portia Stephens <portias@oss.tenstorrent.com>

This updates the Atlantis documentation to include new machine
properties for running the RCPU.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
Message-ID: <20261201015436.3443-9-portias@oss.tenstorrent.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 docs/system/gdb.rst               |  2 +
 docs/system/riscv/tt_atlantis.rst | 65 ++++++++++++++++++++++++++++++-
 2 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/docs/system/gdb.rst b/docs/system/gdb.rst
index b6d8f8e77dac..3777630337ef 100644
--- a/docs/system/gdb.rst
+++ b/docs/system/gdb.rst
@@ -79,6 +79,8 @@ debug some interaction between kernel and user-space you are better
 off running your guest program with gdb either in the guest or using
 a gdbserver exposed via a port to the outside world.
 
+.. _GDB multicore:
+
 Debugging multicore machines
 ============================
 
diff --git a/docs/system/riscv/tt_atlantis.rst b/docs/system/riscv/tt_atlantis.rst
index d94d064f4f62..5a74cc4303eb 100644
--- a/docs/system/riscv/tt_atlantis.rst
+++ b/docs/system/riscv/tt_atlantis.rst
@@ -12,10 +12,54 @@ tt-atlantis QEMU model features
 -------------------------------
 
 * 8-core Ascalon-X CPU Cluster
+* RV32 Real-time CPU (RCPU)
 * RISC-V compliant Advanced Interrupt Architecture
 * DW8250 compatible UART x5
 * 4 PRCMs (Clock and Reset Controllers)
 
+Boot options
+------------
+
+* ``x-rcpu`` enables the RCPU model to run alongside the Ascalon cluster and is
+  disabled by default. When the RCPU is enabled, ``UART0``, the RCPU's console,
+  will be mapped to the second -serial on the command line. TCG requires that
+  all cores are included in the smp count. When the RCPU is enabled, the smp
+  count is the number of Ascalon harts + 1. Since the default smp count is 8,
+  when ``x-rcpu=on`` only 7 Ascalon cores are enabled. The user must specify
+  ``-smp cpu=9`` in order to have 8 Ascalon cores.
+
+* ``-smp cpus=`` The smp cpu field is the total number of harts in the system.
+  By default, the smp count is the number of Ascalon harts. If the RCPU is
+  enabled, via the ``x-rcpu`` option, the smp count is the number of Ascalon harts
+  + 1. At least 1 Ascalon core must be enabled, so if the RCPU is enabled the
+  minimum smp count is 2.
+
+* ``-device loader`` The RCPU bootrom is loaded through the generic device
+  loader. The firmware needs to be loaded into the RCPU memory view so the
+  cpu-num must be specified. The RCPU is always the last cpu in a zero index
+  list, so the ``cpu-num`` is ``-smp cpus`` - 1. In the normal case, when the
+  RCPU is enabled with 8 Ascalon cores, ``cpu-num`` is 8.
+
+* ``-serial`` The Ascalon console is always on serial interface 0, if the RCPU
+  is enabled, the RCPU console will be on serial interface 1.
+
+To run with only one Ascalon hart and no RCPU:
+
+.. code-block:: bash
+
+  -M tt-atlantis -smp cpus=1
+
+
+To run with RCPU enabled, the Ascalon console to stdio and the RCPU console to
+a file, rcpu-console.log:
+
+.. code-block:: bash
+
+  -M tt-atlantis,x-rcpu=on -smp cpus=9 -device loader,file=hilt-rom.elf,cpu-num=8
+  -serial mon:stdio -serial file:rcpu-console.log
+
+
+
 Known limitations
 -----------------
 
@@ -25,8 +69,9 @@ real platform. Notably:
 * There is no PCI host bridge, so virtio-pci devices cannot be
   attached. Boots that need block storage must use ``-initrd`` with
   an initramfs.
-* The Atlantis platform has 5 UARTs but only ``UART1`` is currently exposed
-  on the command line serial interface. ``UART1`` is the Ascalon console.
+* The Atlantis platform has 5 UARTs but only ``UART1`` and, optionally,
+  ``UART0`` are currently exposed on the command line serial interface.
+  ``UART1`` is the Ascalon console and ``UART0`` is the RCPU console.
 
 Supported software
 ------------------
@@ -39,3 +84,19 @@ and Linux with default configurations.
 The development board hardware will require some implementation
 specific setup in firmware which is being developed and may
 become a requirement or option for the tt-atlantis machine.
+
+The RCPU will run `HILT <https://github.com/tenstorrent-riscv-software/hilt>`_,
+the Tenstorrent SMC bootloader.
+
+Debugging
+----------
+
+Ascalon and RCPU are on separate CPUClusters which allows gdb to put Ascalon
+and RCPU on separate inferiors. This prevents issues with switching between
+RV32 (RCPU) and RV64 (Ascalon) targets.
+
+By default, gdb will connect to inferior 1, the Ascalon cluster and the RCPU
+will be on inferior 2.
+
+gdb does not handle multiple inferiors by default, see :ref:`gdb multicore`
+for how to connect to inferior 2.
-- 
2.56.1


