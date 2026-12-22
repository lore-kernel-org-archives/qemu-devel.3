Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24070606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1t0zoom
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBH-0002JG-6S; Mon, 21 Dec 2026 19:56:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAv-0000AO-KJ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:21 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAr-0005aC-WD
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:21 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so188770b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900977; x=1798505777; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9SmfuYDVr/nlQRJGCEXAlXmHbOAEuvl8WhmCU26gXFU=;
 b=Z1t0zoom9K8qzyr/6VoCfG/jOdbhELcbz3MandDUL1f42oNJZflxqEPt7zqcliWXI7
 AarzVW8wmvON/vlClSp3V7rZuX6EkllelbzeCnf3ZGWODn/xrZc+0LqcwhxS8zO15suu
 lMMfiaXB8dzSOih++SVLEEeAVxhO6dQ4JHam/AcDDagKnDrUjGfmuoNAYR92CfGqjYCP
 LDR8+XW65FpVPbVi4JUwCyIKJw80Ng7KXbRp5+fx9q6nRNO1E7it8NR86EGJqdbIcfeY
 oBr+haNbamu2uDArkjf4c3P+RVH8vyNJjh3xFKf9QNj2ctJd+fXaByV8x7wsYlfBxFFy
 +lKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900977; x=1798505777;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9SmfuYDVr/nlQRJGCEXAlXmHbOAEuvl8WhmCU26gXFU=;
 b=kZOyVBL2bj6hukQlvWvQNUrXIrDnehr1ic0t3GA2L1BESW9tZdtGCxXrx58t9uNKNN
 6TSTOALnlgoZjeGlpSx8xWF2j02ydtRuPgngWxBYQCqtad3Y/t0wVF8ji3U5SuAF6vus
 1vB80ucQAINGm8BBzlBp097wQJmzzIR7Kh7rebVwIyU8U+qTRAHhpe3dYTgI8KG4047A
 25+WImrE3yawworNDYj0Uddg5ex6SbrEmkjPyvk+Q6/8QzfZNwaBb8ZsmOialdEaVnqy
 n0So9yoD5k9uj9Sb+87oAcNLNeiZpuF6AYszJXscK5QWzdBnUT6+JVsNNoKk5ORStNz+
 NJgA==
X-Gm-Message-State: AB4q+uFBUT/bZWeUVfoK4zHRI99Cx4nZPLfzuodgdhksQOzDkyxckKdx
 Q0P0K/oh0npn13Up3Ke4TQGkXiWbrpnJoPoxUu1hUFCI9vzg4zpoq6nw+FJxj/SY
X-Gm-Gg: AZFdTZeGlk4wFVa/1cdOYnDJCEg3wkwD0rQjmEFEqzKkex321wUk1FY2oNDjCzI1qZ+
 q0WTWXZe+J8nl+M0RJzNoARjfqt6E8xyB6TI8dfuNe3x9Hs5f+X6+Lf9itJbSgM1ab8ikbMMaKD
 CM9jsXZgcYHpaOvJhd1vCuoE8bnnkr2/ZmXq1gicZv0dCYuhXHV8PoMwiInXJ2w9V03za7M4tAE
 Qa9baNZHVafCtqxM1m7WXo2JrmtpkBRdQDH9d9O8gpYAqAyywy/woXB/xFxdVrAiitPhm5wYa6A
 u/IdW6bN48PWND74vekY+8LPqa0jAUdZZTyFaqJqBlkY7P+er63NrYFYQY/tTPvrKJ8gycK19ft
 gLEYMTqd5BMGh4nBEck9cfJO+CP3p2GwpU3EFB6q+zCTligu3DYyYFzPf/wYRdFb9+hqQpK/Wzr
 YbB09PlKvAqHyPaVgm4OHCjXffd4SMvBPRgWjdvicNWYpq6+GP5QbvFXNlgJ9zJUfdi2eitzndK
 Ozg8au0ltiVo1ORlu/GIEPIaUMzQK3vTFQmZK0pFLYLVQ+Gtr5L7u/6reZ94treLeUJFlNJTPRn
 OiQOukvpGWvvj83mP92TLS3OTmVhPHWhMhaRlbOha2uOECFrFN/SwmA7CCp/TjJjjYMx
X-Received: by 2002:a05:6a00:9507:b0:8e0:d2ac:6ecd with SMTP id
 d2e1a72fcca58-8f274dd33e6mr339641b3a.15.1797900976396; 
 Mon, 21 Dec 2026 16:56:16 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:15 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 57/91] target/riscv/tcg: refactor mseccfg_csr_write()
Date: Tue, 22 Dec 2026 10:50:48 +1000
Message-ID: <20261222005122.284896-58-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42a.google.com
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

