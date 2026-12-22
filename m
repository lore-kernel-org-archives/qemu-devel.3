Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48369606A6B3
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2iugzJe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAi-0007Gd-1A; Mon, 21 Dec 2026 19:56:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA4-0005VN-2G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:30 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA2-0006pU-4i
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:27 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8f242854902so232015b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900925; x=1798505725; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iIQvw2nUremH9xky86cgeNJJWXISF2gYqMAPLSCbo6s=;
 b=h2iugzJeIBxNQOsaAXW0nwb0J9O9W7XDnvnm58O87R2BO+v5HZM1BTRJmIwsNWHImQ
 bkBSN2cxTrQ1AmgMK7BG2n1XatoZcjgMuF95TA2+LnUrBQW4Krk9SCYxcQG9xWKDbsWe
 y9GnH119B157DPFDtCeGMbw6TdJiKmwkM3pHDuNsqNOG1iMB73oWk+xDnvBXNYDIhJlt
 PEHfJ8X/xUknWRStLKKz6yesXuzNbMMiG12EYGPbRp97/5Hs91Ea0OVSUn3clz2CYmPm
 9t//G+1adVaDL3GA3k4lXumTFUg4QGjxMnaLv7pH/A9eHyRqtMq4ZzkoNk9qJyITW2MF
 FUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900925; x=1798505725;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iIQvw2nUremH9xky86cgeNJJWXISF2gYqMAPLSCbo6s=;
 b=Z2o3JZ8I9rtEbASO2Vvbv5HPB0/RiemIDFilP7yEatqFpcu9H8hvy0hPWACvhDebi9
 qZCpsfK4QB8PySXCvEQ5Zkv5URx/7oFlNnmEO1VXJ7citUm/1v8+15YSIdH7i/Upr6PZ
 wbu+3kwIMvia6DD7HAMsTljRXadPJZqp5ajsh1LB/4d/6fO2MWlyZC22xRMNvPPlInyF
 fkKpS7FtpL/D/DSFW4oVZ3tSgyAvHzfRvMsqbb2mewwtwBt6uUp/YNk26pXORp/deCKC
 y1XRAUD+WPln90S81nGa9CTuv2Y+1GUvrcXFIDYk1mna4D+o8az9PAbplO+dL4IWGBK0
 yYNA==
X-Gm-Message-State: AB4q+uGX1x3RXUK2sehFH/ZQ3MSY5TJGYEZYFfWEP4vYWUKmomauujoP
 J36/zVAy60MFMBVBy67YBKlK2lcVwH95G8pHusObrPyy4xTTPTbYFas9T2VqVa7L
X-Gm-Gg: AZFdTZdIeI4WwGQ+flFVGe0ituw4x6hJR5aCIjxBNn7kM3CIhQNwYiwzu0rHxafyFJF
 sy9odHdSFVNGTvQfDH3Fw7ZygKaBwysk3EDCL4VBMipEKUTWi7a6njAp9L4VBr/BNzihn3gvKfn
 xHl1dNvUCcBi514huI+CRyUeU+VG3E+bgrL0iwq8WALaGWu+DNYGOkJhFBq8qLzhZnKitdXjGGk
 VaJ6JCCfU3KXujqV3x4F9yo0DW6VoU6Pg0DzosyUPh4Ek3HPKxXkiqRkwQEiqzCrmeOdCV9wgfB
 95h8zoxCm/6e/dPD9U2v4Z2dZkr1U70eKC0Bz+EwbDZ3nsHAop0syXzThk3CZwYYS0FNMKJHZ9d
 CFnUGPhdv4lxRSchi6L963C2qsRq7G/gKBRfM9JdU7M8ciAUuwKH4FbhKsKa7HtPVr1A5eMLbZP
 MoTaixQnoA/dX2bvN3Wu7cr5ln3yyiT4QjCWLd1+jWzRuySGcELhNo24dhKVLMEhaRDyFsSD8vN
 vXjq3MgARk18ydkKPoqagbtTGZ6H02vimHaA8XUZaHhRiGe0vANix8HGcowLg3+kCd6v12NK5Ts
 zxn2Wa6y+EHKnZGWD5vaXhc1we1dIBJQaKHu5gX8xs69I5hp2uSwikIhgCsqWYzmQ0Rc
