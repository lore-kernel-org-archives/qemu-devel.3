Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973B7606A68C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESzXKGkw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBD-0001uP-Ic; Mon, 21 Dec 2026 19:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAX-0006Au-AR
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:57 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAT-0002Yz-S1
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:56 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8f22cb83019so153448b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900952; x=1798505752; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VKXKhpYDL228PFPlwlxJrbtJtOThImFcZaWwp7ksUNQ=;
 b=ESzXKGkw6GXFZ9MYwIr2EdVUbx0lcqvsdBbJdGI6TIkvzXiB/f0jyg3UzXNjUIHWnd
 DPY+xTcKDJipzuVL8d2hEW50Il+1+tKKCFAi/yzZ0i9ocBhME1kNpR2y1gcY4j+SdO1y
 a44/kzTajxo/Z9eRy0f5PLG85JAL9RKNB+gVtWGUWj4WRSTUYMk+CaMzkdu5wEevXgwp
 iZuBGQcoVeh9zTyUoZ0fpvIHSvCakAVH5Ik14qoSL3P3zp6njuwDXhrnOoCI7CGJ5u/x
 toGG+wNnuYaPFlZvCM7/dARwAb399RsG3NJEbhhXO8BJvbmdgpziHQ5O5TsJxuQ7fFGE
 kGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900952; x=1798505752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VKXKhpYDL228PFPlwlxJrbtJtOThImFcZaWwp7ksUNQ=;
 b=UGmUuy9e7Q7PgDHwQF0jW3pdfxAr2xQFYLpewjpkaGeJO2aw7dBlsM7G1AE0UOWp0+
 N0YZhpYK7eCdO61mGD6KfCv+ueEPUaGmH+mK1Vl1jh6YtHO9pHAEQpmJSxHuHpNxTFeZ
 GzmsZUgSvnXjlxW7yNxWpIM+dF3dxhecgJEjHHgHpU0/1hRDXEL2fp+KDico+dj3Qam9
 STf/TAERtS8JH4nBrWskG+2oLdHQXNyKGNleQZwV8SOqeqH1Utp9Q/hLtUkZ6OvSpmKT
 YMbuuYwtPODUgcQzGQ4+n5RqjN77L+zdRxTZH+dU96D1ndr5PPyDPYBlYVqpbn+8T8qr
 JU1w==
X-Gm-Message-State: AB4q+uHd/gDa0qkbTwMlQr7peNAHb6ZeoLawSpHocrlwurYWb1YHV21S
 JH6GF9AspPnB1ecDUfsfHYE+PzDl5D/t/XD3zVIPQfnHLww8u6b8TVtwfopxmpa3
X-Gm-Gg: AZFdTZegqZ+7lbCoVQ27cQ7Ai5NBVdvljkFXP7LJhs9/MJGUurd/6BwJaNEHL/4FRKd
 tbjOdD8mya+zhT3G9+gfT27BXEklkKQhISJ07SLLPXHkGEqaBZnLq42pxrYs4NZPfQJZudFCfu4
 uI9T35LkEl+rRfoeYXX9OHpsnyUNcXaUpBedZMH3JzxhUB4soK85ThmJwxKs4u3BlAvdfVKAvVB
 /IDYeIvIrXqgRDzJLzFnVZ3As59LIvvTK67ZREWeqU1KB9oYFyc413akKS7DFE302rPDYTq2QJI
 /fmLQQdmiC0VBGKt+QCMj2/15vlW6EwvjU55BluneQN/o2xaEuHHMZyksmqtCY+n1rpX1n5cwcc
 9on/+FffQnv4fepl5au1UfemawAHrd5OHn6xa3XfWJG0VIwCMK0Q7rWkUSf1ppaTpKovfelgPxf
 XhQYsxS6NXO/GWJvrzP22mhqO8A3udXc49uvk2FLREA1fp6W0LP540MFfQUh+3STXvabDPFE41p
 9aLTDPnLvvHGaikepd6f13mWxLpginJHAVg3dIvTBHE5rfFmw2pcyLkTmowELfRW9E6c3/PiAka
 bftFJoVnQRQAHYdiHxs5g/xogfTrz7dXwYTrbFEwMFHbkgO1WE8K17oQHCcJ19H6i+YqX5Caot+
 6BYoo6UY1M09SWQ==
