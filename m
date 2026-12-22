Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99F3606A68C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJe/Bf3R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBD-0001uX-Jz; Mon, 21 Dec 2026 19:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAf-0006yt-3E
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:05 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAZ-0003Ez-9O
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:04 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so247953b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900958; x=1798505758; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sozcMmhou6RbqB6jHcssHfOyltA/sKRfDHA+J5A1b8Y=;
 b=wJe/Bf3R4HKfFAPVv6ys4ysaqVgO5L0PSI7jNFeqnjRU7KxokVIArPuUiTMi6sqTjd
 F10y3tN8wB1E0hHNnEkwXeE/OgNSYGesJ7/wYQ/IDHIPhZ8EJoerLtIgBu1kxKNn6j3g
 48s6VWY3CTadiHdgrJloKjxid0j6jwKZXz7P3oMCAesvoJdW57WMv+VoricyKFJNcGU3
 U0YaufgmsGcCtUJIHFc8jZzYSQKuNVjqxKoW847cn8/NuNyxfQ/n3kSHf2wA9JlwDbMw
 nesuNvSt9RHzW6/Mudztdrbh/ItzV2qaIP0w1C2dcgIEYIUH8J/JRF9arBTp5GsH1QpZ
 Y7fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900958; x=1798505758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sozcMmhou6RbqB6jHcssHfOyltA/sKRfDHA+J5A1b8Y=;
 b=rBWCeey173NFHICCLm0hKFqN0vc5HsTGJgNKSpCa5hgn1DEWNkxEqrVf8grvmxaSBz
 a2Wmf1HtHw5utgDR1DXTMl/JIijFgD4DfweX1Ck3HTetlKw5FqtcagxkEYK+VIVjv5gr
 UH9Q7cI9ErsH6V2LCc+c6jcyIaLM9e/3MKtbR8ifbkpzWZFQJ9uIvskAEE1+3Nna+mum
 fWfLeluhOmwARPR1uj5GYqklpNHkY2HKrBWIvLrlMiaklshBrfl9lILDPMwGOqThw+Bh
 hNxaTiGVqCxKdxpbwp0Ll2Z8TUE0YAoiDPPIpHj6CMZgxMdvLLm5afgQzTtPAG1eg2Uq
 svlA==
X-Gm-Message-State: AB4q+uHbXB65/9PHjVd6lZLk2Tiei6I+04045Z0q42JaDX4Dy3dVmaCg
 a7F31OOWhXoSvO2GYy6RfhjOUdwQ94OFc/TBO2fkl7QvaTay+RJGQfz940IcOQ/1
X-Gm-Gg: AZFdTZc6HayY5PHrHpw2JPt9hJ5OFvYbDt+HXk3fpz1NKuofwe+LwCWfdRWYOUIlBGY
 dVEf4pa7pBtacFxppGgjS9Hl2pLN3ysPOmKJZcanS8XdcvRaCpQU41ouZ9NtplOzJHH25u6Eqz3
 H4HDXButhMzqp+qYTrNA8gSF6Q8P4+d8KtbBYM22a+If3RLQFVcMbMV8KdLtjB7CHFaUK1HRJVi
 UTuDyGScrVQlGP5Gt4aplLZlcYkgEVvIlFOHEjtrsGVWZQOZFuhebZbwizt3uKY7FDGop/bex4O
 KNd8Ag8g5zc/1t6wD+9ksQlEy03XdHlTU0iufc05h8VWGg4sxnvbksS97X92Hibf1zpb65SMKwk
 Qdgo3dBpQ5R4kqZrw2CDzJjumfvBhawJH4jsunbIDloARCL4hVPxogFRkymY2Fx8gJT38T6K+3c
 OoNKQztHemejDA5GqV2Z8CIx+znSaoVboFsL2rARnFTQaS0BIiklEosoJjhzO2t8Xt6hZF4ofo+
 qhXXlHFkUhUvSf6ZBvc3Nl6+klIx9o4ZV5AH4G3gpOE0ASSt5lW4GupBVOuRQsj3R99xTHLVRjK
 skQ6iR/1m3itPQI1AatVrZ5XdK78d/5tKx68jVFUMwYJFFcPBivJvYxlxuNU/2Wqqojl
