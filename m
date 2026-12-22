Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A1606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWM3yc6a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCD-0005HC-QD; Mon, 21 Dec 2026 19:57:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC7-0004nF-VE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:36 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC5-0006yG-4E
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:35 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so87694b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901051; x=1798505851; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e512jte7Ybe2+xlY4Cj4yC4VQuYgXGmANvHc6Mzm6B4=;
 b=zWM3yc6awuUiWSP+sXQUFcnZFTKCP2vC1jJ63kVL/P/jhO0v5IYYGBUZsZBK6+Rwhh
 2OlkLl8MsbfD16HazaKNguP+cuAotlEoLjshB6oy4q/CRvoBTyyc5jaDHDjMRmXgTQlG
 bfSJGSGeDnO1wqVf37SUlqqEeAaAj42ZURFUYuIPi2aZ9a6iL5ZQ64NadjV5x//ww5ku
 Pej1C9FBXC0hsxQlmbEXP4Al44/ooPOjsXxyknf7G0UWzlSOrWRhKDPtye6oKQQ4ONQ6
 jHaoV1ECJ3NF4nnDnqFhw8xBvK/jMNwbXCPTTQha4yhmy26bqV9BqQg54FVOv8bWKa9y
 fTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901051; x=1798505851;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e512jte7Ybe2+xlY4Cj4yC4VQuYgXGmANvHc6Mzm6B4=;
 b=xx+3F7hJUnW2uG/ZI8P79P9yXFscKVb3jcj2KyB0yKLUSGJ4VX/YCNvWFwrZnLzX72
 CqpE/Z6DEkdkVCFRVCTWdWurBCCYDh/TMoKTTSqPO493f8GpTRfXpxth02VdLKen1HBA
 CEuAtXyQCZJ4GQsUXO+rxZZYdctfVZi9m0Z/UuBb0xDrK5qkcibllotZTQIKKGPGGVWK
 aJeo51wKPVw4y1elSm2q6M9ebNJvWnJV9bCypPGSI+btvnY4yJcV/F2HgsV8W+1nwByw
 NSg1EQx5p82QKN2ba34UUlEd+IopJFkVEjn8IlnPQcx/0ziaXeJfTMfo0Q/bi2F14uxG
 8keQ==
X-Gm-Message-State: AB4q+uEHZ/EUKvMSUGuCwv6YfQkK/1sLKNMbMrWBVxrIa79+9ryQc1e+
 B5akumVgi3yeZNc0YnkAzpV7PRBjuGZAi9aCb3A/upZxPDpdZL+HI1w3FDbWvcQF
X-Gm-Gg: AZFdTZe7Uk5mjpWEooFhSf9kcYZqluV0QHB9OJxzWGR/CQ5bm1XM23vzDUXodVdE5bm
 VDL4cCvD3LE2pC+43NGn3PGo8OvbFE0CnBt7D/6UDHxs+MbHpXli4Qce3LLDnU8+PKCpz0p50L2
 1BrF1ZaOeNNVkHTN9xhUdneE6ZaNZw2evlPG9fPhejeZ6qNg4fiCahdRtI0+e/Xto+AvErWH+j9
 1GjIktab6iokiJjbrIXzakQqOjx+3pzK3DqWXFFj03tKPi97Mhmm1sz7oyOYhN+ow8r/vc/+bzz
 UnrL3y9w8Kg4XHC3NVch6gN+0Qb8y2gebbAuQbS3xaeH+fCehYUYDSzIpq/KuIw2a5I5/zY7meD
 7eidTxhgRwni72YSyCEEjCCeO7NdTe2Zj6ufGmX6BbxM4olH9qBRegUtnYQbvgBLH3Q7edb7mAj
 2mosJEyorWycAUr+Ibqzf+1SQpaDbmwMFrVTT6zaITPeRvL7OUdJHGwfRIrcGZ+Tt/6ekIfCsmJ
 q/bue2BzRFJpBO5clZ7n6aa/UZo2zVHEttogcCVDaogfIIjTn5M5QQ077nVIs9CPT31HXzAbnBF
 a0B9OIuoWiF9MxoYMj/5+JBB45yB6F8VlzPxRvX14LzzZx7gNX0/mPg9/KY+J033hyTg
X-Received: by 2002:a05:6a00:181c:b0:8f2:3911:f08e with SMTP id
 d2e1a72fcca58-8f274e08315mr284084b3a.41.1797901051200; 
 Mon, 21 Dec 2026 16:57:31 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:30 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 84/91] target/riscv/tcg: use 'write_gva' to write mstatus.GVA
Date: Tue, 22 Dec 2026 10:51:15 +1000
Message-ID: <20261222005122.284896-85-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x429.google.com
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

We're doing some things we shouldn't w.r.t mstatus.GVA:

1 - we're setting it if we think GVA needs to be 1 but we're not
  clearing it otherwise.  This causes GVA to retain its value from a
  previous exception;

2 - there are cases where, with M-mode and V=0, we're still writing a
  guest virtual address in tval.  HLV insns are one case where that
  happens.  In the current logic, (env->virt_enabled && tval) is the
  only condition that GVA is set.  We're not considering the 'write_gva'
  flag that, in this case, is being set correctly;

3 - there are other cases where (env->virt_enabled && tval) can be true
  but GVA shouldn't be set.  An example is an illegal insn exception
  taken into VS-mode into M: we're setting "tval = env->bins;" and
  env->virt_enabled will be 'true' but the spec says that, for this
  case, GVA will be zero.  Note that in that same label we're not
  setting 'write_gva'.

