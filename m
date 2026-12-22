Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E872606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ej9L7B/U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCC-00058t-Ay; Mon, 21 Dec 2026 19:57:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC9-0004w4-Sq
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:37 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC7-0007Ix-ML
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:37 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3bba3afdf60so125794a91.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901054; x=1798505854; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=stpDv0PTHeZg1JjMrocS1W9jBky90yq8+2ssilwzWKk=;
 b=ej9L7B/UoJUpT6u9LVGWJ7toszzoYiBTgSvx960KBOR+U9EElpkjYOV/cv529xWGsW
 YIDKISOXfLj6kEUsSNpWf5tTZ/TDBOYdG6EK3jouJ7aFNab7PYGmVQoIxRaYMu/GUXU3
 YBBtJZ/mkkAnq5C0XTsBlhoXFkVV9bjJgXL4zdKPt3zIQhVFXyrV3PjWh8jZfloHRmEP
 qXt10Cj6OXWcZr3fT7Fc/PzVOBQTL7Z+dEITYJFHnncjl7FWwusfVbiEnLgMcTiO1g1+
 +XUpTXasOocQ1Pp5lG/bH41P9LWzu/FDsu35tgRbt/6wX4+F5+HtSetWEwpHtIfJUOer
 2ksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901054; x=1798505854;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=stpDv0PTHeZg1JjMrocS1W9jBky90yq8+2ssilwzWKk=;
 b=XSfUPLQoLDEpgMQEwPgNYBsINADIZh2LVnIQFvFMTrFpd+dfyNBlceZrAaNNh/cRpz
 ZY3lGDhbe8VVSh57J0HxofNlvtnAouYA7jbFsaCLOscvC2oDrtrhZ3mZobKxxpD0In1J
 8JoLrXRZu4pcxVFEHD4kJF+8uDy+P19uLjvDCCgoc0xG9f1RxkTUarwdC3JXpKK7DoBE
 s8DJtKpeFEXNQwip9bq0HFZPEVHzP+9aX2V0L3QgN6wYZ53+Of7CbAUbijECiL1ruUQL
 jfaIEJr1LCIcVEH5GYxLL9dd7EAUT63fvEWlV7YKEr0n8yaLB34fSvqHkW+CHU/4WBlu
 vwJQ==
X-Gm-Message-State: AB4q+uEEwUuxCchtaaco9GL/bFgbI9qWNrUsgJWXBDUO/JbhwEzCH5P8
 Ab/s+ExlSeOrOSS01PNjOKnCZ2vQDVhJFIPv0As6Yl4EINNeDdKZ9IIFmr4q7qCS
X-Gm-Gg: AZFdTZdsRtO5ahiaR53q3tOqBYt7eDwxMRcA1ft6uEw+5EjeAcfwQ9d/fSL9AosZFSo
 ngLbj8/PquUW1lxc5Np2hKfrbRmjYBQ3h3Uf5JMrCJdhkmTFn0OfvtJn+yZRenI6F6Vk+vqVpHz
 XY1UNA7McpQ/Mf6nbS7njsmkRKLlWy6GQG7u9BbI1ZLMy2ASUGzGOy05a0Yhs+Xnd+CpYyoVOg6
 KCaKUHzIeOOTs7s82qs/CzBCB3eSAW3aSviTfaYc6k9Y0Yj8nFxRBXmo4ojFe0bwBKDgjqVrfFi
 KZnvqTzbk2zOSDUYxAqSqSZz9/UhHS/xwKkYP1xeejNNAv0JFpJqlmKtH743gH2g9moyhy4FR2o
 C5Mq0q3H+548w11qoQlwffgrx8DO3URCIEUNUWznxwca/5nYATA9fjuPr//AvruPDEMmpAcjoLL
 aauNZRaq7oiVwq/QKIF6UPjKN2Z+SvZ2LRs9I5QwZwByO/8Qtp7I3MeBgGStn5Wy2oEuGQ91H7t
 Uif5/grdhHi6v5eIE8cDK1WXUbBFcBLwNQ8Sxuh4WMKrEWM4OY9xA2hOb5JliyHnb3vcW5iYM2H
 haw9IwLIleRbV7iCrZU2yaDNcnolJPeSrnHamI/GjaU5xG3GJJ9ep8akm0uIl/EVqkTCdA==
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id
 98e67ed59e1d1-3bbbb7bcb26mr398843a91.52.1797901053823; 
 Mon, 21 Dec 2026 16:57:33 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:33 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 85/91] target/riscv/tcg: do not change hstatus/htinval/htinst
 in VS-mode traps
Date: Tue, 22 Dec 2026 10:51:16 +1000
Message-ID: <20261222005122.284896-86-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x102c.google.com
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

We can't change hstatus, htinval and htinst in VS-mode traps.  Gate all
these changes using (!vsmode_exc).  There's also no need to clear
write_gva in the vsmode_exc code path.

The attached testcase for this issue [1] was a little too much this
time.  Lots of macros, two trap entries in different modes and so on.  I
decided to cave and used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4951

