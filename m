Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4F9606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3FEYXD8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAZ-0006Mx-Ic; Mon, 21 Dec 2026 19:55:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA6-0005Vw-Pt
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:33 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA4-0007F5-SS
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:30 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so193522b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900927; x=1798505727; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3XVNrrPrv9BOkogLRNvGddQCfoXcC1VZ6npfaNIO/0=;
 b=A3FEYXD8JrCitTKP0IdmvjvKIyxE2Fl0YaPWwiY1FoFEsG2xpCPbTkcuyygwCSOY1V
 8v8lnk4HLKPp9fzFC2BGCuEvhFNjLhBnxliLHDVoMG6bjnuz8mc47KBQK9fRjUQoIbA3
 a98nq5Ny4iOXz8wpjO7AVrUav3peotzkU+SGQ4gOBaLuM4hqlJMPCKA2JMFsIZeEMWue
 1Nx7rj9hvJ3OjWc4hvgn6RcCxit1ldGYBYgAaL6enMCujkvpHb01JZ3v3F/4dYNo4646
 TYlqiYFz6GSPCzmtNhkWKEQ+iDcvzfsuonJwCUZXsohBk0P5AX4o3p/R1bOtebXhuHgL
 JJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900927; x=1798505727;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3XVNrrPrv9BOkogLRNvGddQCfoXcC1VZ6npfaNIO/0=;
 b=UnYdW0OXaHmAqh6wyKowJwlpMy6XtKntm++DrdYoQ1X+xw5rvheRROxM1bMzSGtTrG
 5+TLnCRmIPvcWPRBgiJCaxL+T6XqCOXr/FJ+6QUgCrL+zbXNJprIvzIp7D6C2dnKMqRr
 wBBfmYPb/0eNPfQaVtxwiQWHDR93qQLw1TedJn1hwZndBeNZOM/oOJQAjB6L64XTXxze
 4L6/x8aZw29BdkkxgFHvo/qxKDuMtK0lOz8CrLmWZekH5a6OjG16g1BvvYvRdLf3eewS
 JSpVOBWVWE+EndB5DF1ZaZTY5H24JAYrk+thOxL7hPjwmSzT/XaSltsB9JCUhoC8uM3L
 mFmg==
X-Gm-Message-State: AB4q+uEcaSWGO2Yrp7W9rT4rCAfzip3TNwNLq2YWLgterswgTo40Dpv8
 fgoS/OmM2sa3zCpE2opv7rGmDKpQmVvftpzjDx1NXsdaZPocPqFDYWLTSkkFmb6v
X-Gm-Gg: AZFdTZf90nEUAPWtSz7HM/l5gMwHUG/pJchBFt5aW6lflH8dpr07M3FV9Klg4vIw+d7
 5bykU6D37h2Kf2zjK/rAREy/Z4XebXWVJ4qlfhE+TNCIDLszdbaOcH/KHYWaQZTkAnIvSx4Bbnl
 Yygp4Z4ND2Ce21FkAOFMvd8GmvInVPcnOJdCyC8Zu/1JXuYqX4SevSJBYfLUeq0UMjB/9i6CZO3
 cgPjgjYgSH3sQh5EJgKvLy6uVvNJyqC6/i1degGn49UtfROd/XUTxy2z6Zz31gQSnf0Djz7Q47l
 SR4n4Y/fsD234gEm9NuMHmI5dP+z71HoGTbVXCZ3hne1ikm49l5uaYpjnSSnxr4Km2St+pzsxRO
 yq1WtsSHsXg4P6cuF6LZzC/fpL5MnpR1tdB3Hs8m4MZynBkSy9o0LQQFR5yho99GIIRtV9fTty/
 hALN44r5WOlW0VUTflMIzYUgmBOpuiA27W3JByEUTxHo27mjFVB/AG0uSJSbnxuqurvJh86Yqo3
 eZfPY01crFL8fXr4HpH+GPipdfgB4kHImmy2LH7biI1EB+7PYxc/gv7UgQI7CiaU3PgRmUJ/Ai1
 rSB5Gg7KTING4ap9txsYoxHowG/ylj5aZUvWjw+zN7vl99LJWTucTTx7aVCJtVoxDBLF
