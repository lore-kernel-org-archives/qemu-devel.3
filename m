Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC59E606A68F
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gljBwZRw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAh-0007FQ-ST; Mon, 21 Dec 2026 19:56:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAT-0005vw-J8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:55 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAR-0002AL-9T
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:53 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so194614b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900950; x=1798505750; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/eOrPrY06L9CHpTn/IhkjiIwveWwXhcxkqw80/Pi/Yo=;
 b=gljBwZRw4OWg2ykmzNDtJuNVvDXOB5f7MfmaJ1R5I70XqM1gHMUf1TMnkEZgeYxZlN
 CxTUME6B+MivSXwRw2Rff5ZC0oWGQNGqs3/oYlxiLVPk0ODsaBuZQISQFTkye39YRIL3
 Z8xDEWVRka1jwMUjr7SM7meRhwz8O5u5WKJT7tV8lloZa0bn4Y29XggfmNQUFyzb6c/k
 flAnyB239I6B/FuDChUgcgpgKCuXi1bIdnDMqS3cdieLaDb+C64GmpjaaOn5/6QYzggB
 z8JMd2wNKvWOfp4UtZ/8g4oES9T6H0Q6U1mCpcdCxzqL19VdhCKfdvg/XPnlrU3T/6hg
 xIMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900950; x=1798505750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/eOrPrY06L9CHpTn/IhkjiIwveWwXhcxkqw80/Pi/Yo=;
 b=10m/Zy7xA3eEoAl1sdKLzHDEc0hXtiSEiOuYdMimqIka9j6nu22y6LJXLspVlCvyDy
 71pzPYhgqr29EGNG1F+e4Ei4F/5y9CJx7ljCNEkoclp+RUfzHfhyYhl0WB2TyTpo3fWr
 NsyJxPtYYoPtmv/HUDsTDQqWa+I7gzUhIfTldydKId9KmG6vdgNARtfy0aliftS19Ddj
 mkdxHgePwEO4kNrlA28QRyNDtGh32nSCx+b28d42Um+6uAjOCIqtHBp/3FPaOX7y2O6k
 13jP9jTZFQw6DFCE3mlxC9QWsJDy0S+0ot7vAophfJkvcTacl49J9XHx5r64RZj0FPNi
 K59g==
X-Gm-Message-State: AB4q+uF4WCTV5xFfO0YNJ+57/6U3ux191Z/e3jS1hWqMsO94hBzjxLeH
 V3oDXD+EjktkJqm/lXmb5JSzmzd7iDctw8nE8cf61JlaCdhF61mNC8G1bzW7A7ub
X-Gm-Gg: AZFdTZc8hUYDegp6KYrWcxzkUB+aI4odY1w3+gRFtHBwKMw69Ov+qEngIUj7vihKF02
 SBicx6R8a/7h75fH7yiVOWczBUJo+USVLXjF2HQOgQCEmJn5McXq9KSCBtsqxo1/bvskK4NiBBC
 /qUPOqbtMcOW75RfZhY5ZMsmgb8jw9JFnsusm08qoVH3ryzPgYtmvtX92BDpzghSP3ZiSEujsWA
 9DxzwuH44wL0cuoppqrMH5Ao58382uCaLZrBwN0ngSnYdNQBsX/1tGMsv93WRV0Ffb83FU2xUlX
 +ppkLGuK7+Esp2aHoP6NfeViUupaunHTTX4P1r5lfH/hvZshpO1+pjwZh7gjiKH6a8CbOk9Y4v2
 Axe427K4SwKucEPNUn/oLEQofrVRif8x1Phm8PotUsFFCO8CV9VUjBCnvGxYQLTYhe1PGCx1iGM
 7ytqUbmFvDHONzFueEnqadfaXtQI+sRIUpnf00Ovl4edjKKvzOmDNOUowtyLOkZVzN4mJLXH/Av
 xrWffLYbFL7aOTM9W65GSA7pDq7nDK2/OmdM3Y8rEyMTokJ8GMHZOyIgLiEtj0jDZjrK8IBuw98
 oIXJztFbDev0l4k5Sjs3VBNfpDwbzqVUh/zjxbq992MjaUf5PKZHQjflWyIG4CKbND4n
