Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B3F606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2a81eAH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCH-0005fo-Ol; Mon, 21 Dec 2026 19:57:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCE-0005O2-MB
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:42 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCC-00080V-IZ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:42 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so151759b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901059; x=1798505859; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jLeCAZqFip6CgEQsGpdD5YyF8C9MG3IwriMNqGzosVg=;
 b=x2a81eAH/s/wvhHo0z4LC+8ECFD9O38PyJUUFzTj4YC2Y7fbPluOmBDQ9djCmfNGbI
 mx3QPl2/HzDtsdSs1xZIdLw2Yt3lQGUE82rNI5vhWIELp//rVb3+dL/QWUTDCBW+I4vl
 6pScERvNmVvklJZemtCafr0vJUUorxX0HTvv6X4tEKNsmfVVNgHWhJCtF2tZG6HW320z
 s/q1ZzxrXJVk0wBnirt2D1csEsx9K9jhktY1WGWcwsS+Pk15KpncJ1zS04ZKvI4fh2Is
 UiwM/i0KydX/ZtzWBMj4TUU4iNSJpRbqJl4UIiCHcZ/IXUT2CWyaM4LU0d9tH4Hmw4D0
 yKoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901059; x=1798505859;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jLeCAZqFip6CgEQsGpdD5YyF8C9MG3IwriMNqGzosVg=;
 b=r7w0XxWECz5picMAgjsmDiPl/daMuHZiqxaRfPC5BAB4Kwemj/cKLaFDGME5nFiziJ
 GkvHsTT6JUhcHBXbVlSpkGteDRA9Eh7/yhIKg7ElnioZ6gCxZMaoBHMJMa+Xgopu822c
 gR2v76dtqYEf5cimtF5LEksgnri+RopSKKHV0+aHt0Im+0cm+xZ0iR30EdyOOJjpLpuE
 jWdQGV8VqS+B6qYlov7nXaaK8TXXDJnPxF+4QkV/vmEIR2WJJ/uq13LJltoXvzf1hZ3F
 ys4ppxECu/jpc/UKR8lSgX4jp8hY78/ndvDuNF6gs7CNqkug0ca+eoQ40sr6QFZs+uN1
 qr2w==
X-Gm-Message-State: AB4q+uFv0O5jO2JWKTuLcxFYW7dI6OOANmJVPDWt2VaM8iisE/Usy7a0
 /lr4/hGzJRXWwFEJOZnGlBv9bJs84TWGodQfIZC1bcSQdA+taVAqArfs8NZGr9DM
X-Gm-Gg: AZFdTZcdcWBJTez6kfdLCLrqABO+UWmJcxnoLBmFNSLFKX+yhtnT4u+tegqtiUDN9YI
 weJlZ3AlTTfJWfzOLzS3u55b7VH+ePgmKO3aYFMsSjyRYYV6djQ+jwgJDTySKyfoquqlzqfMpX0
 pco4PyMgMRlE9WI+dEwKpzSmKNd+7BTThWkquH6KCyZOmIDyOFtHW5OoQLk6IviaNhocyJAFlKJ
 6Ia9+spZriORmqSn5oU6CS5o6N/hMeH0673CzXN7jCf5VQnrO4ax3arBN8pIrGRnXttmwnErbuD
 ChBp8syAiwImssR3gh1rAOjdWNRzBp5iZGC45EB1K5Qk2Lnw1WfQZGGJNQQ8FXXe6heBYNXqC+L
 w64u2+F1xeqYESWnLxgYYkZU9mpLc1Dz9oA2PQ2bMDmuhGUuD8e8FCOgeEfb680dFCDtFuvTwV8
 eTVOiCXhxrjwFf+8CxR6MHVxfY7wsoGeU2+0ZVuAdGuEQltpiTb2xNuCRtolBMjT5HoZflj6zmB
 R/Hmm7FlFg0QfcwpYpsmx3rlt1TubJWXYqErCrwLqLfDfgzDEjZDJqTcnwwmBsKzPmVUi1u0xGA
 vOBbAxEu4At6+v+d0tTqpAkNJz/XpVro5xJ2cJTO6N/DtCqnbpfY/SjYdMaaUC4hb5fx9Yrz7nA
 DBxlvskXw12ZEDQ==
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id
 d2e1a72fcca58-8f274dfc5c8mr315961b3a.52.1797901058912; 
 Mon, 21 Dec 2026 16:57:38 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:38 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 87/91] target/riscv: accept zfh and zvfh for fli.h
