Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B41606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbkzQVOS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC8-0004pM-Nl; Mon, 21 Dec 2026 19:57:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC4-0004TY-EL
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:32 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC1-0006a2-V7
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:32 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so142205b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901048; x=1798505848; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PjsOOtQHIssJnYgEJw2U8e1rF2+AANNP4z8hk3Wdl40=;
 b=lbkzQVOSkVWtXp4aZCxXSJNb2dcYRZ5oMu3u97+D1wqz6ZVb65AZibiTRhi5zOZwk+
 BS6VMHdVHhUG0e0s7KLGqwlIeNqDJtQF3eLIG9QXavkxj4RWaV6e2c/b2kjBMWBRgLFS
 ty5gyoiiVhpD9+hP1o9ISI8YQW5ujCdnHK9nJSfYYsGDiZtiBeFw65vno0Wtmyg0fqPJ
 fBjmiThLBuRlHWEYt6QlkBg5cagCfXD36S5z9Y2V2TVjOvO3pED27AFdmUMYvy0jZU/2
 j3VWfqpSZlwf/t1nFCA2Wa4b3SN3KOQCugXAZcT+EeZewRdYSy4iceCgzsaPtXUkpmVk
 Arnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901048; x=1798505848;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PjsOOtQHIssJnYgEJw2U8e1rF2+AANNP4z8hk3Wdl40=;
 b=pK9iv4rx4A2uwLmAP/796FlETbj7PGKA2GE5k+sm5522vIJDYURH5IVpETBJQE6X9t
 ctdywIarSn//srg5RyTNzm9zkFur5aUYVKd3LTuVZ7BDwJu4PB5c4TOuSKh9+8bt2rb5
 nP2poX2NKlW3q0nkOiBicVCNZAlgs15fo+M+OpTsMfQ796P29TkAeW5dypqQpraZPN2W
 PIrU4S/rRYQ1E9V8vTA6NIrpt/9vQ6GvxtpjrRAPNAr0qaW5GpjRqY6/eTjEX548A+jw
 ZHQmqkwNrLv0zl6EcPgAXd9IWunx/OFjDH4dIqiKLmMH9SiDghVBNgLCqDIgLtR7YSQe
 qn3w==
X-Gm-Message-State: AB4q+uFDJr04GgpgHviIWKACGX6BNOZrj5ybDMclBleX7glktUyWDBIR
 N9HD3rp/FIQkOoBScWLyzh+UBoN6ipYYK0Y/TzQCEttnNco8ANIzCY8SFo7qjD3J
X-Gm-Gg: AZFdTZehwdUIs1nSqckfdx8Od+i7GtgADzgHPbQESuf8She4rymtxUBm15ei+xEZjnp
 XzICgMMgslasYhBtKyya42ueKo0EqeUzEtz7sLhuU6/CZVFVUf/2mGTLHrN9+KdTR5sGNlIXoIZ
 Hxn0DrxPNSzzZ6tQm+XF13r7MXPLKy8Ok6YgTLAxcO1+Yj8C8WzGEcDXZczLoHcrOdTUyTCN7k0
 GgWcGLg3l6GW/WWqrWKOZk/w1o2ZnEzMvGyJnMDDLVkoyXXixSiVCopoS4/Az2Yw22PcmK+rLad
 b0L4DTlP7lb8pZgR1potiXfPTnkPy4eMiAIY2GHTfJE7ZvZ3oiydhHHPwAGVSluw6R0Yznpo2tp
 C2l/gxh4Y02r2H46P1H3qahPGN85P0IeZldx6hGNUURuw6Zx4lV1Eno+Kfk0BLU2J03Q40NmdIf
 UZAXsJfTmyPTlQXhhN8YulO2BO9FOvm8g5QzOOnteq3wakEt5swHIoOVrYOnRetc1QDVMXX99DQ
 HdFqlr4oVzIsWipkeRjCe/4EOvttAiqR4Sa3CkKM8FSbJQyTYp5zbb/nRi+uX/w62uJlFy8rGY0
 h7+k7UUWvFQvp5Xnr+tcxV82H2lkhHGciol1fbOey38C/PWL11DWHTt1OfJoB5Ordrn3
X-Received: by 2002:a05:6a00:1916:b0:8e2:a121:fe32 with SMTP id
 d2e1a72fcca58-8f274e31079mr236849b3a.29.1797901048557; 
 Mon, 21 Dec 2026 16:57:28 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:28 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 83/91] target/riscv/tcg/cpu_helper.c: set write_gva for
 EXCP_BREAKPOINT
Date: Tue, 22 Dec 2026 10:51:14 +1000
Message-ID: <20261222005122.284896-84-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42d.google.com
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

We need to set hstatus.GVA when setting 'tval' with a guest virtual
address.

Fixes: 0099f6053410 ("target/riscv/debug: set tval=pc in breakpoint exceptions")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4813
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-8-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c               |  5 ++
 tests/tcg/riscv64/system/meson.build        |  5 ++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S | 84 +++++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 79661824b226..5fbaeda061eb 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2279,6 +2279,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             tval = env->bins;
             break;
         case RISCV_EXCP_BREAKPOINT:
+            /*
+             * tval is a guest virtual address whenever V=1 since
+             * no translation stage is involved here.
+             */
+            write_gva = env->virt_enabled;
             tval = env->badaddr;
             if (cs->watchpoint_hit) {
                 tval = cs->watchpoint_hit->hitaddr;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index ecf518d27973..d14a6871c020 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -196,6 +196,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-gva-ebreak.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-gva-ebreak.S b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
new file mode 100644
index 000000000000..69eea6b4ab69
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
@@ -0,0 +1,84 @@
+/*
+ * Test that a breakpoint taken from VS-mode into HS-mode sets hstatus.GVA,
+ * since stval holds a guest virtual address (the ebreak pc).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP_S   (1 << 11)
+#define MSTATUS_MPV     (1 << 39)
+#define HSTATUS_GVA     (1 << 6)
+#define CAUSE_BREAKPOINT 3
+
+	.option	norvc
+	.text
+	.global	_start
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	/* Delegate breakpoints from M-mode to HS-mode; hedeleg stays 0. */
+	li	t0, 1 << CAUSE_BREAKPOINT
+	csrw	medeleg, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* mret into VS-mode (MPP=S, MPV=1) at vs_code. */
+	li	t0, MSTATUS_MPP_S | MSTATUS_MPV
+	csrs	mstatus, t0
+	lla	t0, vs_code
+	csrw	mepc, t0
+	mret
+
+vs_code:
+	nop
+vs_ebreak:
+	ebreak
+	j	.
+
+hs_trap:
+	/*
+	 * Use a0 to write distinct error codes based on
+	 * what went wrong.  Makes for a more pleasant time
+	 * trying to find out why the test refuses to pass.
+	 */
+	csrr	t0, scause
+	li	t1, CAUSE_BREAKPOINT
+	li	a0, 1
+	bne	t0, t1, _exit
+
+	csrr	t0, stval
+	lla	t1, vs_ebreak
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 3
+	beqz	t0, _exit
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