We have a couple of Gitlab issues that lands on mseccfg_csr_write().
Both are related to bits that are WPRI/read-only being written, bits
that are supposed to behave as usual being considered sticky and so on.

mseccfg_csr_write() is in a weird shape.  We have a 'mask' variable that in
theory is a write mask like write_mstatus() and others use, but then
we're clearing 'val' directly using 'mask' in certain conditions.  The
sticky bits check is also using 'mask', which includes bits that aren't
sticky, and then all sorts of fun and games happen (see [1]).  And in
the end we're doing 'env->mseccfg = val' and writing whatever is left in
'val',  which can and will include WPRI bits.

The function was introduced by 2582a95c3c46 and it already had problems
with the WPRI bits being written since there were no write mask concept in
it.  Commit 33ca99a111b4 introduced a 'mask' variable that isn't exactly
a write mask, or even a clear mask, and it has sticky bits mixed in
middle.

I tried to do minimal code changes to address these bugs, but with the
current structure it can't be done without making things even weirder.
So I decided to rewrite it as follows:

- 'mask' is now a classic write mask variable, like write_mstatus() and
  others use;
- a new 'sticky_bits_mask' variable is added.  Sticky bits aren't
  handled the same as regular bits and we're now making a clear
  distinction between them;
- env->mseccfg is calculated by writing the writable mask and
  IORing the sticky bits;
- there are no bit clearing of 'val' if there's no smepmp present.

These changes are enough to fix GL4818.  Tests for a second gitlab bug
(GL4680) are added as support for the refactory.  We'll solve the latter
in the next patch.

