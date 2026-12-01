Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE26606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bes6RzJK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYD64-0001Bt-7D; Mon, 30 Nov 2026 20:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD62-0001BO-Qh
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:54 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD60-0002i0-TG
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:54 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cdb8c4233b8so526274a12.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090151; x=1796694951; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1xZjlOoObqTqZJBp8CTgGXkclzOvSIWrk3IU+dpmso=;
 b=bes6RzJKpqrEZe4tMhTehioGubpkei2i3E0qNrtgx1+0cd6B07e5eukjFqQG3mNNB9
 RAhF7BXxh47M5nsq1rLfK3kpPoi1t1iffzyFcLSPvj1nJXxe7v2QIIE4D4Y3igrKfTIr
 A2l8FQ/eRbTU4AAMseVX9r8dsuRvmlZ+7NzyNlFfTA3BYSh4a9SMDj4vu9IIDZl8paYt
 o8PGtxsRkeVBC10puFJIPOSeBjdy3KfLxF7CgsP6MvNx2Jfq6Rdnwo7SvYXAUtDY2mmt
 VaPVSzNIsg1X11bN2uMv8MEeEUIeslGb0h+TZ3uwjEcqBaCkDrzOeoqAhfkVO7FcnGLB
 tqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090151; x=1796694951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1xZjlOoObqTqZJBp8CTgGXkclzOvSIWrk3IU+dpmso=;
 b=CzLpu12ct6pzZ70RsfdylEP+88X0xKnnxPbpzUEfxvzsDHMHgtvnQj91Uo8clzKKfK
 2oE9OHa4TVTdTGKEQiY57YwWBPFEweAbz5Gsx+ShDzu2usVJ20QVHteKCREldqgJXhN/
 vTxDKvdlE2wg7XoGbuAPGSilSMR1uvjWrlK4iI4I6eIlwt9q6l7pr0mQ2ttk3KD2bpIe
 bC/7khoixKWVw/LVxC6LR5w5AWJ8anH51EBvzp4aSAlasJG26MnqJtRlM3FBMlbJA9Pe
 yMXmWbq1cPuGBAcbh6pD2xz9yrnpIgVTaJ9uZL/+HpMJQk1JgM9kFa1ECx2wKEa3yESb
 VjPA==
X-Gm-Message-State: APuU4Z9baYrFxhj6fsxVrz0X9QLhMPGeqxk+w6oNjnM1ESrMCCsiMhco
 a6Iv+3R3SfQpzZM0Kc6uYGLoARGgGrwYSHjB14dliCM6xWc4LQrGI6o1rwHnV/W2v5rqByzRxOS
 +NiRrtU4=
X-Gm-Gg: AZFdTZfv8KmZNscLs+NJMk81WRmKW1m+fMwJMqU0gOG4+6AkISCX8u/Yrz9hOhcuQ/f
 vMU5y80mqKxEdN1fx/8biu7hhjSzZU5S7I7AtXCd1eYF8FB4DGEzztV0KYOkjMowsOe6iRvdLCF
 OWXm/rkwbhFvKtijEbiitLsas6TSg01i4CxK9cHZGxrk/OUz/JBKNpS+OnOkUnkRGSeayqIEClo
 dbNaCm8erRY3OolzqzzM+D7oLWyzjK0dujwRqQC8hPrxam0VaUaBurH2vgvkjBOwuzHngsyh2rP
 8rqERxImIoGfxv++u/lMfwEcnxSIh9AgsCi82icTBSYXiaUjKB/DoNFfcbPT/DmkB4Jr+EB3YnJ
 5HwtOf0Li7PZOMF9fK73T4kIkSIzEgrgJs6BF2F0hzYWJJSgvh8a8i6l1NSfrmO2G392AV20E+B
 F9ZNQh9yYWfDvougs23Mcu790QiEsydX3lrHoIQmy0GmGNsSKfPbEFGc8UgsDFOFX+o9KHYNb0T
 yTpDLK4PEJPw7fUQXK95k9wMTT4DSfniiZLhneY1sbiFgR+fG/JDkwly5qY2pMKy40ftSAYYCdx
 o8Qta4tuH868m+J4UW/Z8zHqsMlNq1qobHaIONCUUj13rP4mIRMSOP1nOGoh0SaszXKPq7h+jxf
 UMV8zI/Zx
X-Received: by 2002:aa7:84ce:0:b0:8c4:a587:e56c with SMTP id
 d2e1a72fcca58-8c8794b6ad8mr39641976b3a.1.1796090151633; 
 Mon, 30 Nov 2026 17:55:51 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.55.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:55:51 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 8/8] docs/atlantis: Update Atlantis documentation to
 include the RCPU
Date: Tue,  1 Dec 2026 11:54:35 +1000
Message-ID: <20261201015436.3443-9-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201015436.3443-1-portias@oss.tenstorrent.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=portias@tenstorrent.com; helo=mail-pg1-x52f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This updates the Atlantis documentation to include new machine
properties for running the RCPU.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 docs/system/gdb.rst               |  2 +
 docs/system/riscv/tt_atlantis.rst | 65 ++++++++++++++++++++++++++++++-
 2 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/docs/system/gdb.rst b/docs/system/gdb.rst
index b6d8f8e77d..3777630337 100644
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
index d94d064f4f..5a74cc4303 100644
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
2.43.0