X-Received: by 2002:a05:6a00:951a:b0:8ef:5962:8c4d with SMTP id
 d2e1a72fcca58-8f274d91bbamr358926b3a.38.1797900924766; 
 Mon, 21 Dec 2026 16:55:24 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:24 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 38/91] target/riscv: fix hideleg write masks
Date: Tue, 22 Dec 2026 10:50:29 +1000
Message-ID: <20261222005122.284896-39-alistair.francis@wdc.com>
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

We need to check hideleg writable bits with mideleg and mvien. Priv spec
says:

"For bits of mideleg that are zero, the corresponding bits in hideleg,
hip, and hie are read-only zeros."

For mvien, the AIA spec says:

"When the H extension is implemented, if a bit is zero in the same
position in both mideleg and mvien, then that bit is read-only zero in
hideleg".

Filter hideleg writable bits by using mideleg and, if the proper conditions
are met, mvien.

Fixes: d028ac7512f1 ("target/riscv: Implement AIA CSRs for 64 local interrupts on RV32")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4814
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261121124215.1294032-1-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c               | 27 ++++++++++++
 tests/tcg/riscv64/system/meson.build |  8 ++++
 tests/tcg/riscv64/test-hideleg.S     | 64 ++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hideleg.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index cde444211514..2a37fb735fa2 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5012,6 +5012,33 @@ static RISCVException rmw_hideleg64(CPURISCVState *env, int csrno,
 {
     uint64_t mask = wr_mask & vs_delegable_ints;
 
+    /*
+     * The spec mentions only "when H is implemented", but since we're
+     * reading a CSR that exists only with ext_smaia is enabled (mvien),
+     * we're also checking for smaia.
+     */
+    if (riscv_has_ext(env, RVH)
+        && riscv_cpu_cfg(env)->ext_smaia) {
+        /*
+         * The AIA spec states in section "Interrupt filtering and virtual
+         * interrupts for supervisor level":
+         *
+         * "When the H extension is implemented, if a bit is zero in the
+         * same position in both mideleg and mvien, then that bit is
+         * read-only zero in hideleg (...). But if a bit for one of
+         * interrupts 13-63 is a one in either mideleg or mvien, then the
+         * same bit in hideleg may be writable or may be read-only zero,
+         * depending on the implementation."
+         *
+         * We're making the simpler choice of making all bits read-only
+         * zero if the bit is zero on both mideleg and mvien, and writable
+         * otherwise.  We're not going to special case bits 63:13.
+         */
+        mask &= (env->mideleg | env->mvien);
+    } else {
+        mask &= env->mideleg;
+    }
+
     if (ret_val) {
         *ret_val = env->hideleg & vs_delegable_ints;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9ae7b6808650..6a2629d7955e 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -101,6 +101,14 @@ tests += {
   },
 }
 
+tests += {
+  'test-hideleg.S': {
+    'cflags': cflags,
+    'qemu_args': ['-machine', 'virt,aia=aplic-imsic,aia-guests=7',
+                  '-cpu', 'max', qemu_args],
+  }
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {
diff --git a/tests/tcg/riscv64/test-hideleg.S b/tests/tcg/riscv64/test-hideleg.S
new file mode 100644
index 000000000000..a07d48430f3d
--- /dev/null
+++ b/tests/tcg/riscv64/test-hideleg.S
@@ -0,0 +1,64 @@
+/*
+ * Test if bits 63:16 from hideleg becomes writable when
+ * they shouldn't.  Derived from Gitlab 4814.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MVIEN 0x308
+#define CSR_HIDELEG 0x603
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Mask for 63:16.  */
+	li	t0, -1
+	slli	s0, t0, 16
+
+	/* mideleg = 0, mvien = 0: hideleg bits 63:16 should be zero.  */
+	li	t0, 0
+	csrw	mideleg, t0
+	csrw	CSR_MVIEN, t0
+	li	t1, -1
+	csrw	CSR_HIDELEG, t1
+
+	csrr	t1, CSR_HIDELEG
+	and	t1, t1, s0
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


