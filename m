Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08643606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=cEDvEItI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKGK-0000vv-2Y; Thu, 17 Dec 2026 17:47:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeEb5-0001HW-K2; Thu, 17 Dec 2026 11:49:10 -0500
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeEaW-0005PK-R2; Thu, 17 Dec 2026 11:44:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797525842; bh=0d095cqEZK9uriQmYP/2uuj2Y5cH08FoUtRGUMmLMvM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=cEDvEItIwv2H9bbUL0ZQgzm97o4F0EsxM2lCJ+D3+cU8vZQIqlL607Htj7Qa2Kpll
 +vU3CMZRE9WYq7TDribfenHTwJCx9HP7fd9HENpjibn/XKnIw6wqgLRT5kWCCbp8Ei
 Vgl9FKHbpv8A81u8rqna1J0Gf8n5me5lJn/Z+kDg=
Received: from localhost.localdomain ([240e:325:6ab:c700:97a1:c6cb:d1e3:4d5f])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 8D82844F; Thu, 17 Dec 2026 23:35:24 +0800
X-QQ-mid: xmsmtpt1797521773t5n630fz9
Message-ID: <tencent_29760191A461B2F9F29ED04C8A514706AA0A@qq.com>
X-QQ-XMAILINFO: NnVZKku05JqLL+W3VjjDrsnfEG5ZdPy+Ngu8GEtDb9LbeXAPGY/Y/9jZmxs2aw
 H7yxD153TQP4bnxRmeRdzYlTkTxev3USlevkBeOL5v3NBM2BGo9S9KxZpkM6tziqB45m/VjtzRdt
 r35z09P4OE+jOf/i/j84NluzjEvJXuiIjT72BTjSzrhd2v34bS7dlxIvtPbyYrVjJJr+vSTaDdRC
 CruLKrtEIww94kSwCnW2dECZFdWDVlp6pywnXCaeyeOC1+uKDNwYOAJng57RKCvBar4gnX767GzZ
 ZlTztk31SjIMUDTJ2UFYgfeJB/lVGzxJL3NTCe6xlWQM8J/pgee5lCxewGCE93XgOA69kKuYfeqo
 wxE8gRrwQ5fVoUsMBl2IUze6enNS6fc15o/bEZPUFxp2cpIIw+GCvfJhaBDkZCD8b9MPv3zYv1Tr
 vq+VNCdZHLJZTK/4GRz1mUiYxPYsgeNAuLqV3hgPykkPNlA9rbT7PUQhc2MEGLsB4gyyKL7dVZxO
 UroLxUerNxsmW0/Vl/GI453ZJYNgFUSzPnla+irGKY6U/W2LK0K9u/kC8o4+V3dmcXw1BeZORh1D
 S7gDZLLOOniNC7T6uzXa1XJ4Q7Idq8zeXIoZTafp1JqxaVTxxgQEOyLw9gRpKJM28/5v11sErDJv
 5slREy+tGFUW5Hc7jpmCb/v9U0pTU8NpNQ+XVzgREGrbL52gDtMXIH1A4JMpI82mQ//geZoYK2Dm
 JIlLZ7yIzD0BQh6v+9bgPSJO8GhmHNJNqJSwNu9IjkTbUVdWgAxEQnsFw9V1reimQypp8VAU/OLf
 rRE7DTOLXj3fLFHyZBBJLASo2uNwc1hNvbY8+pBcObMtlw7NHWPaM9oQ/C8ZMClkOaoMMpFpcO63
 XL5jUiRaL+z64fuKsUJAdkC9b5WV3qkU38F4o+leK+0rfoQx1wDweZAoQcZwW4XfkvMZDHxo8Mkg
 SBGQltV9Z6JsoFujAkQw5d0yJh4qHPDN09obTcHL9wYz+eqMYxWgf2OvLjphaIWS836LMjOMBf7H
 DJ/XqkLn5jUJ9sXXP6mFvJ/JSO8ysPEALvj43RYOHNAgfuw4oEjdK/AsSRXVKIbHx/EqEiOGvqVI
 hIBz1QafKFzelAnUL7sUY8MbTUfTqSA4Kthz8v6F7/bd6K4NKaexzirI3USqlUTpeXiMiMz153m8
 9MnYcrWc26U+yYcg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH 1/4] docs/system/riscv: Document the SpacemiT MusePi Pro board
Date: Thu, 17 Dec 2026 23:35:17 +0800
X-OQ-MSGID: <20261217153520.3034154-2-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217153520.3034154-1-2799485837@qq.com>
References: <20261217153520.3034154-1-2799485837@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.137; envelope-from=2799485837@qq.com;
 helo=out162-62-57-137.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:29:39 -0500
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the supported hardware, memory layout and limitations
of the MusePi Pro machine. Explain how to boot Linux using
OpenSBI and an external device tree.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 docs/system/riscv/spacemit-k1.rst | 84 +++++++++++++++++++++++++++++++
 docs/system/target-riscv.rst      |  1 +
 2 files changed, 85 insertions(+)
 create mode 100644 docs/system/riscv/spacemit-k1.rst

