Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE08606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFx/5qvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCE-0005M0-GR; Mon, 21 Dec 2026 19:57:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCC-000591-5E
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:40 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoC9-0007fb-VZ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:39 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f24950ad78so146363b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901057; x=1798505857; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h79g5Mft+j9apr5eVhXH5ax0bJWbrEw1GCjxZLQvwM8=;
 b=cFx/5qvUci38hYqjWmEJ+75lpxYCMZwy6oS2gvp33pBKRG0ecEEsv4uwtFwohifICY
 8ABUE6MoHndSyxTQE4IEwE9/H9buYMRkN90JOjfhTe5pxbrETVAxT2dNYLDW7XT1elE1
 iIqBHS8662pJstgtvNNd3Kd9Js37zlSA+YbyWeUNhwILVAeMAq9qxuRKRuZG9fbPB8Wz
 rczSDYQ6rqFgfy6lMKX17os6l5FGcdDY9z28QKxRM/wBHmT2Ic3dD9lMs2b5LiTqwC9T
 vA7FcgoDcN1byMalgKKC57knKnyt6EX2lpTiUBAwfSyEdi0n3+tyqexJ1jPPPJ2tC0A1
 pwpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901057; x=1798505857;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h79g5Mft+j9apr5eVhXH5ax0bJWbrEw1GCjxZLQvwM8=;
 b=ISTRWtpPj1jbI7k7qTeHwUnOy2GzDgWUcHkHSvm26vv/hO/zDwGV0x2o8z7tGEB7YX
 ODr18bp9HR8vjLIMBWsswvGSt2jICv1Let1/YsAX/RIWkzWEs5e6qnajr56vM3B31gbN
 R/SYRpMh9rZMrjmZd/cKcd6+rqht4MiozyNOF3wag+gLe0Nrs3h2Ud9WCmH7AOX0SYyP
 r7eNTgMNWGK+c4Pw6Smj0jyjc39+RE9zdkw5m51FvRPT/M3tdoGOp+tWjycp6y+gxeDh
 HcFHLvW3jT71/dLkOatYvFBJu7KPhMbd6+L7lTCigx/aBMVYupt6hpR1I3tGVmmlLBzG
 vf8A==
X-Gm-Message-State: AB4q+uF3zJEMnyRpCu83gOfN/hMd4ZQC6sQ/8GFWg2hn/aPvLNvlfbJZ
 uL0MCpUOxSKHmNYB1KL6ZOWEPxvFOpF9Xe/jPnVl+1FDG5k8bb16SbR6Totqi37b
X-Gm-Gg: AZFdTZcCSVpyLrrWHzVv/HQ0eaeZfGIjdGY+NZPqiE1Accz4mP9BJ0ErOHA6rF1nW+A
 pKk6p9x/NCVbaxZLiSrmKmpNiTpI+75rHLGCwXnaazmclZtx05URE40zfYdxfEIYhaTOXCceqTv
 ep+NajYxZlpAA+M8cMdMAV7xo0m6ShEC9HoZiLi4taqVfZm9xqNzoGlJhGq3MpAZOHuf8uD9KAx
 McjvuHtQscPcajkWaFqHMLPKVxlB+lxwOsXz1AT5fpmDMooXMzcvYu2LRfZhrTulDlKHJnzoydP
 XwBqOOlqLtynEr4D7/xedXBnC+7+sVeP6mO8yXdm/x3OFDSrrVV5RDaiFAlpLDiXbfRjwLTNMp3
 2CEE3aV9ba3knLvaAxkOOMSdlnTc8kvUlrfv4odPSc5iqenDKCS57ZluW6LYQf/mdIxWWL9ld6T
 IuLhIKaPUCoBl9fwgtGPpDzWHsbM4oFPVr/x0fQj1rjVkfO0N3w4CNZttoPR2u0SVcrqXDMlwN6
 3F7D6WbwkFk+ykgTrD2j4TyfUAnJT5S5hvUtct7j7eaG864KXLLtabk45WIBycgcMtNQX29+8Zd
 7MPwOCsanhoENcDTnALrcYKoE1MKhiz3CXENrnMIoDCgHwjsqBxYkr11SfS4lg6JMGQz
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id
 d2e1a72fcca58-8f274d806e0mr344785b3a.15.1797901056349; 
 Mon, 21 Dec 2026 16:57:36 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:35 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 86/91] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and
 friends
Date: Tue, 22 Dec 2026 10:51:17 +1000
Message-ID: <20261222005122.284896-87-alistair.francis@wdc.com>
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

