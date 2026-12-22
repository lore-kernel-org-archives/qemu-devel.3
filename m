Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D40E606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWGE36ja
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBH-0002KO-8B; Mon, 21 Dec 2026 19:56:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAf-000706-A7
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:05 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAc-0003dz-Ux
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:04 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so134209b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900960; x=1798505760; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/yfOoDXuoX6enO3C1AzGFlMA2WwCCUFBJ6iwlPl/YLI=;
 b=eWGE36jazs0E2ftaW3tkdixkepHxCnEBsoz7hK/7HalxzZcrkEcAgAQxXmR/cXETZy
 lxep8dsI0Z8pTV2fwztTn1vSuW59ArFqKTfK5uNJE1c6carmr/av+6p8Lce0kvyfSQJv
 SDdyAkTwKbumXHB8hhES/Po+229xcts2b+EhsyiGMHMXJLQ+1xLE6oPYUnnA+Td1mwul
 Ns3tXpNuTFgRIlMmmY+HEWNtiZZ9wFj6wMfYFhpgxKq61WdzxvQMEbjuG3c5YetzT7ia
 vVm/d1mQ7+XlnqM8sZBe9PI4Dp3/slFKso7USFK5B+6BGx6Zd+7Li9UoSnWByGnFgyin
 fueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900960; x=1798505760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/yfOoDXuoX6enO3C1AzGFlMA2WwCCUFBJ6iwlPl/YLI=;
 b=qHR4kjrosYragnXcozsXOClowWGuNy6OwFLoci3Y6f3CE3HXRcvABHCQCP0kwNWiN6
 hmpSjdI/0JwH8b5VpKyqpiJgnw+Q3lH5lAvQ3EA3Oe/kjl/VnxtkTjCqDU+evLL7YRRM
 zff+ceiwQtsawJ/ZReR93NXRcMnbLTkF+jzJgU5lQO5mSCaeHt0tQ8S16S/Koa5XvnFG
 QJnf1g4FX55GVo7InWKj46adAsdvn0Kvc92S3KXrOupgrHRDhN1Z2leh4VZidAhwy3G4
 Np/s/7GHjL3VcOZBGhJy2/NefcE+wOLVQsuDuJ302+lj4IxLH3CHEKcpGCAQpntvz9Nq
 cYtw==
X-Gm-Message-State: AB4q+uGzFvHavW85y/2w6Sg72l0Uhw1S86stjG9xHK0uOJL7rwokOT+n
 xfo3XLbQng/igzkWEuHlppoi/a12WAYlIw7PAtNenZJ+HbvertB0C1j6eb0vjbMz
X-Gm-Gg: AZFdTZdwgeBzcn6fTncPW0Hf2S4LnrMUR/Af/7xUCCGVQe30zqsStmAtpQiNKOWh9eu
 8U8HqwfDNSILEdgWZbJyJiXJoRHMmiIMZgQKd0zug+TJn1L81DyOpRINqhP9J0SH7ExOV6XjZUq
 d4glAMRXphcRL9I+IbaqYc8AfflD65x5lXSZAD2hr5PcE3V3jTRiSPnmInSmnD7hGSvtm8Jgkzd
 e7mbzcgXOdaP4ovcM6iT1Nhajvsm1P/kzoLWQvzsucEtybvNg//YAT/rokE+Ww24oO9uIKdOkWG
 ncImYT6MfBwRnu6E7l6NXvCwlyWiM1peqto6DjMz475V+iuNtkqoAJfewF/CTvaavtL7TxbfM/S
 ISVKtSh/4LhkqAlzbAPXr5zU3SUn27759arW5T64Js2Go3Mj7ROTOSPV7mZFCYj9V4tVAzvyskQ
 T+7gxJxz3vBhtBMPqXP/NuEvl6FQXYpAFdo7+aKz/x71aCZ+Tshj7f95qcPRWBAPFrabIfQySKb
 6UBlLFHDtntaeCNu2BETtFrEC3Ibv9tbJQkDG2V4Td6tGTo2TSmJo4xZv0gx/n7D8Sl4zPIWPJY
 Ho5jUE2b9yDt4xMvDfJq73zMwCC/TOXgeZRXBPlVENrT44Rek1Ets7/ZyqcgpKcU/qoJ