diff --git a/docs/system/riscv/spacemit-k1.rst b/docs/system/riscv/spacemit-k1.rst
new file mode 100644
index 0000000..59ce9a6
--- /dev/null
+++ b/docs/system/riscv/spacemit-k1.rst
@@ -0,0 +1,84 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+SpacemiT MusePi Pro board (``musepi-pro``)
+==========================================
+
+The ``musepi-pro`` machine models the Linux-visible subset of the SpacemiT K1
+SoC used on the MusePi Pro board.  It provides eight generic RV64 harts in two
+clusters of four.  It does not model the X60-specific ISA extensions or the
+board's complete peripheral set.
+
+Supported devices
+-----------------
+
+The current model provides:
+
+* Eight generic RV64 harts in a fixed 1-socket, 2-cluster, 4-core topology;
+* 8 GiB of RAM by default, or 16 GiB with ``-m 16G``; the first 2 GiB starts
+  at ``0x0`` and the remaining RAM starts at ``0x100000000``;
+* 256 KiB of on-chip SRAM at ``0xc0800000`` for the reset vector;
+* A SiFive-compatible PLIC at ``0xe0000000`` with 159 interrupt sources;
+* An ACLINT software interrupt and machine timer block at ``0xe4000000`` with
+  a 24 MHz timebase; and
+* The 32-bit-access 8250-compatible UART0 at ``0xd4017000`` on interrupt 42.
+
+The model expects a QEMU-specific MusePi Pro device tree describing the
+modeled devices.  QEMU validates the CPU, PLIC, CLINT and UART descriptions,
+updates the CPU ISA properties to match its CPU model, and sets the memory
+node to match the selected RAM size.  UART0 is described as ``ns16550a``
+with a 1.8432 MHz clock, matching the QEMU UART baud base.
+
+Boot options
+------------
+
+Firmware and Linux boot require an external QEMU-specific MusePi Pro DTB.
+The DTB must describe the eight K1 harts and the PLIC, CLINT, and UART0 at the
+addresses listed above.  The default RAM size and eight-hart topology should
+be used; the only supported RAM override is ``-m 16G``.
+
+.. code-block:: bash
+
+   $ qemu-system-riscv64 \
+       -machine musepi-pro \
+       -bios /path/to/opensbi-fw.bin \
+       -kernel /path/to/Image \
+       -initrd /path/to/initramfs.cpio \
+       -dtb /path/to/k1-musepi-pro-qemu.dtb \
+       -append "console=ttyS0,115200 earlycon=uart8250,mmio32,0xd4017000,115200" \
+       -nographic
+
+When using OpenSBI ``fw_dynamic.bin``, provide a next-stage image with
+``-kernel``.  Without one, the next-stage entry address is zero, inside the
+M-mode firmware region, and OpenSBI rejects the handoff.
+
+The model starts firmware at the low RAM bank and places the reset vector in
+SRAM.  The current `OpenSBI generic defconfig
+<https://github.com/riscv-software-src/opensbi/blob/master/platform/generic/configs/defconfig>`_
+enables both the K1 and K3 platform overrides.  The K1 override matches the
+DTB's ``spacemit,k1`` compatible and accesses K1-specific CSRs, CCI registers,
+and cluster boot-vector registers.  The `SpacemiT HSM driver
+<https://github.com/riscv-software-src/opensbi/blob/master/lib/utils/hsm/fdt_hsm_spacemit.c>`_
+also accesses private CPU wake and idle registers.  This machine does not
+implement those interfaces.
+
+For this QEMU model, build generic OpenSBI with
+``PLATFORM_SPACEMIT_K1``, ``PLATFORM_SPACEMIT_K3``, and
+``FDT_HSM_SPACEMIT`` disabled.  This leaves OpenSBI's generic hart-start path
+to use IPIs for harts already running in firmware.  This path has booted
+Linux 7.3.7 with eight harts and a serial console on ``musepi-pro``.
+
+An alternative tested firmware is built from the SpacemiT OpenSBI K1 branch
+at commit ``fe3b1fbb9a216d23a70988ee516ee60771417a7e`` using a generic
+configuration.  That source also needs QEMU-specific guards around private
+CSR and cache operations in common code; disabling the platform options
+alone is insufficient.  The guarded firmware is intended for this QEMU
+model and has booted Linux with eight harts and an interactive serial shell.
+
+Limitations
+-----------
+
+This is an early model intended for platform and firmware development.  It
+does not model the K1 boot ROM, DDR training, private CPU extensions, cluster
+wake-up registers, K1 clock and reset controllers, or peripherals beyond
+PLIC, CLINT/ACLINT, UART0, RAM, and SRAM.  The generic OpenSBI configuration
+described above is required for this boot path.
diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
index cc0ef4b..4bd4e66 100644
--- a/docs/system/target-riscv.rst
+++ b/docs/system/target-riscv.rst
@@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
    riscv/riscv-server-ref
    riscv/shakti-c
    riscv/sifive_u
+   riscv/spacemit-k1
    riscv/tt_atlantis
    riscv/virt
    riscv/xiangshan-kunminghu
-- 
2.34.1


