Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847D1606A687
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYL3yt51
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoB6-0001QR-An; Mon, 21 Dec 2026 19:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9w-0005PW-7R
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:25 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9u-0005ZG-6G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:19 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso181209b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900917; x=1798505717; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9eB3XlJvVq4DX6n6dLEWbqTw//xZXbDqvFqIsCd6zdU=;
 b=pYL3yt51X1BGa8e8d1FFmQdUhGLaLg1W3auzydI7W4inq/QCgHJCDheVNvGASr0Y5v
 LLYtltbFrx0J6zmUbNlSI1rc2SBcFJkH+LAUEtaLESc1Gmt/uT7ioJFxal8UrySwDbNS
 PFfGyPOXRcUcxdY2sJvQ413eAawVGTIeg2TdEbidC6JUGCIPo4KXFlFHtwOftbT86iRp
 SuQrz+Za8Mw3D5DHfVhp8SsYi66Rc+HyCGmO8qTYVOV6tcz2IIjrteskQ22BRoU/K1UI
 2+7vHoA+zt6uII8bYz3yBNbaB//0I08m2PtUDnRmH+XqffCf/I6pWmD2uyelLqc5t7ei
 P6JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900917; x=1798505717;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9eB3XlJvVq4DX6n6dLEWbqTw//xZXbDqvFqIsCd6zdU=;
 b=z4kgAaJ7c1KSd1n2XwV4weopLgrhZS5RqUbAomurq55egZJYg2ft35KN23cuncbOoc
 ugXV9FshKTzTQ1wvAevxVY2T0dB9k5EiYyXN7o5FcRMuFJXWJuXThO9sswObMXoqHyqF
 htyDs320i2dd4EHWi+p0rFGy52Ii7eccbt4xmCYnZbRIsHbPmBiSAbb6Lf3/3yELBihQ
 5a1mqygs9dlpSa3WTKBySXtnXDuRlZYpbrmVwz1NwCfZ29gnLvu5QTHCNy8kwFp+yLu+
 khkW6Iji19VTfCIgNEOzdIs8MQKe5W+1gaHJgcX99x8VLoN2yijnY22O0HUqOXmWfC7a
 evjw==
X-Gm-Message-State: AB4q+uF8mUu3DWVNIx1utps8vUI9woVezLUP/4M45tnXKF3dHvI3Kq37
 /+3z22BVhIbBTWlgRnpNtu22lxS9EjlQNEDGv5TXJFxgcr5PuYL/p+sDhDbLq6R4
X-Gm-Gg: AZFdTZdNBWrauutf/zfZLLXqb0Dfw3Ga6g9HMSm0xPX6jYBK9ws58jN1fQASYpYFs39
 9kZi+o+Uiy81CvShiZyYhIW1JCCpgYsbfOV8IsBkkdwStcNsZtNljS/vkLK7sh4LNPxG4NV6XVa
 C3hxmHv+Yhqdyoa0lacbPv43rVih4lmqiBDTdTUFeB7PzL2QARzij+UEMQjNlL2zmzMv1wtJOdR
 Z7smWbsrG77yvjO/EHDBhZe1PDZoBoUVggFLhhodD07gkRPfP81cdcAZvCmgzG3V/G7VWsQLygY
 fkOL/uCg2eVDpmuu0UhU0OsKk12FXZqnuR9KYBYthB31d31+MvvFvRx6I3aokVGyE/aIDWUj8/3
 ZGOAQAH5TxyorHybM7J7COt1LO9XDmIsAsKfzmG6l52FxO+4DbVU088jS69d/IxG05bDL/vA/nG
 /Ysrvw9t+BMMoS3bAmdvUxv9dbcbwfeK/jryJKyOgl+Opb8jf5WLfwRKwy3RJjH718Bg6tcxkKc
 mNXfUL0I1vh5PHYLYCsEI90fcirAsQYY8ES6QLoBBnpMhQab3VYv8lalGrF17kzKmyZ5RKKfkUq
 HfOO67fiuf2iCqdQg+nY7WomAKvLcc5XPHbedBXLYz6d0Su2e5IFkuZIsqcVRYJSIcdW
X-Received: by 2002:a05:6a00:b42:b0:8e3:1837:d8da with SMTP id
 d2e1a72fcca58-8f274da3709mr283037b3a.20.1797900916855; 
 Mon, 21 Dec 2026 16:55:16 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:16 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 35/91] target/riscv: make mstatush.MPELP writable
Date: Tue, 22 Dec 2026 10:50:26 +1000
Message-ID: <20261222005122.284896-36-alistair.francis@wdc.com>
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

Add MSTATUS_MPELP in the write mask inside write_mstatush().

Fixes: 4923f672e3d7 ("target/riscv: Introduce elp state and enabling controls for zicfilp")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4220
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261112200635.549520-1-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                  |  5 +++
 tests/tcg/riscv32/system/meson.build    |  7 +++++
 tests/tcg/riscv32/test-mstatush-mpelp.S | 42 +++++++++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 tests/tcg/riscv32/test-mstatush-mpelp.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f32..e73455d021db 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2155,6 +2155,11 @@ static RISCVException write_mstatush(CPURISCVState *env, int csrno,
     uint64_t valh = (uint64_t)val << 32;
     uint64_t mask = riscv_has_ext(env, RVH) ? MSTATUS_MPV | MSTATUS_GVA : 0;
 
+    /* If cfi lp extension is available, then apply cfi lp mask */
+    if (env_archcpu(env)->cfg.ext_zicfilp) {
+        mask |= MSTATUS_MPELP;
+    }
+
     if (riscv_cpu_cfg(env)->ext_smdbltrp) {
         mask |= MSTATUS_MDT;
         if ((valh & MSTATUS_MDT) != 0) {
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 117ae6fbce4a..415a1c212d5a 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -22,6 +22,13 @@ tests += {
   },
 }
 
+tests += {
+  'test-mstatush-mpelp.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv32' in emulators
   tcg_tests += {
     'riscv32-softmmu': {
diff --git a/tests/tcg/riscv32/test-mstatush-mpelp.S b/tests/tcg/riscv32/test-mstatush-mpelp.S
new file mode 100644
index 000000000000..f70b4dfc32de
--- /dev/null
+++ b/tests/tcg/riscv32/test-mstatush-mpelp.S
@@ -0,0 +1,42 @@
+/*
+ * Test that mstatush.MPELP is writable (Gitlab 4220).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUSH_MPELP 0x200
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	csrr	s0, mstatush
+	li	t0, MSTATUSH_MPELP
+	or	t1, s0, t0
+	csrw	mstatush, t1
+
+	csrr	s0, mstatush
+	and	t1, s0, t0
+	bne	t0, t1, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
-- 
2.56.1