X-Received: by 2002:a05:6a00:2ea3:b0:8e2:5619:fda3 with SMTP id
 d2e1a72fcca58-8f274e02cb4mr326818b3a.26.1797900949957; 
 Mon, 21 Dec 2026 16:55:49 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:49 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 47/91] target/riscv: fix hedeleg writable mask
Date: Tue, 22 Dec 2026 10:50:38 +1000
Message-ID: <20261222005122.284896-48-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x436.google.com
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Bit 19 (hardware error) must be writable in hedeleg, i.e. it must be
delegable.  Add it DELEGABLE_EXCPS.

While we're at it, hedeleg bit 0 is only writable if IALIGN = 16, i.e.
RVC is enabled.  Remove bit 0 from the delegation/writable mask if RVC
is enabled.

Fixes: bc083a51caff ("target/riscv: hardwire bits in hideleg and hedeleg")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4592
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-5-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                 | 11 +++++
 tests/tcg/riscv64/system/meson.build   |  5 +++
 tests/tcg/riscv64/test-hedeleg-write.S | 57 ++++++++++++++++++++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hedeleg-write.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index c94ce885945e..e132690389be 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1837,6 +1837,7 @@ static const uint64_t all_ints = M_MODE_INTERRUPTS | S_MODE_INTERRUPTS |
                          (1ULL << (RISCV_EXCP_LOAD_PAGE_FAULT)) | \
                          (1ULL << (RISCV_EXCP_STORE_PAGE_FAULT)) | \
                          (1ULL << (RISCV_EXCP_SW_CHECK)) | \
+                         (1ULL << (RISCV_EXCP_HW_ERR)) | \
                          (1ULL << (RISCV_EXCP_INST_GUEST_PAGE_FAULT)) | \
                          (1ULL << (RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT)) | \
                          (1ULL << (RISCV_EXCP_VIRT_INSTRUCTION_FAULT)) | \
@@ -4947,6 +4948,16 @@ static RISCVException write_hedeleg(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
     env->hedeleg = val & vs_delegable_excps;
+
+    /*
+     * delegable_excps includes bit 0, which is writable only if
+     * IALIGN = 32 (no RVC present).  Ergo clear bit 0 if we have
+     * RVC.
+     */
+    if (riscv_has_ext(env, RVC)) {
+        env->hedeleg &= ~1ULL;
+    }
+
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9754c2a55ae9..e176587d1de8 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -131,6 +131,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcv'],
     'qemu_args': ['-cpu', 'max,smpmpmt=false,pmu-mask=0xfffffff8,smdbltrp=true,ssdbltrp=true', qemu_args],
   },
+
+  'test-hedeleg-write.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hedeleg-write.S b/tests/tcg/riscv64/test-hedeleg-write.S
new file mode 100644
index 000000000000..919de1fb3fe2
--- /dev/null
+++ b/tests/tcg/riscv64/test-hedeleg-write.S
@@ -0,0 +1,57 @@
+/*
+ * Test for writable hedeleg bits.  Based on Gitlab 4592 testcase,
+ * which is derived from riscv-arch-test.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define HEDELEG_W_MASK 0xcb1fe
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
+	 * Write a full 1 mask on hedeleg, read it back, see if
+	 * all the expected bits were set.
+	 */
+	addi	t0, zero, -1
+	csrw	hedeleg, t0
+	csrr	t0, hedeleg
+	li	t1, HEDELEG_W_MASK
+	bne	t0, t1, _fail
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
+	.balign	16
+semiargs:
+	.space	16
-- 
2.56.1