Fixes: 2582a95c3c46 ("target/riscv: Add ePMP CSR access functions")
Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4818
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-15-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/pmp.c                        | 61 ++++++++++++------
 tests/tcg/riscv32/system/meson.build          | 20 ++++++
 tests/tcg/riscv32/test-mseccfg-bits-1.S       | 56 +++++++++++++++++
 tests/tcg/riscv32/test-mseccfg-bits-2.S       | 56 +++++++++++++++++
 tests/tcg/riscv32/test-mseccfg-bits-3.S       | 56 +++++++++++++++++
 tests/tcg/riscv32/test-mseccfg-bits-4.S       | 55 ++++++++++++++++
 tests/tcg/riscv64/system/meson.build          | 10 +++
 tests/tcg/riscv64/test-mseccfg-pmm-clear.S    | 63 +++++++++++++++++++
 tests/tcg/riscv64/test-mseccfg-pmm-reserved.S | 63 +++++++++++++++++++
 9 files changed, 421 insertions(+), 19 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-1.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-2.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-3.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-4.S
 create mode 100644 tests/tcg/riscv64/test-mseccfg-pmm-clear.S
 create mode 100644 tests/tcg/riscv64/test-mseccfg-pmm-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 17ec81f02816..5ea52d55a84b 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -687,9 +687,11 @@ target_ulong pmpaddr_csr_read(CPURISCVState *env, uint32_t addr_index)
  */
 void mseccfg_csr_write(CPURISCVState *env, uint64_t val)
 {
-    int i;
-    uint64_t mask = MSECCFG_MMWP | MSECCFG_MML;
-    uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
+    uint64_t sticky_bits_mask = 0;
+    uint64_t mask = 0;
+
+    trace_mseccfg_csr_write(env->mhartid, val);
+
     /* Update PMM field only if the value is valid according to Zjpm v1.0 */
     if (riscv_cpu_cfg(env)->ext_smmpm &&
         riscv_cpu_mxl(env) == MXL_RV64 &&
@@ -697,30 +699,51 @@ void mseccfg_csr_write(CPURISCVState *env, uint64_t val)
         mask |= MSECCFG_PMM;
     }
 
-    trace_mseccfg_csr_write(env->mhartid, val);
+    if (riscv_cpu_cfg(env)->ext_smepmp) {
+        bool rlb_writable = true;
+
+        /*
+         * RLB cannot be enabled if it's already 0 and
+         * if any regions are locked.
+         */
+        if (!MSECCFG_RLB_ISSET(env)) {
+            uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
 
-    /* RLB cannot be enabled if it's already 0 and if any regions are locked */
-    if (!MSECCFG_RLB_ISSET(env)) {
-        for (i = 0; i < pmp_regions; i++) {
-            if (pmp_is_locked(env, i)) {
-                val &= ~MSECCFG_RLB;
-                break;
+            for (int i = 0; i < pmp_regions; i++) {
+                if (pmp_is_locked(env, i)) {
+                    rlb_writable = false;
+                    break;
+                }
             }
         }
-    }
 
-    if (riscv_cpu_cfg(env)->ext_smepmp) {
-        /* Sticky bits */
-        val |= (env->mseccfg & mask);
-        if ((val ^ env->mseccfg) & mask) {
+        if (rlb_writable) {
+            mask |= MSECCFG_RLB;
+        }
+
+        sticky_bits_mask |= MSECCFG_MMWP | MSECCFG_MML;
+        val |= (env->mseccfg & sticky_bits_mask);
+
+        if ((val ^ env->mseccfg) & sticky_bits_mask) {
             tlb_flush(env_cpu(env));
         }
-    } else {
-        mask |= MSECCFG_RLB;
-        val &= ~(mask);
     }
 
-    env->mseccfg = val;
+    if (riscv_cpu_cfg(env)->ext_zicfilp) {
+        mask |= MSECCFG_MLPE;
+    }
+
+    if (riscv_cpu_cfg(env)->ext_zkr) {
+        if (riscv_has_ext(env, RVS)) {
+            mask |= MSECCFG_SSEED;
+        }
+
+        if (riscv_has_ext(env, RVU)) {
+            mask |= MSECCFG_USEED;
+        }
+    }
+
+    env->mseccfg = (env->mseccfg & ~mask) | (val & (mask | sticky_bits_mask));
 }
 
 /*
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 79ad7b89ac0e..44388af101a1 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -37,6 +37,26 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max,smdbltrp=on', qemu_args],
   },
+
+  'test-mseccfg-bits-1.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv32,u=off,h=off,s=off,zkr=on,zicfilp=off', qemu_args],
+  },
+
+  'test-mseccfg-bits-2.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv32,smepmp=true,zkr=false,zicfilp=false', qemu_args],
+  },
+
+  'test-mseccfg-bits-3.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv32,zkr=false,zicfilp=true', qemu_args],
+  },
+
+  'test-mseccfg-bits-4.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv32,zkr=true', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv32' in emulators
diff --git a/tests/tcg/riscv32/test-mseccfg-bits-1.S b/tests/tcg/riscv32/test-mseccfg-bits-1.S
new file mode 100644
index 000000000000..ffa88f5f2f7c
--- /dev/null
+++ b/tests/tcg/riscv32/test-mseccfg-bits-1.S
@@ -0,0 +1,56 @@
+/*
+ * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.
+ *
+ * With "rv32,u=off,h=off,s=off,zkr=on,zicfilp=off" we expect no
+ * bits being written in mseccfg.
+ *
+ * Based on Gitlab 4680 testcase.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	t0, -8		// all ones except bits 2:0
+	csrs	CSR_MSECCFG, t0	// mseccfg
+	csrr	t1, CSR_MSECCFG
+
+	/* WPRI fields are always read-only zero.  */
+	li	t2, 0xfffff8f8	// WPRI bits 31:11 and 7:3 (RV32 low half)
+	and	t3, t1, t2
+	bnez	t3, _fail
+
+	/*
+	 * USEED: read-only zero if not zkr or no U-mode.
+	 * SSEED: read-only zero if not zkr or no S-mode.
+	 * MLPE: read-only zero if no Zifilp present.
+	 */
+	srli	t3, t1, 8
+	andi	t3, t3, 7	// USEED, SSEED, MLPE -> bits 1, 2, 3
+	bnez	t3, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
diff --git a/tests/tcg/riscv32/test-mseccfg-bits-2.S b/tests/tcg/riscv32/test-mseccfg-bits-2.S
new file mode 100644
index 000000000000..acc022784d4f
--- /dev/null
+++ b/tests/tcg/riscv32/test-mseccfg-bits-2.S
@@ -0,0 +1,56 @@
+/*
+ * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.
+ *
+ * With "rv32,smepmp=true,zkr=false,zicfilp=false" we expect no bits
+ * being written in mseccfg.
+ *
+ * Based on Gitlab 4680 testcase.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	t0, -8		// all ones except bits 2:0
+	csrs	CSR_MSECCFG, t0	// mseccfg
+	csrr	t1, CSR_MSECCFG
+
+	/* WPRI fields are always read-only zero.  */
+	li	t2, 0xfffff8f8	// WPRI bits 31:11 and 7:3 (RV32 low half)
+	and	t3, t1, t2
+	bnez	t3, _fail
+
+	/*
+	 * USEED: read-only zero if not zkr or no U-mode.
+	 * SSEED: read-only zero if not zkr or no S-mode.
+	 * MLPE: read-only zero if no Zifilp present.
+	 */
+	srli	t3, t1, 8
+	andi	t3, t3, 7	// USEED, SSEED, MLPE -> bits 1, 2, 3
+	bnez	t3, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
diff --git a/tests/tcg/riscv32/test-mseccfg-bits-3.S b/tests/tcg/riscv32/test-mseccfg-bits-3.S
new file mode 100644
index 000000000000..2c0501bf9649
--- /dev/null
+++ b/tests/tcg/riscv32/test-mseccfg-bits-3.S
@@ -0,0 +1,56 @@
+/*
+ * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.
+ *
+ * with "rv32,zkr=false,zicfilp=true" only MLPE should be set.
+ *
+ * Based on Gitlab 4680 testcases.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	t0, -8		// all ones except bits 2:0
+	csrs	CSR_MSECCFG, t0	// mseccfg
+	csrr	t1, CSR_MSECCFG
+
+	/* WPRI fields are always read-only zero.  */
+	li	t2, 0xfffff8f8	// WPRI bits 31:11 and 7:3 (RV32 low half)
+	and	t3, t1, t2
+	bnez	t3, _fail
+
+	/*
+	 * USEED: read-only zero if not zkr or no U-mode.
+	 * SSEED: read-only zero if not zkr or no S-mode.
+	 * MLPE: must be enabled since we have Zifilp present.
+	 */
+	srli	t3, t1, 8
+	andi	t3, t3, 7	// USEED, SSEED, MLPE -> bits 1, 2, 3
+	li	t2, 4
+	bne	t3, t2, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
diff --git a/tests/tcg/riscv32/test-mseccfg-bits-4.S b/tests/tcg/riscv32/test-mseccfg-bits-4.S
new file mode 100644
index 000000000000..952c4bb96465
--- /dev/null
+++ b/tests/tcg/riscv32/test-mseccfg-bits-4.S
@@ -0,0 +1,55 @@
+/*
+ * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.
+ *
+ * with "rv32,zkr=true" we expect USEED and SSEED to be set.
+ *
+ * Based on Gitlab 4680 testcases.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	t0, -8		// all ones except bits 2:0
+	csrs	CSR_MSECCFG, t0	// mseccfg
+	csrr	t1, CSR_MSECCFG
+
+	/* WPRI fields are always read-only zero.  */
+	li	t2, 0xfffff8f8	// WPRI bits 31:11 and 7:3 (RV32 low half)
+	and	t3, t1, t2
+	bnez	t3, _fail
+
+	/*
+	 * USEED and SSEED: present.
+	 * MLPE: read-only since we don't have Zifilp.
+	 */
+	srli	t3, t1, 8
+	andi	t3, t3, 7	// USEED, SSEED, MLPE -> bits 1, 2, 3
+	li	t2, 3
+	bne	t3, t2, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index d91e28a4d213..c6968dc37a07 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -166,6 +166,16 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mseccfg-pmm-clear.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+
+  'test-mseccfg-pmm-reserved.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-mseccfg-pmm-clear.S b/tests/tcg/riscv64/test-mseccfg-pmm-clear.S
new file mode 100644
index 000000000000..c03dbb01ffce
--- /dev/null
+++ b/tests/tcg/riscv64/test-mseccfg-pmm-clear.S
@@ -0,0 +1,63 @@
+/*
+ * Test if mseccfg.PMM is cleared correctly.  From Gitlab 4818:
+ *
+ * "Smmpm: mseccfg.PMM (bits 33:32) is a WARL field whose legal
+ *  values are 00, 10 and 11.  Write 11, then clear it with csrc:
+ *  it must read 00 (00 is the reset value, so it is supported).
+ *  Pass (exit 0): PMM reads 00 after the clear."
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Write (11) to PMM (bits 33:32).  */
+	li	t0, 3
+	slli	t0, t0, 32
+	csrs	CSR_MSECCFG, t0
+
+	csrr	s0, CSR_MSECCFG
+
+	/* Clear PMM.  */
+	csrc	CSR_MSECCFG, t0
+
+	/* Read mseccfg again.  PMM must read 00.  */
+	csrr	s1, CSR_MSECCFG
+	srli	t1, s1, 32
+	andi	t1, t1, 3
+	snez	a0, t1
+
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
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
+.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
diff --git a/tests/tcg/riscv64/test-mseccfg-pmm-reserved.S b/tests/tcg/riscv64/test-mseccfg-pmm-reserved.S
new file mode 100644
index 000000000000..88764f24fb43
--- /dev/null
+++ b/tests/tcg/riscv64/test-mseccfg-pmm-reserved.S
@@ -0,0 +1,63 @@
+/*
+ * Test if writing a reserved mseccfg.PMM value reads back a
+ * legal value. From Gitlab 4818:
+ *
+ * "Smmpm: write the reserved value 01 to mseccfg.PMM. It must
+ *  read back a legal value (00, 10 or 11),  and an M-mode load
+ *  must then work. Pass (exit 0)."
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MSECCFG 0x747
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	t0, 1
+	slli	t0, t0, 32
+	csrs	CSR_MSECCFG, t0
+	csrr	s0, CSR_MSECCFG
+
+	srli	s1, s0, 32
+	andi	s1, s1, 3
+
+	li	t0, 1
+	beq	s1, t0, _fail	// 01 stored: fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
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
+.balign	16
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


