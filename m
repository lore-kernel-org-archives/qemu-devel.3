Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E07606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tlCmfBji
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRV-0005tE-A4; Sat, 19 Dec 2026 05:13:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRF-0005k0-Bv; Sat, 19 Dec 2026 05:13:18 -0500
Received: from [115.124.30.100] (helo=out30-100.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR7-0006u2-Ec; Sat, 19 Dec 2026 05:13:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675175; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=Rj+70fFjpK3uyd3VQ3uzzp3vFImEJ9gdsP4gNAztPKc=;
 b=tlCmfBji6Pjl4Qs8X+uIsvoncGbEak7N0FECyCQnYNe/rL9RWqZSMd4K3JKXDDgpEvda6XwUESmqgZXU6jbriBxcdHxDmdJPLhX0FF0eo0rESqnrmjksrX6uXOJ/qLtAgWCm4MSvCUU7aQZ7NFSHJDhlUHTQVCd6oo8V0P0Yh70=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R791e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0XHgY9bd_1797675174; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9bd_1797675174 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:54 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:50 +0800
Subject: [PATCH RFC v2 9/9] tests/tcg/riscv: Check Zl instruction fetches
 and halfword alignment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-9-691207cdf9c6@linux.alibaba.com>
References: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
In-Reply-To: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-riscv@nongnu.org, Weiwei Li <liwei1518@gmail.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 TANG Tiancheng <lyndra@linux.alibaba.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=7575;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=MkynwCgpaa2Trp157deC4PHvGHKUnCah5FQjicR2Kxo=;
 b=QwbRoNl8uWwLBJ0VkuzFuBab7kdnk1Uv/eyx3cUFoilZH0BaOamdQFCvkbPKlRDmu7eQoTsBy
 fRGrF344Wx9ATbYST9/oHgqcFb0CuVkXQ1WtuxvlwdUFdAeboQTZOmC
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.100 (deferred)
Received-SPF: pass client-ip=115.124.30.100;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-100.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use unsupported custom encodings to distinguish illegal instruction
exceptions after a complete fetch from instruction access faults
when PMP denies access to a required parcel.

Check complete 6-byte and 8-byte fetches within a page and instruction
access faults when a fetch crosses into a non-executable page. Verify
that read-ahead does not cause premature instruction access faults
when PMP permissions differ within a page.

Disable C and Zca to verify that Zl provides IALIGN=16 independently
of compressed instruction support.

AI-used-for: tests
Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 MAINTAINERS                          |   1 +
 tests/tcg/riscv/test-zl.S            | 221 +++++++++++++++++++++++++++++++++++
 tests/tcg/riscv32/system/meson.build |   7 ++
 tests/tcg/riscv64/system/meson.build |   7 ++
 4 files changed, 236 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9d7a5e9ffc0f3cb3ce042e9481437e8842e8d3ef..ab5dee972d5967152353a6123d1ce5dbf2eb408f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -382,6 +382,7 @@ F: include/hw/riscv/
 F: common-user/host/riscv*
 F: tests/functional/riscv32
 F: tests/functional/riscv64
+F: tests/tcg/riscv/
 F: tests/tcg/riscv32/
 F: tests/tcg/riscv64/
 F: tests/qtest/iommu-riscv-test.c
diff --git a/tests/tcg/riscv/test-zl.S b/tests/tcg/riscv/test-zl.S
new file mode 100644
index 0000000000000000000000000000000000000000..9d31444a8250c669f45d1ace3abbeedd614074ec
--- /dev/null
+++ b/tests/tcg/riscv/test-zl.S
@@ -0,0 +1,221 @@
+/*
+ * Zl lengths, required fetches and IALIGN=16 with C/Zca disabled.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+    .option norvc
+    .option norelax
+    .text
+    .balign 4096
+    .global _start
+
+    /* s0: faulting PC; s1: cause; s2: tval; s3: resume PC. */
+    .macro expect_exception cause, offset=0
+    li s1, \cause
+    lla s3, 1f
+    jalr zero, \offset(s0)
+1:
+    .endm
+
+_start:
+    lla t0, trap_handler
+    csrw mtvec, t0
+    csrw mie, zero
+    li s4, 0
+    csrr t0, misa
+    andi t0, t0, 4
+    bnez t0, failed
+
+    /*
+     * Lock two read-only PMP regions so they also apply in M-mode:
+     * the last word of one page (NA4) and a separate 4 KiB page (NAPOT).
+     * Allow S-mode access everywhere else.
+     */
+    lla t0, noexec_word
+    srli t0, t0, 2
+    csrw pmpaddr0, t0
+    lla t0, noexec_page
+    srli t0, t0, 2
+    ori t0, t0, (4096 / 8 - 1)
+    csrw pmpaddr1, t0
+    li t0, -1
+    csrw pmpaddr2, t0
+    li t0, 0x1f9991             /* RWX NAPOT, locked R NAPOT, locked R NA4 */
+    csrw pmpcfg0, t0
+
+    /*
+     * These CPUs do not implement this 48-bit custom encoding, so a
+     * complete fetch leads to an illegal instruction exception.
+     * Fetching parcel D would instead cause an instruction access fault.
+     */
+    lla s0, page_tail
+#if __riscv_xlen == 64
+    li s2, 0x5a692468005f
+#else
+    li s2, 0x2468005f
+#endif
+    expect_exception 2
+
+    /* Change only C. Both 64-bit and reserved lengths require D. */
+    lla s2, noexec_page
+    li t0, 0x5a63
+    sh t0, 4(s0)
+    fence.i
+    expect_exception 1
+    li t0, 0x5a7f
+    sh t0, 4(s0)
+    fence.i
+    expect_exception 1
+
+    /* Move A and B forward by two bytes so that C faults instead. */
+    addi s0, s0, 2
+    li t0, 0x2468005f
+    sw t0, 0(s0)
+    fence.i
+    expect_exception 1
+
+    /* The ADDI must execute before fetching the protected word. */
+    lla s0, noexec_word
+    mv s2, s0
+    li a0, 0
+    expect_exception 1, -4
+    li t0, 1
+    bne a0, t0, failed
+
+    lla s0, insn64
+#if __riscv_xlen == 64
+    li s2, 0x9abc5a632468005f
+#else
+    li s2, 0x2468005f
+#endif
+    expect_exception 2
+
+    /* JAL and a word-aligned BEQ must reach halfword targets. */
+    jal zero, half_jal
+    j failed
+    .balign 4, 0
+    .2byte 0
+half_jal:
+    j branch_entry
+    .balign 4, 0
+branch_entry:
+    beq zero, zero, half_branch
+    j failed
+    .balign 4, 0
+    .2byte 0
+half_branch:
+    lla t0, half_return
+    andi t1, t0, 3
+    li t2, 2
+    bne t1, t2, failed
+    csrw mepc, t0
+    csrr t1, mepc
+    bne t0, t1, failed
+    li t1, 0x1800
+    csrs mstatus, t1
+    mret
+    .balign 4, 0
+    .2byte 0
+half_return:
+    lla s0, compressed
+    li s2, 1
+    expect_exception 2
+
+    /* Check the same reserved encoding in M-mode and S-mode. */
+    lla s0, insn_reserved
+#if __riscv_xlen == 64
+    li s2, 0x9abc5a7f2468005f
+#else
+    li s2, 0x2468005f
+#endif
+    expect_exception 2
+    li t0, 8
+    bne s4, t0, failed
+
+    lla t0, supervisor_trap_handler
+    csrw stvec, t0
+    li t0, 4
+    csrw medeleg, t0
+    csrw mepc, s0
+    li t0, 0x1800
+    csrc mstatus, t0
+    li t0, 0x800
+    csrs mstatus, t0
+    mret
+
+    .balign 4, 0
+trap_handler:
+    csrr t0, mcause
+    bne t0, s1, failed
+    csrr t0, mepc
+    bne t0, s0, failed
+    csrr t0, mtval
+    bne t0, s2, failed
+    addi s4, s4, 1
+    csrw mepc, s3
+    mret
+
+    .balign 4, 0
+supervisor_trap_handler:
+    csrr t0, scause
+    bne t0, s1, failed
+    csrr t0, sepc
+    bne t0, s0, failed
+    csrr t0, stval
+    bne t0, s2, failed
+    j passed
+
+    /* Use the custom opcode group (inst[6:5] = 10) on a generic CPU. */
+insn64:
+    .2byte 0x005f, 0x2468, 0x5a63, 0x9abc
+insn_reserved:
+    .2byte 0x005f, 0x2468, 0x5a7f, 0x9abc
+compressed:
+    .2byte 0x0001, 0
+
+    .balign 4, 0
+passed:
+    li a0, 4
+    lla a1, pass
+    .balign 16
+    slli zero, zero, 31
+    ebreak
+    srai zero, zero, 7
+    li a0, 0
+    j exit
+failed:
+    li a0, 1
+exit:
+    lla a1, semiargs
+#if __riscv_xlen == 64
+    sd a0, 8(a1)
+#else
+    sw a0, 4(a1)
+#endif
+    li a0, 0x20
+    .balign 16
+    slli zero, zero, 31
+    ebreak
+    srai zero, zero, 7
+    j .
+
+    .org 0x1000 - 8
+    addi a0, zero, 1
+noexec_word:
+    nop
+
+    .org 0x2000 - 6
+page_tail:
+    .2byte 0x005f, 0x2468, 0x5a69
+noexec_page:
+    .2byte 0x9abc
+
+    .data
+    .balign 8
+semiargs:
+#if __riscv_xlen == 64
+    .dword 0x20026, 0
+#else
+    .word 0x20026, 0
+#endif
+pass:
+    .asciz "Zl PASS\n"
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 117ae6fbce4a0e26fea242a2a86fc7f6ecb448a4..d910c1d398fc299e93cd1c42d5520e6ca489b3fa 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -22,6 +22,13 @@ tests += {
   },
 }
 
+tests += {
+  '../riscv/test-zl.S': {
+    'cflags': cflags + ['-march=rv32i_zicsr_zifencei'],
+    'qemu_args': ['-cpu', 'rv32,x-zl=true,c=false,zca=false', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv32' in emulators
   tcg_tests += {
     'riscv32-softmmu': {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9edab1fd7ad0f4d1536677a84819ca2b6e878278..7bd623faa814ec3506c15b5ad26e8762864a47ee 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -88,6 +88,13 @@ tests += {
   }
 }
 
+tests += {
+  '../riscv/test-zl.S': {
+    'cflags': cflags + ['-march=rv64i_zicsr_zifencei', '-mabi=lp64'],
+    'qemu_args': ['-cpu', 'rv64,x-zl=true,c=false,zca=false', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {

-- 
2.43.0


