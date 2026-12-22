Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50217606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hsep6scc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC7-0004jC-6u; Mon, 21 Dec 2026 19:57:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBq-00048z-N6
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:21 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBo-0004c1-La
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:18 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8f22638ba4dso186868b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901035; x=1798505835; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=So3oLCwdb3sQOUSgBO1gjSLIdjV9l3TZifNrK43d5ZE=;
 b=Hsep6sccqFqHeWLxm0/ktmRmuyjkLsLZr0Bh7DF8JP2g+yU8QkwekMh5oOinw86Mzh
 t7wOwLPdvuDuD62Psg6Yr1FFGOsz6N0ADEOhduRuwQxzNI/1Nd3woM5mKdU4gEsNlNRB
 pINfdbRLEK7+sNkAaJpmIimLHpOuI2casIAREsRV3ziX8yJwhE6KhfkIwRiHlAQUz6Wg
 ZZ2X3/rUue/ZnqfkHbyggeL2DNzC6Wn/x5l5LuTB2OtYo+ITCGciVo42c6sjb5F53O3M
 xVy5v4Lt0QuG744NdVBsfaYSVdCjs2FpScghsk2cIIYbCV/d+BnuqtuKbK0PS2rilFH5
 kE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901035; x=1798505835;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=So3oLCwdb3sQOUSgBO1gjSLIdjV9l3TZifNrK43d5ZE=;
 b=D5dsfAaJ5TQkjGqER9Vezv+Y+0xtV+SmCEWzJxJq/GO0HmCeI44JCHPy9P2/GjZAVf
 rg37fao9S0pExoAkeYJ4ygrZCjFonE44gQamhCtQZHlxGfv5FG0UEXvLJWGNYF2psSKc
 CFkxMA8X/mDkIFIXSYPhdGBPa2YrNlyYOuwEovcvdMHStE0nQyvSRU2FtfbcOfNQP+RX
 5NtvyurnGbmURMetgFlpqUON2WJXD+BQ8WvT2OiRGjztIzuW39QQqxohYkE10dN0fyAq
 F9pbTiNxaKRUUwEGI+o8me+Nef7kQow3wmY3coeyzqn0D7/3LsStwk7tfNBGavfMmOzo
 HEJg==
X-Gm-Message-State: AB4q+uE2+6NB5v+RPUTideyh/prkOgU0mJuabHgFqxMP1Qlg0ZDzI+Er
 UVDEa+CJzMqVXxJsyx6q9Z+Ro6s0jBhBrNiWgw9Zxu2prro2uDKiLt3Z6zNaTa/z
X-Gm-Gg: AZFdTZddWhz6yAWqaH/i1VryhUtqw5WQiGCx6fnnCe4bf7XUDgQRLGOpfLBysZFbHvG
 7ldGfW0uyZelPQlQYBeP+4DuhSoW8LhPqazaHf+Ak6SmDXSZeTP42XeFxovV1Bi4JwhZIUzGh0O
 6gPk1OJuCnLCNp51NZxHbkj8A8JeBx1R/GfCwVwQdfTUNyd5YwDVdd0VbisUs9nTTxLu/syQHqb
 R252Xq/vUGMPdewIYzlRS90o5pNYEnKdkcv+TeXbJUZguGBHOPo3MOUG/P7xv8NC9Fy9ryVltUR
 lrt4qURyBVtJaPkP1Ro31KjM0qagHAzwCG6QMPCEDeLNzg2WIS49tz+8ROwBWzkwqXC3lqKdW8D
 ++RnoaqSyl7sKItluwjCRRK1hNELx0DUrjIdP+NZ3eHprC1LKUJgKLdwylq4SjQS/NIU/2n/mdO
 22h0EoI8HCuYq8qALjFPhSW+GLlEXoEZK4MGxYlb+T9NjZ0IsMVB2KMPVV1ZEPjN8hwWT3QfBbA
 eikYg7mc6/cIv/aDgFdzYwN5qifrGX1ts37d5JRlRzzepxmdyw9Pb32WIU/hovARq3NZ7fd4PUu
 DxZGlYva0lOHGY6iA2hhG9G2H/xKeRM/Un8+gv+gJ5RyAnhG0Xpj75Yl2/KV7LuNWf+kjOdCkUT
 Hv0m+74mQopk7eA==
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id
 d2e1a72fcca58-8f274d930b1mr335753b3a.39.1797901034658; 
 Mon, 21 Dec 2026 16:57:14 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:14 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PULL 78/91] target/riscv: do not write hstatus WPRI bits
Date: Tue, 22 Dec 2026 10:51:09 +1000
Message-ID: <20261222005122.284896-79-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x434.google.com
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

write_hstatus() is using a write mask that is initialized with 1s, i.e.
all bits are supposed writable, and we're supposed to clear the
non-writable bits.

This means that WPRI bits need to be cleared from it explicitly.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Message-ID: <20261216003935.8783-3-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu_bits.h               |  9 ++++-
 target/riscv/tcg/csr.c                | 12 ++++++
 tests/tcg/riscv64/system/meson.build  |  5 +++
 tests/tcg/riscv64/test-hstatus-wpri.S | 53 +++++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index dcd3f239fe44..cdb6ebe032ac 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -717,8 +717,13 @@ typedef enum {
 #define HSTATUS_VSXL         0x300000000
 #define HSTATUS_HUPMM        0x3000000000000
 
-#define HSTATUS32_WPRI       0xFF8FF87E
-#define HSTATUS64_WPRI       0xFFFFFFFFFF8FF87EULL
+#define HSTATUS32_WPRI       (MAKE_64BIT_MASK(0, 5) \
+                              | MAKE_64BIT_MASK(10, 2) \
+                              | MAKE_64BIT_MASK(18, 2) \
+                              | MAKE_64BIT_MASK(23, 9))
+#define HSTATUS64_WPRI       (HSTATUS32_WPRI \
+                              | MAKE_64BIT_MASK(34, 14) \
+                              | MAKE_64BIT_MASK(50, 14))
 
 #define COUNTEREN_CY         (1 << 0)
 #define COUNTEREN_TM         (1 << 1)
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ea093606a6e5..20eab5dc33a6 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4987,6 +4987,18 @@ static RISCVException write_hstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
     uint64_t mask = (target_ulong)-1;
+
+    /*
+     * 'mask' is being initialized with 1s instead of 0 like
+     * other places.  This is fine, as long as we exclude the
+     * WPRI bits.
+     */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        mask &= ~HSTATUS32_WPRI;
+    } else {
+        mask &= ~HSTATUS64_WPRI;
+    }
+
     if (!env_archcpu(env)->cfg.ext_svukte) {
         mask &= ~HSTATUS_HUKTE;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index ad12c770f951..44b6994281f8 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -181,6 +181,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-wpri.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-wpri.S b/tests/tcg/riscv64/test-hstatus-wpri.S
new file mode 100644
index 000000000000..3cad84c8ebd2
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-wpri.S
@@ -0,0 +1,53 @@
+/*
+ * Test hstatus WPRI bits.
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
+	/* hstatus WPRI bits.  */
+	li	t0, 0xFFFCFFFCFF8C0C1F
+
+	csrs	hstatus, t0
+	csrr	t1, hstatus
+	and	t1, t1, t0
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


