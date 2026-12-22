Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D0F606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNlM8j5/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAZ-0006MQ-HE; Mon, 21 Dec 2026 19:55:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9U-0004mR-UO
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:53 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9S-0002BT-M0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:52 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8f2468a852dso132100b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900889; x=1798505689; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iTLKNYY3VkgJHBLKKI9tCtHRORn3ACd29+5gcRxKtdk=;
 b=kNlM8j5/52Qy5ybkKoQ1/j8Fd+YmT2KVJZOmEp5GjQtApDqWKFpcFNZnUIxfDldFYe
 T1UKFNwYrco+4ffqxwEa1J9sPmWj9ufdazQ8eQvSGae40xMsIq7n50r/NiFd0zXIh5gB
 Fga5NY42QF+3c0tRdVZVAvjnhR7IpMHP8JHaFeeX3iF3Z1K/mvHx07ZCumjorxcmHSzY
 ksqKKEmIvKneQNE0PHueGQx7upuPdVR4bDPREtO1V1eYsML+3sfht3VYGcZXr/lVoPwO
 zf/HMJDzODBZ/W+tTOBZWCpSqnFOkNCgdbiCHPNNTdNYaDf3EmOAdAC+uYttYoc8cg+9
 EseA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900889; x=1798505689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iTLKNYY3VkgJHBLKKI9tCtHRORn3ACd29+5gcRxKtdk=;
 b=sDZWfw/48uuq68mv/jGbbuosdxlKEVgoIN6rtWi667SwNA1iuWy6tesfDnhQmfXCtO
 C32uvn+XJg284NwlgfwSaA3zqjtbiB4BGEQ4qvhWGZ2MjSVwgllkpzQU4kCFu591LcT6
 8+UhIsOX+DO0y/RFW1AvTXSBEm3gHot3pN7nm744PWDnm11bmMfw12F/qTH93P2Rb1Tj
 aAXjo+jd4Qx987k8qn+9fEVW5oi2Ex/do3iApZmOVHYAj/B+uEX82SztdC9Sei4yqoiK
 c3z3LqdwcMElbvJ9Uc6qdfEBVqaiiwWDLZZq20+oky2Qi1kyKQacaynQeWIcEvH3HlBM
 RRkg==
X-Gm-Message-State: AB4q+uEYQoJNDk60Q4V+4Xr2KK6nDe9z6+YvHXpWm0Z51RyvPBLvrev/
 0KhIR5tl7FqmZyA29bLYkhy7dV4P8+GKXQ/TV9onOEPdAUjDwqL3pLKnl/A8LG27
X-Gm-Gg: AZFdTZfDWb7GMdwswIiXaQUFVrmoAaKV+0wel+qOp8vzyriucQh/2SQ3J/GREE3sS1q
 rKg56yVsuacuIpKcFY1a9Er04PR20niU/Znl09VNV+5MJ1IjO4ZsVRn1Qddj9VJkQEZjiSIfh4R
 ljjEf/3dnd3J5npWo+y8L/Q/7yYghlz/qLtiqi2VMwBogw/OIVuNJzZEwO1PrYDDHppYXiw0Zug
 WpLOEczR2nTA1xVM6XQ8vZYjfZolrLirx9o74zoPXwGd8O84JtUH9ijnIWDSpbo+ijB4ojLbfqv
 QOhzq3G6J52LjBEhijJh1chl6mbMssJt/5sxPM5MW6uaib/bjT3XYqEnG8RrJSisjPyeYLCqzI4
 bYHjeIXkUO8BTZtEMKloLR9EGwT7Oo5YkLwIkEcn3zVFduoKfKzFdniUxqe6bThfPwNpc/BZWTt
 SMCLBYvExACs8hFPyS4mFgzi9zPGAGg5u6dZ0nCXYcajqgVF2o6kjj2KB7emGAsrCXXCmWqDuBe
 hxY/n1tgOHW+66f4aHvHKvpjuMfpHCl7fWQAZ10Fxa3oZQniquZeXN/BFcbSTnBqFTKmNY/h6/I
 ouNo8GNt1OcPpmdh3rFIXhy4Att4vUX2eC/5ySWxDggesBRSgLbcz806Wqtf4FaGIMBC
X-Received: by 2002:a05:6a00:190a:b0:8f2:4a4b:2112 with SMTP id
 d2e1a72fcca58-8f274e281e8mr281673b3a.48.1797900889092; 
 Mon, 21 Dec 2026 16:54:49 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:48 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zephyr Li <fritchleybohrer@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 25/91] target/riscv: save ELP in MPELP for NMIE=0 exceptions
Date: Tue, 22 Dec 2026 10:50:16 +1000
Message-ID: <20261222005122.284896-26-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42c.google.com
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

From: Zephyr Li <fritchleybohrer@gmail.com>

The Smrnmi specification, section 8.5, "RNMI Operation", states:

  If the hart encounters an exception while executing in M-mode with the
  mnstatus.NMIE bit clear, the exception is an RNMI exception. Trap state
  is still saved in the regular M-mode CSRs and the handler returns with
  MRET.

riscv_cpu_do_interrupt() instead saves ELP in mnstatus.MNPELP on this
path. MRET restores ELP from mstatus.MPELP, so the expected landing-pad
state is lost.

Always save ELP in mstatus.MPELP for M-mode exceptions. Keep MNPELP for
the actual RNMI interrupt path, which returns with MNRET.

Add a TCG test that checks ELP preservation across an NMIE=0 M-mode
exception and MRET.