Date: Tue, 22 Dec 2026 10:51:18 +1000
Message-ID: <20261222005122.284896-88-alistair.francis@wdc.com>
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

The Unpriv Spec states, for fli.h:

"If the Zfh or Zvfh extension is implemented, FLI.H performs the
analogous operation (...)"

So, in contrast with the rest of Zfa half precision instructions, fli.h
can work with either zfh or zvfh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4684
Fixes: a47842d16653 ("riscv: Add support for the Zfa extension")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-12-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |  6 +-
 tests/tcg/riscv64/system/meson.build          |  5 ++
 tests/tcg/riscv64/test-fli.S                  | 89 +++++++++++++++++++
 3 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S

diff --git a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
index fd7e2daebf5c..dd66055ad416 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
@@ -131,7 +131,11 @@ static bool trans_fli_h(DisasContext *ctx, arg_fli_h *a)
 {
     REQUIRE_FPU;
     REQUIRE_ZFA(ctx);
-    REQUIRE_ZFH(ctx);
+
+    /* For fli.h we can make it do with either zfh or zvfh.  */
+    if (!ctx->cfg_ptr->ext_zfh && !ctx->cfg_ptr->ext_zvfh) {
+        return false;
+    }
 
     /* Values below are NaN-boxed to avoid a gen_nanbox_h(). */
     static const uint64_t fli_h_table[] = {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 4570708af4ed..00f7aa486ce5 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -221,6 +221,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-fli.S': {
+    'cflags': cflags + ['-march=rv64gc_zicsr_zfhmin'],
+    'qemu_args': ['-cpu', 'rv64,v=true,zfa=true,zvfh=true,zfh=false', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-fli.S b/tests/tcg/riscv64/test-fli.S
new file mode 100644
index 000000000000..b362c7da98a1
--- /dev/null
+++ b/tests/tcg/riscv64/test-fli.S
@@ -0,0 +1,89 @@
+/*
+ * fli.h with Zfa and Zvfh but not Zfh. zfa.adoc: "If the Zfh or
+ * Zvfh extension is implemented, FLI.H performs the analogous
+ * operation" (fli.h is listed under Zfa for Zfh or Zvfh).
+ *
+ * Exit codes:
+ *  1 = fli.h raised illegal instruction
+ *  2 = fli.h wrote the wrong value
+ *  0 = success
+ *
+ * Adapted from the attached testcase in:
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4684
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* mstatus.FS = Initial */
+	li	t0, 0x2000
+	csrs	mstatus, t0
+
+	li	a5, 0
+
+	/* fli.h fa0, 1.0 (rs1 = 16 selects 1.0) */
+	.insn r 0x53, 0, 0x7a, f10, x16, x1
+
+	/* Zfhmin */
+	fmv.x.h a0, fa0
+
+	/* binary16 1.0 */
+	li a1, 0x3c00
+	mv a2, a5
+
+	bnez a2, 1f
+
+	beq a0, a1, 1f
+
+	li a2, 2
+
+1:	slli a0, a2, 16
+	li t2, 0x5555
+	beqz a2, 2f
+	li t2, 0x3333
+
+2:	or a0, a0, t2
+	li t1, 0x100000
+	sw a0, 0(t1)
+
+	j	_exit
+
+trap:
+	/* Record the trap and skip the instruction.  */
+	li a5, 1
+	csrr t1, mepc
+	addi t1, t1, 4
+	csrw mepc, t1
+	mret
+
+/*
+ * Exit code must be in a0 but the original testcase wrote it in
+ * a2. Copy it beforehand.
+ */
+_exit:
+	mv	a0, a2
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


