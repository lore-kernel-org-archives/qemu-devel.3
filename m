Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE09606A685
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aq8/7Arn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC5-0004bS-V4; Mon, 21 Dec 2026 19:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBn-00042t-2X
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:18 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBl-00048V-3V
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:14 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so156604b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901032; x=1798505832; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FI8HtMyMBSyqxTF/IrQTMo9Kq4OUNuR0b/PdgmwhY9g=;
 b=Aq8/7ArnLo0sMgNWxXDcPgsToljfhrnzq9f5A/Pro2Ezkfg/34jYZtlO1yqMwMj8XM
 i3sBaOEtXHLq54nav7WRaOiU5TRj/jBXh1KRud5EjgLf5p+68EMD+eEOTJbA3vj7DjXs
 O8Q8WJ/nMelFIfV08ubqrOQT+ruBjTv9iY+KKuFNMTE79MI/+lsuc6lwdecXXHNOMZH1
 UdJNWBr4tABucWj0pLtCR3/M+i2v+iauL2/oUDvmvryMijHqEuG0T/3Z2nwEX2M/cwf4
 mZXP7lXUGKnQMMcXa7HyOnxwE5AFFayjJXp1WDy9WMX9xW7RbwD7TZA7JNKzdDOfKO9i
 v48Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901032; x=1798505832;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FI8HtMyMBSyqxTF/IrQTMo9Kq4OUNuR0b/PdgmwhY9g=;
 b=zw5ZSaYTLfteL22k6GD7Fek++uY544SN/VBQIl6nQmEysNLvKzhudLztyi12EkimQt
 b61EB3ZavdUBVuBglzLzKJgvYBpKD0obqEXk+RbiPf28G0Tjvx3RosBgLGnHUUbGPqd4
 oLvenBMYNaQdfvGc7Rb9RVeEuVQp7AYrRPG8Z3auOOxEBW8+S4VQU+0P0Bm6CnkaglhL
 t7JiGpxY2H65Iy4x/IUAPe+UYNxsrCHXJHW0VVplNLig4rTqDDANB4w97+BHPaEHdfcS
 SnN64HMPc9rMRovF6aKQwFBGE+vOqsUZU+5JKeQSOakLF0U6AjglCmObJiEwPA/UdVbM
 5jzQ==
X-Gm-Message-State: AB4q+uEfL2ysllH0YD3GHVXtHkwc6h128z2QVEUUy2a7bFtd3Wvnma6W
 c075n5+1RyQmwvy/2PyjAL2QYxz83MGKttzJ/vnU0u7uNd0bvAY8OCabOUuV3/JA
X-Gm-Gg: AZFdTZd6OQx3Hc8FF58KoY2PFKd3JAe32j9LasevR86UneJOyUzPDBILBCIyKwMplw4
 1hw7D2zI4rAbnNuuknV5cT3GbLvqw8PEXBBTEkbfXRma/TPBf1niyXfYz8PdygIRn15Ga4+5Rms
 t1nQBJM5ku8q/BjrXovgxkCLYpA9NpQl/fFGQA0OXmJaiKDSYYR+r8HPeTIvXno9n9aM5F3Tf+G
 1iT/scXxWfQn6nRrhAnN9G2dZpf4SmKw9jo9JG5682Pe0gUzlnyHQTLUTz2WbLVbmBdtTvo9orQ
 UmgMHUBNmyC5z7XUEPKRoJwlAz0FaOew+HsYvFPBlU0+BQtXaFN1+eL4XBGt9ETrXWAnx209YP7
 Zc9NvysQAPd/tSfyNcnAzA/tbFWJm0RrAqu91Sx8S4xavkNvBw4VVBcgfp4BdC8WTtzwDeYxxfT
 ga7t2K6P7Y7UaCSfVAVauLwqFwQ/Q+no8matqew1Z8nex1LbvbWaPfTREz+bWyT1N9dbowdqxYL
 QncrVomw26gES7D3IikQ4thjn+irxkuFoyeK7I+/wft3tiRA4M3cdH3XtA6SWL123RPE5yosulz
 qyg8J81taPW/C+OHLd0hUjd35TjXnHGMdpdVlMrTVFIv/DjY7WnHdyvsnSN9CVgsj04/lGPYrAm
 YGvV7tAvbRwCWmA==
X-Received: by 2002:a05:6a00:4c16:b0:8f2:419d:657 with SMTP id
 d2e1a72fcca58-8f274d71d4cmr295567b3a.26.1797901031791; 
 Mon, 21 Dec 2026 16:57:11 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:11 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PULL 77/91] target/riscv/csr.c: make htinst writable
Date: Tue, 22 Dec 2026 10:51:08 +1000
Message-ID: <20261222005122.284896-78-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x431.google.com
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

HTINST is a WARL CSR and we can't just ignore writes to it.  We can
either zero it or accept the written val at face value.

htval and others accept the written val as is, thus we're doing the
same.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Message-ID: <20261216003935.8783-2-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c               |  1 +
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index b4288b557651..ea093606a6e5 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5403,6 +5403,7 @@ static RISCVException read_htinst(CPURISCVState *env, int csrno,
 static RISCVException write_htinst(CPURISCVState *env, int csrno,
                                    target_ulong val, uintptr_t ra)
 {
+    env->htinst = val;
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c6968dc37a07..ad12c770f951 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -176,6 +176,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htinst-w.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htinst-w.S b/tests/tcg/riscv64/test-htinst-w.S
new file mode 100644
index 000000000000..c7eb64d0dc43
--- /dev/null
+++ b/tests/tcg/riscv64/test-htinst-w.S
@@ -0,0 +1,54 @@
+/*
+ * Test if htinst is writable.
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
+	li	t0, 0x8000
+	csrw	htinst, t0
+	csrr	t1, htinst
+	bne	t0, t1, _fail
+
+	csrw	htinst, x0
+	csrr	t1, htinst
+	bnez	t1, _fail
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