X-Received: by 2002:a05:6a00:b44:b0:8f2:4261:375d with SMTP id
 d2e1a72fcca58-8f274e01e93mr311755b3a.39.1797900957700; 
 Mon, 21 Dec 2026 16:55:57 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:57 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 50/91] target/riscv: allow zicbo insns to run without RVS
Date: Tue, 22 Dec 2026 10:50:41 +1000
Message-ID: <20261222005122.284896-51-alistair.francis@wdc.com>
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

check_zicbo_envcfg() is validating access using S-mode constraints that
are only relevant if we have RVS enabled in the hart.  If we have a hart
that has M-mode and U-mode, but not S mode, zicbo insns will always
fault.

Execute the exclusive S-mode checks only if RVS is present.

Fixes: a939c500793a ("target/riscv: implement Zicboz extension")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4596
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-8-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/op_helper.c         |  5 +-
 tests/tcg/riscv64/system/meson.build |  5 ++
 tests/tcg/riscv64/test-zicbo-umode.S | 98 ++++++++++++++++++++++++++++
 3 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-zicbo-umode.S

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index 52aa545eecad..db4cea326a0c 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -172,7 +172,10 @@ static void check_zicbo_envcfg(CPURISCVState *env, target_ulong envbits,
         riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, ra);
     }
 
-    if ((env->priv < PRV_S) && !get_field(env->senvcfg, envbits)) {
+    /* Skip S-mode exclusive checks if we don't have RVS.  */
+    if (riscv_has_ext(env, RVS)
+        && env->priv < PRV_S
+        && !get_field(env->senvcfg, envbits)) {
         riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, ra);
     }
 #endif
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 87a26389ee17..fd52d1e4ec52 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -146,6 +146,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-zicbo-umode.S': {
+   'cflags': cflags + ['-march=rv64gcv_zicbom_zicboz'],
+    'qemu_args': ['-cpu', 'rv64,s=off,h=off,zicbom=on,zicboz=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-zicbo-umode.S b/tests/tcg/riscv64/test-zicbo-umode.S
new file mode 100644
index 000000000000..4ce91baafc19
--- /dev/null
+++ b/tests/tcg/riscv64/test-zicbo-umode.S
@@ -0,0 +1,98 @@
+/*
+ * Test if cbo instructions are executable without S mode
+ * available.  Code derived from the Gitlab 4596 testcase.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MENVCFG 0x30a
+#define MENVCFG_CB  ((1 << 7) | (1 << 6) | (1 << 4))  // CBZE | CBCFE | CBIE=01
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/*
+	 * PMP entry 0: NAPOT over all of memory, RWX, so U-mode
+	 * can fetch and access data.
+	 */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/*
+	 * Enable the CBO instructions for U-mode and report what
+	 * menvcfg reads back.
+	 */
+	li	t0, MENVCFG_CB
+	csrs	CSR_MENVCFG, t0
+	csrr	s1, CSR_MENVCFG
+
+	// mret to U-mode at user_code (MPP = 0)
+	li	t0, 3 << 11
+	csrc	mstatus, t0
+	la	t0, user_code
+	csrw	mepc, t0
+	la	s2, cbo_step
+	mret
+
+user_code:
+	la 	a0, buffer       // address of buffer
+	li	t1, 1
+	sw	t1, 0(s2)
+	cbo.zero	(a0)
+	li	t1, 2
+	sw	t1, 0(s2)
+	cbo.clean	(a0)
+	li	t1, 3
+	sw	t1, 0(s2)
+	cbo.flush	(a0)
+	li	t1, 4
+	sw	t1, 0(s2)
+	cbo.inval	(a0)
+	ecall
+
+trap:
+	csrr s3, mcause
+	li t0, 8                   // environment call from U-mode
+	bne s3, t0, _fail
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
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
+	.balign	64
+cbo_step:
+	.word 0
+buffer:
+	.fill 64, 1, 0xa5
+
+	.balign	16
+semiargs:
+	.space	16
+
-- 
2.56.1