Note that 'write_gva' is correct for both (2) and (3).  It seems to
be the case that this flag knows more about mstatus.GVA than the current
existing (env->virt_enabled && tval) check and we should rely on it
instead.

Always write mstatus.GVA with 'write_gva' if we're trapping into M-mode
and we have RVH.  This will ensure that we have the best guess available
about GVA, either clearing it or setting it.

Note: a small comment in 'mtval2' was added to clarify that it is
independent of mstatus.GVA.

Fixes: 9034e90ad995 ("target/riscv: Convert MSTATUS MTL to GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4594
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-9-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c                |   8 +-
 tests/tcg/riscv64/system/meson.build         |  10 ++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S     |  91 +++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S | 113 +++++++++++++++++++
 4 files changed, 219 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 5fbaeda061eb..1a250d0f7145 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2418,10 +2418,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             }
             env->mstatus = set_field(env->mstatus, MSTATUS_MPV,
                                      env->virt_enabled);
-            if (env->virt_enabled && tval) {
-                env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
-            }
+            env->mstatus = set_field(env->mstatus, MSTATUS_GVA, write_gva);
 
+            /*
+             * Note that mtval2 can be set even if mstatus.GVA is zero
+             * (e.g. double trap exceptions) so this is fine.
+             */
             mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index d14a6871c020..c3b9d8a86829 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -201,6 +201,16 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mstatus-gva-hlv.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+
+  'test-mstatus-gva-illegal.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-mstatus-gva-hlv.S b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
new file mode 100644
index 000000000000..f5fbe7df7f44
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
@@ -0,0 +1,91 @@
+/*
+ * Test that a hlv fault will set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_GVA                             (1 << 38)
+#define RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT      21
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	/*
+	 * hlv accesses are done with the effective privilege of the
+	 * guest, so PMP applies even in M-mode.  Allow all memory.
+	 */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	/* NAPOT, RWX.  */
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	lla	t0, trap
+	csrw mtvec, t0
+
+	/*
+	 * Enable two-stage translation (Sv39x4 in hgatp) pointing to an
+	 * empty (all zeroes) root page table in .data.  Sv39x4 root tables
+	 * are 16KiB and must be 16KiB aligned.
+	 */
+	lla		t0, gstage_root_pt
+	srli		t0, t0, 12
+	/* Mode = 8 (Sv39x4).  */
+	li		t1, 8 << 60
+	or		t0, t0, t1
+	csrw		hgatp, t0
+	hfence.gvma	zero, zero
+
+	/* Set vsatp to Bare, i.e. guest virtual == guest physical.  */
+	csrw		vsatp, zero
+	hfence.vvma	zero, zero
+
+	/* This should trigger a load guest page fault into M-mode. */
+	li      a0, 0x1000
+	hlv.w   a1, (a0)
+
+	/* hlv must fault; reaching this point is an error. */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Assert that we got ourselves a load guest-page fault.  */
+	csrr	t0, mcause
+	li	t1, RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, mstatus
+	li      t1, MSTATUS_GVA
+	and	t0, t0, t1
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
+	.balign	16384
+gstage_root_pt:
+	.space	16384
+
+	.balign	16
+semiargs:
+	.space	16
diff --git a/tests/tcg/riscv64/test-mstatus-gva-illegal.S b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
new file mode 100644
index 000000000000..091443594c2d
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
@@ -0,0 +1,113 @@
+/*
+ * Test that an illegal instruction from VS mode into M mode
+ * does not set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP		(0b11 << 11)
+#define MSTATUS_MPV		(1 << 39)
+#define MSTATUS_GVA		(1 << 38)
+#define RISCV_EXCP_ILLEGAL_INST	2
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* All traps go to M-mode.  */
+	csrw	medeleg, zero
+
+	/*
+	 * We need to set PMP to avoid that 'mret' to lower priv
+	 * cause an insn access fault ...
+	 */
+	li      t0, -1
+	csrw    pmpaddr0, t0
+	/* NAPOT, RWX */
+	li	t0, 0x1F
+	csrw	pmpcfg0, t0
+
+	/*
+	 * Set mstatus to drop into VS-mode:
+	 * - MPP (12:11) = 01 (S-mode)
+	 * - MPV (39) = 1 (V mode enabled)
+	 */
+	li	t1, MSTATUS_MPP | MSTATUS_MPV
+	csrc	mstatus, t1
+	li	t1, (1 << 11) | MSTATUS_MPV
+	csrs	mstatus, t1
+
+	lla	t0, vs_mode
+	csrw    mepc, t0
+	mret
+
+vs_mode:
+	/*
+	 * This should always throw an illegal insn excp
+	 * if we're not on machine mode.  In other words,
+	 * we'll go to 'trap'.
+	 */
+	csrr	t0, mstatus
+
+	/* If we're here we failed.  */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Check for illegal insn cause.  */
+	csrr	t0, mcause
+	li	a0, 2
+	li	t1, RISCV_EXCP_ILLEGAL_INST
+	bne	t0, t1, _exit
+
+	/*
+	 * In theory we could skip checks for MPP and MPV to
+	 * assert we came from VS-mode (what else could happen?).
+	 * Alas, life is hard, writing ASM tests is harder and
+	 * all sorts of weird stuff happens.
+	 */
+	csrr	t0, mstatus
+	li	a0, 3
+	srli	t1, t0, 11
+	andi	t1, t1, 0b11
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	li	a0, 4
+	srli	t1, t0, 39
+	andi	t1, t1, 1
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	/* Finally, check if GVA is zero.  */
+	li	a0, 5
+	li	t1, MSTATUS_GVA
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/* We made it.  */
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
+semiargs:
+	.space	16
-- 
2.56.1