Fixes: 0266fd8b56a4 ("target/riscv: Add Zicfilp support for Smrnmi")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4223
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Message-ID: <20261106044306.90168-1-fritchleybohrer@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c           |  18 +---
 tests/tcg/riscv64/system/meson.build    |  12 +++
 tests/tcg/riscv64/test-zicfilp-smrnmi.S | 117 ++++++++++++++++++++++++
 3 files changed, 131 insertions(+), 16 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-zicfilp-smrnmi.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 58e98e975c29..33d6b41ceb25 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2386,23 +2386,9 @@ void riscv_cpu_do_interrupt(CPUState *cs)
 
         src = env->sepc;
     } else {
-        /*
-         * If the hart encounters an exception while executing in M-mode
-         * with the mnstatus.NMIE bit clear, the exception is an RNMI exception.
-         */
-        nnmi_excep = cpu->cfg.ext_smrnmi &&
-                     !get_field(env->mnstatus, MNSTATUS_NMIE) &&
-                     !async;
-
-        /* handle the trap in M-mode */
-        /* save elp status */
+        /* Save ELP for MRET. */
         if (cpu_get_fcfien(env)) {
-            if (nnmi_excep) {
-                env->mnstatus = set_field(env->mnstatus, MNSTATUS_MNPELP,
-                                          env->elp);
-            } else {
-                env->mstatus = set_field(env->mstatus, MSTATUS_MPELP, env->elp);
-            }
+            env->mstatus = set_field(env->mstatus, MSTATUS_MPELP, env->elp);
         }
 
         if (riscv_has_ext(env, RVH)) {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9edab1fd7ad0..4c7f7589711b 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -88,6 +88,18 @@ tests += {
   }
 }
 
+tests += {
+  'test-zicfilp-smrnmi.S': setup + {
+    # Keep .org 0x100 at the configured RNMI exception vector.
+    'cflags': cflags + ['-Wl,--build-id=none'],
+    'qemu_args': [
+      '-cpu', 'rv64,zicsr=true,zicfilp=true,smrnmi=true',
+      '-global', 'rv64-riscv-cpu.rnmi-exception-vector=0x80000100',
+      qemu_args,
+    ],
+  },
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {
diff --git a/tests/tcg/riscv64/test-zicfilp-smrnmi.S b/tests/tcg/riscv64/test-zicfilp-smrnmi.S
new file mode 100644
index 000000000000..1dcd01200c79
--- /dev/null
+++ b/tests/tcg/riscv64/test-zicfilp-smrnmi.S
@@ -0,0 +1,117 @@
+/*
+ * Test that an M-mode exception taken with mnstatus.NMIE clear saves ELP in
+ * mstatus.MPELP, so that it is restored by MRET.  MNPELP is reserved for the
+ * actual RNMI path, which returns with MNRET.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norvc
+
+	.equ	CSR_MNSTATUS, 0x744
+	.equ	CSR_MSECCFG, 0x747
+	.equ	MNSTATUS_NMIE, 1 << 3
+	.equ	MNSTATUS_MNPELP, 1 << 9
+	.equ	MSECCFG_MLPE, 1 << 10
+	.equ	MSTATUS_MPELP, 1 << 41
+	.equ	EXCP_INST_ACCESS_FAULT, 1
+	.equ	EXCP_SW_CHECK, 18
+	.equ	SW_CHECK_FCFI_TVAL, 2
+
+	.text
+	.global	_start
+_start:
+	/* Verify that NMIE is clear before exercising the exception path. */
+	csrr	t0, CSR_MNSTATUS
+	andi	t0, t0, MNSTATUS_NMIE
+	bnez	t0, fail_nmie
+
+	/* Enable landing-pad checks in M-mode, then start a new TB. */
+	li	t0, MSECCFG_MLPE
+	csrs	CSR_MSECCFG, t0
+	j	tracked_jump
+
+tracked_jump:
+	/* Make a Zicfilp-tracked indirect jump to an address that faults. */
+	li	t1, 0
+	jalr	zero, 0(t1)
+
+	/*
+	 * The instruction access fault should have redirected to the handler.
+	 */
+	li	a0, 1
+	j	_exit
+
+fail_nmie:
+	li	a0, 6
+	j	_exit
+
+	/* Must match rnmi-exception-vector in system/meson.build. */
+	.org	0x100
+rnmi_exception:
+	csrr	t0, mcause
+	li	t1, EXCP_INST_ACCESS_FAULT
+	beq	t0, t1, handle_fetch_fault
+	li	t1, EXCP_SW_CHECK
+	beq	t0, t1, handle_sw_check
+
+	li	a0, 4
+	j	_exit
+
+handle_fetch_fault:
+	/* This is an M-mode exception and will return with MRET. */
+	csrr	t0, mstatus
+	li	t1, MSTATUS_MPELP
+	and	t0, t0, t1
+	beqz	t0, fail_mpelp
+
+	csrr	t0, CSR_MNSTATUS
+	andi	t0, t0, MNSTATUS_MNPELP
+	bnez	t0, fail_mnpelp
+
+	lla	t0, resume_non_lpad
+	csrw	mepc, t0
+	mret
+
+resume_non_lpad:
+	/* MRET must restore ELP, so this instruction must not retire. */
+	li	a0, 1
+	j	_exit
+
+handle_sw_check:
+	csrr	t0, mtval
+	li	t1, SW_CHECK_FCFI_TVAL
+	bne	t0, t1, fail_tval
+
+	li	a0, 0
+	j	_exit
+
+fail_mpelp:
+	li	a0, 2
+	j	_exit
+
+fail_mnpelp:
+	li	a0, 3
+	j	_exit
+
+fail_tval:
+	li	a0, 5
+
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