X-Received: by 2002:a05:6a00:2e92:b0:8e0:9bf5:186b with SMTP id
 d2e1a72fcca58-8f274db36e9mr288189b3a.56.1797900952558; 
 Mon, 21 Dec 2026 16:55:52 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:52 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 48/91] target/riscv: clear hgatp bits from write mask
Date: Tue, 22 Dec 2026 10:50:39 +1000
Message-ID: <20261222005122.284896-49-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42b.google.com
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

We're allowing writes on bits that the ISA demands to be zeroed.

In theory we could let PPN[1:0] be writable for Bare modes.  In the
'hgatp' section the spec says:

"An implementation that supports only the defined paged virtual-memory
schemes and/or Bare may make PPN[1:0] read-only zero."

This is our case since we only support sv32, sv39, sv48 and sv57 and
Bare, thus let's make our lives easier and zero these bits all the time.

Fixes: 1349f9695208 ("target/riscv: UPDATE xATP write CSR")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4591
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-6-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu_bits.h              |  9 ++++
 target/riscv/tcg/csr.c               |  8 ++++
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-hgatp-rw.S    | 61 ++++++++++++++++++++++++++++
 4 files changed, 83 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hgatp-rw.S

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index 3579789a1f56..dcd3f239fe44 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -744,6 +744,15 @@ typedef enum {
 #define SATP64_ASID         0x0FFFF00000000000ULL
 #define SATP64_PPN          0x00000FFFFFFFFFFFULL
 
+/*
+ * Priv spec, hgatp section: "An implementation that supports only the
+ * defined paged virtual-memory schemes and/or Bare may make PPN[1:0]
+ * read-only zero.".  This is our case so we're choosing to clear
+ * PPN[1:0] all the time.
+ */
+#define HGATP32_ZERO        (MAKE_64BIT_MASK(29, 2) | 0b11)
+#define HGATP64_ZERO        (MAKE_64BIT_MASK(58, 2) | 0b11)
+
 /* RNMI mnstatus CSR mask */
 #define MNSTATUS_NMIE       0x00000008
 #define MNSTATUS_MNPV       0x00000080
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index e132690389be..6989393bac90 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5355,6 +5355,14 @@ static RISCVException write_hgatp(CPURISCVState *env, int csrno,
                                   target_ulong val, uintptr_t ra)
 {
     env->hgatp = legalize_xatp(env, env->hgatp, val);
+
+    /* Clear HGATP zero fields.  */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        env->hgatp &= ~HGATP32_ZERO;
+    } else {
+        env->hgatp &= ~HGATP64_ZERO;
+    }
+
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index e176587d1de8..9684628014e3 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -136,6 +136,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hgatp-rw.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hgatp-rw.S b/tests/tcg/riscv64/test-hgatp-rw.S
new file mode 100644
index 000000000000..4bda3c38f560
--- /dev/null
+++ b/tests/tcg/riscv64/test-hgatp-rw.S
@@ -0,0 +1,61 @@
+/*
+ * Test for writable hgatp bits.  See Gitlab 4591 for reference.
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
+	 * Write in HGATP the same value written in Gitlab 4591
+	 * testcase (0x8c00000000000003).
+	 */
+	li	t0, 0x8c
+	slli	t0, t0, 56
+	addi	t0, t0, 3
+	csrw	hgatp, t0
+
+	/* hgatp expected is 0x8000000000000000. */
+	li	t0, 0x8
+	slli	t0, t0, 60
+	csrr	t1, hgatp
+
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
+
-- 
2.56.1


