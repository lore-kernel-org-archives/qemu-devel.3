Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C104606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5NfrtAX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC7-0004le-S2; Mon, 21 Dec 2026 19:57:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC2-0004Ig-Qz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:30 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC0-0006DN-93
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:30 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so194684b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901046; x=1798505846; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IOU/BZkO668IIqHrTUlnJ+JPHM8X5lclw0WeS5SkAj8=;
 b=N5NfrtAXssWbsbQkcLZANTV/0+XBGP4/guJMqZDHPgZfmhw6SPxyT+12dJkk1FxFQC
 89csypqztQfpGHINT+m5IEO4sLVDZzM25DAR0/I5w8/Yj3l0s0aWTP1r+H3KLDolnhfd
 RdbYGvAoNFbTjrUWy4KNNhidRx3h0rg/bLdxBThCGZalUL28qEvh/m9BvypqL5BGwBb2
 Epf9ee51Up1RAJWglR8CdjUZq1ayVWqbVwKA04vsfG68M/XGd46U3f+3WLT29v97rcsj
 ruwDCNKN3zv7AkLoXWqiP2wWfzonitg7rewItMpqr8XTEnY3VYlgZfIrhWXfycRKWCoY
 5KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901046; x=1798505846;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IOU/BZkO668IIqHrTUlnJ+JPHM8X5lclw0WeS5SkAj8=;
 b=ENu34WoVlhM5+6HH1rKX1+f/pnctWfPhQLCIPItTpcq24anc9EtaaoRsogwV+HUBGe
 Smtsdcj36TqKuCm6C57U0PSg3Wkbcj361Y+rUg5/C9y+Sy7TRxahYULesgSCVSVJhn4Q
 mAQSQPANUeZkMMz9UwyofLdZuiaX8vwID4vqnMgcCcKZ6Sh8b98iy4EztDFq4KOjkUnY
 BDMrYBM5Esm5fpluNN+W3AjGU2VXjcSI5wallCaskh1Fa5vG/SUiTVdspLU6gslrahGy
 FjKrP/PCWylOef8oBOjUYcj4MFQGxK/dB6pMOMKRg8vv6KxIfk5pi20mUhMpsaELEx9x
 xc1w==
X-Gm-Message-State: AB4q+uHu/NzVWf5IpHlIMECetSSBvBCA9WSO6Tnp6eWxHjTvoaXRUaxl
 0H+LfuuueCj3JdDEKLgQn6LtsKYnjOdSnfGCDTPIYyNS0XxzI6E4KnQRVD/mF11K
X-Gm-Gg: AZFdTZf2UVh2HhLUHxXzdAKnJAtxf98B1vKWljDRFnNKWnzlXwAP5tQay51fHa+55lT
 c0w9hdFsBiSoSKHE7Tmqcxg2QK+inpiPSShMiLRjGhQqFe+Kfe49DLNaRaFYPE+fE0sSdC9uW0H
 UbeWhafyXn8F3unTOISr+r66RenHzQN2Y8l0Mp3SvmzbtvtOlm0CNUTGs1HTPD2mQNa76k7c+yy
 8Q3jqljIh1Ugx2dAxlSyHIAUFqenx53M228Fk55eU4mOs671Egtd7BNNRpZmp7qsZdxHJwslYsU
 SSZFrEH9NqyMpcqefA8ryyZtOdzopNriGaIkJgSa5i0AFZ2/ft+Q29XFisnaGEahEXuDz6vnt3t
 I7M7PQbLynGVSNzE5mclJ7RrPQ2L7+yosfXb/SaYA7b9ZaHtMGom+M1fqPbBJxOWYRQMMGxOHib
 HtOzOZWQcL5oSvGCAMY2LiMhfnvgn4lwLX1a1us8160Uk6JCCkNK5coes0lw35JySrqjnQSx0Nz
 AB9PkPSDjLAQ9XsS+18kLd/BBbPIdBQyhKEaibuAVMhq6thcpD619fYNfJnT+5F4qL5jVVdEYi4
 i6J2ZiEhEO6W2GGuHVMub3Yhyhy/jALw3Y/GACvbU29fKml7SEGj4Fg1vPxcUNJXla2l
X-Received: by 2002:a05:6a00:3d44:b0:8e0:cbfa:350d with SMTP id
 d2e1a72fcca58-8f274d78ccdmr327192b3a.26.1797901046045; 
 Mon, 21 Dec 2026 16:57:26 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:25 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 82/91] target/riscv: check excp_cause before using
 env->guest_phys_fault_addr
Date: Tue, 22 Dec 2026 10:51:13 +1000
Message-ID: <20261222005122.284896-83-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42f.google.com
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Gitlab 4955 [1] reports that htval/mtinval2 is being wrongly set in two
cases:

1 - access fault raised during a G-stage page table read that hits a
physical address with no memory;

2 - after setting htval/mtval2, traps that doesn't go in the tlb_fill
path ends up retaining the old htval/mtinval2. E.g. an 'ebreak'.

To fix (1) we could tinker with get_physical_address() and
riscv_cpu_tlb_fill(), i.e. the two places where we're setting
guest_phys_fault_addr, and try to not set the value when we're not sure
we're going to use it.  This isn't trivial because at that point we
don't know the exact fault we're going to throw. (2) can be fixed by
going after the ebreak path and clearing guest_phys_fault_addr.

