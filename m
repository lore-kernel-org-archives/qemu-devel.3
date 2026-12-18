Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02D2606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wIwI24Iy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeT8K-0005gx-9L; Fri, 18 Dec 2026 03:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT8D-0005ey-9Y; Fri, 18 Dec 2026 03:16:05 -0500
Received: from out203-205-221-245.mail.qq.com ([203.205.221.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT87-0000Q5-Ka; Fri, 18 Dec 2026 03:16:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797581746; bh=0d095cqEZK9uriQmYP/2uuj2Y5cH08FoUtRGUMmLMvM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=wIwI24IyJZHlDH46ja4OaOuEvc3siYGyy4E8bkXsR+698eUpG22Ly26xjB6Jtnr3h
 rHrNf1r9ndcDMatOfWXtF32FWMUn0EFFLla/gDzJKEcOh/ADVFaqKB7IvnXa+GYMg7
 bQoDqNmzR7fAg28GP+z3vR+yHb3rBGKu/Pvpjjjg=
Received: from localhost.localdomain ([223.11.53.139])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id 3E2B6A8C; Fri, 18 Dec 2026 16:15:34 +0800
X-QQ-mid: xmsmtpt1797581734tf0jldid8
Message-ID: <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
X-QQ-XMAILINFO: MR/iVh5QLeiejEubTVCqHQRDoDAIIn94DtxvD/FzAmmwTpCm8OJREGH8w32PGJ
 oKcsN/ZgbvzV1C6uX2xM8fslgcH0QzkRuHXdbfBHtgqiA6zA26T0y+bHsr8kZag/SPOsdzqMyjPf
 a2QiO5yr/0IXfLEZDx96d+WXWVPd5e/VlZNKIxx9RZFby/vU8/4edYRkWr8SA5wNTbi0wvtyaYB5
 CwaEE9a1d6QGaEwfi5aNz6wnsXYSH5zDmtjwUTHf5acToAgHOIuJJ5AiXbEkVenvFWIBHSRH81iY
 qIqORV/PlKdzNBY6wymRIKsThQk0MEGBry+HlbLBueTuBFOT6lAA1RXjSolOIqspwZZGin03e3vL
 4CGyhNCycjIbHEaFNxU4G9lH8wvkt5tSqMFSDPMH+LC9wMGubwxKQeZsY1EHi3LqOKmpUT0I1ybU
 WCDOezzwDKVXDBx3nVwzy6AaAcH8PCGXwPg/rK8bYF19CarIRMeqd1NIAMkXDGSCriMGtyw3stAq
 iypMp2fySRjRks2CRzWCZK3SyHOGoy1IijGWTDZ2raxFqgSiPs/Qaiao+Lqid6XiDmE8W2n+hpvc
 hXCZlka5YG0ve9i5AQOy8xe408tfiODNTX5mIC3eAf8DE3lPLpr6QaoQbJjgVMR7vFrFcQVHymsm
 SpRzHTQWv1p/+XkM+sWLlpFUecYghVIYiYtdGUXuXjg94RLuJXf5DUhwtGj0NvCVEdcd5PVZT/P9
 6sLVJJA8bQJDI6sb3uY/nPyTQPKP1VQc6NGaUwCMXWYN+h+3GqQn7y+BM8chQripbFKgcdcSzgp1
 SazDDKLiL81Y12DNEK7BRQVG0FeSwHAue48c8gEK8+OkJPGGB9gcTH/jL7FiyQlpSJCS8uR6pHbr
 zFJkaAG/S7bXuTtMCfyOoUVLCquk84Lj0szGASeaORi961jBHbn/iC5LDnPn1d/vwcTOwO7a/2MB
 rmW7N2oHvWD5CQTUY/loidbG25E+9gzn4Z5kOIvE9y60rjYGpw1eAI83T5qmPbe8Ldwvz6Ue1f20
 63nDoDs54zTVWL8PEyGNeu9j87t9cDr8Mx4HCxjPalWvB35xEZekRAB96+B5GrvHO5VC9PIPOzMv
 WbXApdc8CWNhkiRSYJZJrGmAXQUw==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH RESEND 1/4] docs/system/riscv: Document the SpacemiT MusePi
 Pro board
Date: Fri, 18 Dec 2026 16:15:27 +0800
X-OQ-MSGID: <20261218081530.3052570-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.245; envelope-from=2799485837@qq.com;
 helo=out203-205-221-245.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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