AI-used-for: tests
Fixes: 3067553993ae ("target/riscv: Set htval and mtval2 on execptions")
Fixes: 8e2aa21b0a0d ("target/riscv: Update [m|h]tinst CSR in riscv_cpu_do_interrupt()")
Fixes: 86d0c457396b ("target/riscv: Fixup setting GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4951
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-10-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c            |  12 ++-
 tests/tcg/riscv64/system/meson.build     |   5 +
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S | 129 +++++++++++++++++++++++
 3 files changed, 142 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 1a250d0f7145..525880bea31e 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2368,7 +2368,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                               cause == IRQ_VS_EXT)) {
                     cause = cause - 1;
                 }
-                write_gva = false;
             } else if (env->virt_enabled) {
                 /* Trap into HS mode, from virt */
                 riscv_cpu_swap_hypervisor_regs(env);
@@ -2384,7 +2383,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
                 htval = get_guest_phys_fault_addr(env, async, cause);
             }
-            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
 
         s = env->mstatus;
@@ -2399,10 +2397,16 @@ void riscv_cpu_do_interrupt(CPUState *cs)
         env->scause = cause | ((target_ulong)async << (sxlen - 1));
         env->sepc = env->pc;
         env->stval = tval;
-        env->htval = htval;
-        env->htinst = tinst;
         env->pc = (env->stvec >> 2 << 2) +
                   ((async && (env->stvec & 3) == 1) ? cause * 4 : 0);
+
+        /* A trap into VS-mode can't touch hstatus, htval and htinst.  */
+        if (!vsmode_exc) {
+            env->htval = htval;
+            env->htinst = tinst;
+            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
+        }
+
         riscv_cpu_set_mode(env, PRV_S, virt);
 
         src = env->sepc;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c3b9d8a86829..0ebd7d6fd3a8 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -211,6 +211,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hs-csrs-vs-trap.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hs-csrs-vs-trap.S b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
new file mode 100644
index 000000000000..2632d49f0bba
--- /dev/null
+++ b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
@@ -0,0 +1,129 @@
+/*
+ * Test that a trap taken into VS-mode does not modify hstatus.GVA, htval
+ * or htinst. These are HS-level state, written only by traps taken into
+ * HS-mode.
+ *
+ * A breakpoint is delegated to VS-mode via medeleg and hedeleg. The
+ * ecall from VS-mode (never delegated) brings us back to M-mode, where
+ * the three registers are checked against the values set up before.
+ *
+ * AI reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4951.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ */
+
+#define MSTATUS_MPP_S   (1 << 11)
+#define MSTATUS_MPV     (1 << 39)
+#define HSTATUS_GVA     (1 << 6)
+#define CAUSE_BREAKPOINT 3
+#define CAUSE_VS_ECALL  10
+
+#define HTVAL_VAL       0x45670
+#define HTINST_VAL      0x3000
+
+#define CSR_HEDELEG     0x602
+#define CSR_VSTVEC      0x205
+
+	.option	norvc
+	.text
+	.global	_start
+
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	lla	t0, vs_trap
+	csrw	CSR_VSTVEC, t0
+
+	/* Delegate breakpoints M -> HS (medeleg) and HS -> VS (hedeleg). */
+	li	t0, 1 << CAUSE_BREAKPOINT
+	csrw	medeleg, t0
+	csrw	CSR_HEDELEG, t0
+
+	/* Set up the state that must survive a trap into VS-mode. */
+	li	t0, HTVAL_VAL
+	csrw	htval, t0
+	li	t0, HTINST_VAL
+	csrw	htinst, t0
+	li	t0, HSTATUS_GVA
+	csrs	hstatus, t0
+
+	/*
+	 * Save what htval/htinst read back, in case an implementation
+	 * does not hold the values as written.
+	 */
+	csrr	s1, htval
+	csrr	s2, htinst
+
+	/* Sanity check: the setup itself must have worked. */
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 1
+	beqz	t0, _exit
+
+	/* mret into VS-mode (MPP=S, MPV=1) at vs_code. */
+	li	t0, MSTATUS_MPP_S | MSTATUS_MPV
+	csrs	mstatus, t0
+	lla	t0, vs_code
+	csrw	mepc, t0
+	mret
+
+vs_code:
+	ebreak
+	/* Not reached: the breakpoint is taken into VS-mode. */
+	li	a0, 2
+	j	_exit
+
+vs_trap:
+	/* Trap taken into VS-mode. Go back to M-mode. */
+	ecall
+	j	.
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, CAUSE_VS_ECALL
+	li	a0, 3		/* not the ecall from vs_trap */
+	bne	t0, t1, _exit
+
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 4		/* hstatus.GVA was cleared */
+	beqz	t0, _exit
+
+	csrr	t0, htval
+	li	a0, 5		/* htval was overwritten */
+	bne	t0, s1, _exit
+
+	csrr	t0, htinst
+	li	a0, 6		/* htinst was overwritten */
+	bne	t0, s2, _exit
+
+	li	a0, 0
+
+/* Exit code in a0. */
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+
+	/* Semihosting call sequence. */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.56.1