X-Received: by 2002:a05:6a00:98d:b0:8f2:3d84:826a with SMTP id
 d2e1a72fcca58-8f274c6bb6emr364987b3a.20.1797900927444; 
 Mon, 21 Dec 2026 16:55:27 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:26 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 39/91] target/riscv: make pmpcfg R=0|W=1 bit combo reserved
Date: Tue, 22 Dec 2026 10:50:30 +1000
Message-ID: <20261222005122.284896-40-alistair.francis@wdc.com>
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

Priv spec says in the Physical Memory Protection CSRs section, w.r.t the
PMP configuration register:

"The R, W, and X fields form a collective WARL field for which the
combinations with R=0 and W=1 are reserved."

Smepmp changed the logic a bit: this bit combo is now reserved if there
is no smepmp or if mseccfg.MML is cleared.

Add this check in pmp_is_invalid_smepmp_cfg().

Fixes: 19cf1a7d9e59 ("target/riscv: pmp: fix checks on writes to pmpcfg in Smepmp MML mode")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4820
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261113215537.158118-1-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/pmp.c                      |  8 ++
 tests/tcg/riscv64/system/meson.build        |  7 ++
 tests/tcg/riscv64/test-pmpcfg-rw-reserved.S | 96 +++++++++++++++++++++
 3 files changed, 111 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-pmpcfg-rw-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 04df53c23464..021ec978b5db 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -77,6 +77,14 @@ static int pmp_is_readonly(CPURISCVState *env, uint32_t pmp_index)
  */
 static int pmp_is_invalid_smepmp_cfg(CPURISCVState *env, uint8_t val)
 {
+    bool r_w_bits_reserved = !riscv_cpu_cfg(env)->ext_smepmp
+                             || !MSECCFG_MML_ISSET(env);
+
+    if (r_w_bits_reserved
+        && (val & (PMP_WRITE | PMP_READ)) == 0b10) {
+        return 1;
+    }
+
     /* No check if mseccfg.MML is not set or if mseccfg.RLB is set */
     if (!MSECCFG_MML_ISSET(env) || MSECCFG_RLB_ISSET(env)) {
         return 0;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 6a2629d7955e..cdd2e99d22a3 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -109,6 +109,13 @@ tests += {
   }
 }
 
+tests += {
+  'test-pmpcfg-rw-reserved.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  }
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {
diff --git a/tests/tcg/riscv64/test-pmpcfg-rw-reserved.S b/tests/tcg/riscv64/test-pmpcfg-rw-reserved.S
new file mode 100644
index 000000000000..94a0d6f02f5c
--- /dev/null
+++ b/tests/tcg/riscv64/test-pmpcfg-rw-reserved.S
@@ -0,0 +1,96 @@
+/*
+ * Test reserved pmpcfg bits R and W.  Code derived from
+ * the Gitlab 4820 testcase.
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
+	/*
+	 * Write 0x2 (R=0, W=1) in pmp7cfg (last byte of pmpcfg0,
+	 * i.e. a 56 shift).  Store the result in s0.
+	 */
+	li	t0, 0xff
+	slli	t0, t0, 56
+	csrc	pmpcfg0, t0
+	li	t0, 0x02
+	slli	t0, t0, 56
+	csrs	pmpcfg0, t0	// pmp7cfg = 0x02
+	csrr	s0, pmpcfg0
+
+	/*
+	 * Likewise, now writing 0x6 (R=0, W=1, X=1) in pmp7cfg and
+	 * storing the result in s1.
+	 */
+	li	t0, 0xff
+	slli	t0, t0, 56
+	csrc	pmpcfg0, t0
+	li	t0, 0x06
+	slli	t0, t0, 56
+	csrs	pmpcfg0, t0	// pmp7cfg = 0x06
+	csrr	s1, pmpcfg0
+
+	li	t0, 0xff
+	slli	t0, t0, 56
+	csrc	pmpcfg0, t0
+
+	/*
+	 * rshift s0 to get to pmp7cfg and compare the first 2
+	 * bits (R and W) with 0x2.  They must be clear.
+	 */
+	srli t1, s0, 56
+	andi t1, t1, 3
+	li   t2, 2
+	beq  t1, t2, _fail
+
+	/* Do the same with s1 - R and W should be clear.  */
+	srli t1, s1, 56
+	andi t1, t1, 3
+	beq  t1, t2, _fail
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