X-Received: by 2002:a05:6a00:950d:b0:8f2:4229:353a with SMTP id
 d2e1a72fcca58-8f274bc8a72mr350013b3a.2.1797900960272; 
 Mon, 21 Dec 2026 16:56:00 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:59 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 51/91] target/riscv: filter out reserved (m|h)envcfg.CBIE value
Date: Tue, 22 Dec 2026 10:50:42 +1000
Message-ID: <20261222005122.284896-52-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x432.google.com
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

We can't allow CBIE = 10b to be written since it's marked as Reserved.

Fixes: e979f6a15552 ("target/riscv: gate envcfg CBO fields on extensions")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4216
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-9-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                | 14 ++++-
 tests/tcg/riscv64/system/meson.build  |  5 ++
 tests/tcg/riscv64/test-menvcfg-cbie.S | 82 +++++++++++++++++++++++++++
 3 files changed, 99 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-menvcfg-cbie.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index a715f48e0132..83eb44a5909f 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3431,7 +3431,12 @@ static RISCVException write_menvcfg(CPURISCVState *env, int csrno,
 
     /* CBIE/CBCFE are read-only zero when Zicbom is not implemented. */
     if (cfg->ext_zicbom) {
-        mask |= MENVCFG_CBIE | MENVCFG_CBCFE;
+        mask |= MENVCFG_CBCFE;
+
+        /* CBIE = 0b10 is marked as Reserved.  */
+        if (get_field(val, MENVCFG_CBIE) != 0b10) {
+            mask |= MENVCFG_CBIE;
+        }
     }
 
     /* CBZE is read-only zero when Zicboz is not implemented. */
@@ -3613,7 +3618,12 @@ static RISCVException write_henvcfg(CPURISCVState *env, int csrno,
 
     /* CBIE/CBCFE are read-only zero when Zicbom is not implemented. */
     if (cfg->ext_zicbom) {
-        mask |= HENVCFG_CBIE | HENVCFG_CBCFE;
+        mask |= HENVCFG_CBCFE;
+
+        /* CBIE = 0b10 is marked as Reserved.  */
+        if (get_field(val, HENVCFG_CBIE) != 0b10) {
+            mask |= HENVCFG_CBIE;
+        }
     }
 
     /* CBZE is read-only zero when Zicboz is not implemented. */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index fd52d1e4ec52..be9d892a95d5 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -151,6 +151,11 @@ tests += {
    'cflags': cflags + ['-march=rv64gcv_zicbom_zicboz'],
     'qemu_args': ['-cpu', 'rv64,s=off,h=off,zicbom=on,zicboz=on', qemu_args],
   },
+
+  'test-menvcfg-cbie.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-menvcfg-cbie.S b/tests/tcg/riscv64/test-menvcfg-cbie.S
new file mode 100644
index 000000000000..324993d214ac
--- /dev/null
+++ b/tests/tcg/riscv64/test-menvcfg-cbie.S
@@ -0,0 +1,82 @@
+/*
+ * Test if menvcfg.CBIE/henvcfg.CBIE reserved value 10b isn't written.
+ * See Gitlab 4216 for more info.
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
+	/* Set menvcfg.CBIE [5:4] to 0b00.  */
+	li	t0, 3
+	slli	t0, t0, 4
+	csrc	menvcfg, t0
+
+	/* Now set it to 0b10.  */
+	li	t1, 1
+	slli	t1, t1, 5
+	csrs	menvcfg, t1
+
+	/* Read it back, rshift it, check if it's 00.  */
+	csrr	s0, menvcfg
+	srli	s0, s0, 4
+	andi	s0, s0, 3
+	bnez	s0, _fail
+
+	/*
+	 * The same constraints apply to henvcfg.CBIE, thus we're
+	 * testing it like above: set it to 00b, then 10b, then
+	 * see if it's zero.
+	 */
+	li	t0, 3
+	slli	t0, t0, 4
+	csrc	henvcfg, t0
+
+	/* Now set it to 0b10.  */
+	li	t1, 1
+	slli	t1, t1, 5
+	csrs	henvcfg, t1
+
+	/* Read it back, rshift it, check if it's 00.  */
+	csrr	s0, henvcfg
+	srli	s0, s0, 4
+	andi	s0, s0, 3
+	bnez	s0, _fail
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