We're going for a more easier and robust solution: set htval/mtinval2
only for eligible exceptions: (INST/LOAD/STORE_AMO)_GUEST_FAULTs.  For
all other exceptions htval/mtinval2 are cleared, regardless of the
current value we're storing in env->guest_phys_fault_addr.

This fixes (1) because we're not setting htval for non-eligible faults
and, as a bonus, we don't have to worry about address translation
setting guest_addr when it shouldn't.  It also fixes (2) because paths
that aren't clearing env->guest_phys_fault_addr never triggers a guest
fault that sets htval.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4955

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-7-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c                 |  24 ++-
 tests/tcg/riscv64/system/meson.build          |   5 +
 .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
 3 files changed, 169 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 9382619370ce..79661824b226 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2152,6 +2152,24 @@ static void riscv_do_nmi(CPURISCVState *env, target_ulong cause, bool virt)
     riscv_cpu_set_mode(env, PRV_M, false);
 }
 
+static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
+                                          bool async,
+                                          uint32_t excp_cause)
+{
+    if (async) {
+        return 0;
+    }
+
+    switch (excp_cause) {
+    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
+    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
+    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
+        return env->guest_phys_fault_addr;
+    default:
+        return 0;
+    }
+}
+
 /*
  * Handle Traps
  *
@@ -2353,13 +2371,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                                          env->priv);
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, true);
 
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
 
                 virt = false;
             } else {
                 /* Trap into HS mode */
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
             }
             env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
@@ -2399,7 +2417,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
             }
 
-            mtval2 = env->guest_phys_fault_addr;
+            mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
             virt = false;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 3eec2cc6d0d9..ecf518d27973 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -191,6 +191,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htval-zero-access-fault.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htval-zero-access-fault.S b/tests/tcg/riscv64/test-htval-zero-access-fault.S
new file mode 100644
index 000000000000..516eab2f3de5
--- /dev/null
+++ b/tests/tcg/riscv64/test-htval-zero-access-fault.S
@@ -0,0 +1,143 @@
+/*
+ * Test that htval/mtval2 are zero when a load access fault is raised
+ * because a G-stage page table read hits a physical address with no
+ * memory.  This is not a guest-page fault, so the CSRs must not
+ * carry a guest physical address.
+ *
+ * Reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4955.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define LOAD_ACCESS_FAULT	5
+
+#define mstatus_MPP_S		(1 << 11)
+#define hstatus_SPV		(1 << 7)
+#define hstatus_SPP		(1 << 8)
+
+#define CSR_MTVAL2		0x34b
+
+/* No memory is mapped here in the virt machine. */
+#define NOMEM			0x2000000000
+
+/* Start of RAM in the virt machine, see semihost.ld. */
+#define RAM_BASE		0x80000000
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* Allow S-mode access through PMP (NAPOT, RWX).  */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/*
+	 * G-stage root table (Sv39x4):
+	 * - entry 0 is a non-leaf PTE (V=1, R=W=X=0) pointing to a page
+	 *   with no memory.
+	 * - entry 2 identity maps the 1 GiB at RAM_BASE (our code) as a
+	 *   leaf with V, R, W, X, U, A, D set.
+	 */
+	lla	t0, gstage_root_pt
+	li	t1, ((NOMEM >> 12) << 10) | 1
+	sd	t1, 0(t0)
+	li	t1, ((RAM_BASE >> 12) << 10) | 0xdf
+	sd	t1, 16(t0)
+
+	srli	t0, t0, 12
+	li	t1, (8 << 60)
+	or	t0, t0, t1
+	csrw	hgatp, t0
+	hfence.gvma
+
+	/* GVA == GPA. */
+	csrw	vsatp, zero
+
+	/* Phase 0: the access fault is taken into M-mode. */
+	li	s0, 0
+	csrw	medeleg, zero
+
+enter_vs:
+	/* sret into VS-mode (SPV=1, SPP=1) */
+	li	t0, hstatus_SPV | hstatus_SPP
+	csrs	hstatus, t0
+	lla	t0, vs_payload
+	csrw	sepc, t0
+	sret
+
+vs_payload:
+	/*
+	 * The VS-stage is Bare, so the G-stage walk starts right away
+	 * and reads the PTE from NOMEM: load access fault.  Use a
+	 * non-zero GPA, otherwise a stale htval could not be told apart
+	 * from zero.
+	 */
+	li	t0, 0x1000
+	ld	t1, 0(t0)
+	j	_fail
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, CSR_MTVAL2
+	bnez	t0, _fail
+	bnez	s0, _fail
+
+	/* Phase 1: delegate the access fault to HS-mode and try again. */
+	li	s0, 1
+	li	t0, (1 << LOAD_ACCESS_FAULT)
+	csrw	medeleg, t0
+	j	enter_vs
+
+hs_trap:
+	csrr	t0, scause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, htval
+	bnez	t0, _fail
+	/* We must have gone through the M-mode phase first. */
+	beqz	s0, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+
+# Exit code in a0
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+
+	.balign	16
+semiargs:
+	.space	16
+
+# Root G-stage page table (16 KiB aligned for Sv39x4)
+.section .bss
+	.align 14
+gstage_root_pt:
+	.space 16384
-- 
2.56.1