We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating hlv,
hlvx and hsv.  This happens because our check is filtering for V=1 and
these instructions run with V=0.

Remove the env->virt_enabled flag since, for this case, it will allow
these insns to be handled accordingly while not adding any unintended
side effects.

As for the testcase, this is another case where the bug reproducer [1]
was too harsh to reproduce by hand and I used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4815

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check in address translation")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-11-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c             |   9 +-
 tests/tcg/riscv64/system/meson.build      |   5 +
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113 ++++++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 525880bea31e..27e9f2e1796d 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1220,7 +1220,14 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     bool adue = svadu ? env->menvcfg & MENVCFG_ADUE : !svade;
     bool svrsw60t59b = riscv_cpu_cfg(env)->ext_svrsw60t59b;
 
-    if (first_stage && two_stage && env->virt_enabled) {
+    /*
+     * We were checking for env->virt_enabled here too but that
+     * would exclude HLV, HLVX and HSV.  These insns run with
+     * V=0 but must go through these checks.  Removing the
+     * virt_enabled check doesn't add any other cases aside from
+     * them so we went for it.
+     */
+    if (first_stage && two_stage) {
         pbmte = pbmte && (env->henvcfg & HENVCFG_PBMTE);
         adue = adue && (env->henvcfg & HENVCFG_ADUE);
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 0ebd7d6fd3a8..4570708af4ed 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -216,6 +216,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hlv-henvcfg-adue.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hlv-henvcfg-adue.S b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
new file mode 100644
index 000000000000..246be0c01f2b
--- /dev/null
+++ b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
@@ -0,0 +1,113 @@
+/*
+ * Test that a HLV instruction executed with V=0 honors henvcfg.ADUE for
+ * its VS-stage translation.
+ *
+ * With menvcfg.ADUE=1 and henvcfg.ADUE=0, the VS-stage must behave as
+ * Svade: a leaf PTE with A=0 raises a load page fault instead of having
+ * its A bit updated by hardware.
+ *
+ * AI reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4815.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MENVCFG_ADUE    (1 << 61)
+#define HENVCFG_ADUE    (1 << 61)
+#define HSTATUS_SPVP    (1 << 8)
+#define SATP_SV39       (8 << 60)
+#define CAUSE_LOAD_PAGE_FAULT 13
+
+#define CSR_HENVCFG     0x60a
+
+/* Sv39 gigapage leaf: V | R | W | X, A = D = 0, U = 0. */
+#define PTE_VRWX        0xf
+
+#define VA              0x80000000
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
+	lla	t0, m_trap
+	csrw	mtvec, t0
+
+	/* menvcfg.ADUE=1, henvcfg.ADUE=0. */
+	li	t0, MENVCFG_ADUE
+	csrs	menvcfg, t0
+	li	a0, 1		/* menvcfg.ADUE not settable: no Svadu? */
+	csrr	t1, menvcfg
+	and	t1, t1, t0
+	beqz	t1, _exit
+	li	t0, HENVCFG_ADUE
+	csrc	CSR_HENVCFG, t0
+	li	a0, 2		/* henvcfg.ADUE did not clear */
+	csrr	t1, CSR_HENVCFG
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/*
+	 * VS-stage: Sv39, root table with a single 1 GiB identity leaf
+	 * for VA 0x80000000 with A=0. hgatp stays Bare.
+	 */
+	csrw	hgatp, zero
+	lla	t0, vs_root
+	srli	t0, t0, 12
+	li	t1, SATP_SV39
+	or	t0, t0, t1
+	csrw	vsatp, t0
+
+	li	t0, (VA >> 12) << 10	/* PPN of the leaf */
+	ori	t0, t0, PTE_VRWX
+	lla	t1, vs_root
+	sd	t0, 2 * 8(t1)		/* VPN[2] of VA is 2 */
+
+	hfence.gvma
+	hfence.vvma
+
+	/* HLV accesses use the VS privilege level. */
+	li	t0, HSTATUS_SPVP
+	csrs	hstatus, t0
+
+	li	t1, VA
+	li	a0, 3		/* HLV succeeded, expected a page fault */
+	hlv.w	t2, (t1)
+	j	_exit
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, CAUSE_LOAD_PAGE_FAULT
+	li	a0, 4		/* wrong exception cause */
+	bne	t0, t1, _exit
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
+
+	.balign	4096
+vs_root:
+	.space	4096
-- 
2.56.1


