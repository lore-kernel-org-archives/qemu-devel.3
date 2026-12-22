Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46692606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d64meNNc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoB6-0001R3-FQ; Mon, 21 Dec 2026 19:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAp-0007xY-Sh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:16 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAn-0004pR-Hh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:15 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f2384e6587so117151b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900971; x=1798505771; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gRmwjSGBD4X170hkagZE+472c5RsHxg1RI405HPbdhw=;
 b=d64meNNcW/IhiRn8Mcg6P7TU7PX9Brlue945kWS09kVmkuE9S7ww6XnWq5kUAs+CAc
 gslKjez9G8xqp6EYWVAVxLL/EsnCaufNuefeBCZd5JG3lSIG+FwjAXoeZoUFaz5EMLWu
 E4bO89Nq15vj4OfGWy65QrGi78nQ+snU/Hj4AO6payuA6rS82maab0IO7l8ztEhRNCjA
 IBvDOstxCEJWnnd4wtRkW/ca7YM5QFynKgJ3o0Kx6X6NTm3HvNbRK7dFDVmoXQuUij2j
 i09vnUd0jlNaOqCok+njUFWcAT/8zzd7mmQSNjzuswrvCbXndDwuzYaqndrUr9vI+ILr
 GvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900971; x=1798505771;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gRmwjSGBD4X170hkagZE+472c5RsHxg1RI405HPbdhw=;
 b=WYFKFUrRegpImaIPdjRtj7DiuWDsq5zUL3I7c870oEdLEHhMI5I8G4B36Y/LTWck0K
 er8kjjwH7qYBwiGnO1KPa1OZ8Xz0RsGs+msC+sSzOZ6GKSNSPOMBAp30ggppFDx90JWI
 WlQl+6jyVvop/024Nu9pF2r4Pqlm7WNhEOLV7GpMkER6W0wSEMTi1+vbdcErxzOwuapm
 rMD5s2jXQ0ZijlvTJTkpbAPwwtm64ar7aKO5AHliLRTZ54avhe/pYJ2kTeAAcfBc2WgT
 Q/uXIxjIErBKtRPYlEQu3aCQA08FMpsdKoMB5hNn06T2Uejfl62m1R0yM6J7yUW5CNR7
 Yy7Q==
X-Gm-Message-State: AB4q+uGrDvD44/XraI3VJFbUkSEvV9DueHilEHdRCMcwBrYap7pwS+Z9
 Zn+4/0WaifFURPDG1NkxHbhjjGPpX/0K46IUWrjSKzYmfobBQOOlmZL3DavA2a4R
X-Gm-Gg: AZFdTZe8n7d5377TGzdKXxT2VE8/Mxvvt3m1gPy7OAP5T00qJYsCzv7SKKtJLBBdKd4
 ErGNiokaGf4MLxUN9Cv9j0FVU2M3OWcNKKua4iRUe5Lg4w93Nq+VMEzcD2UidyX9lvXo6yDzGDF
 InVG5bFi2NDPUG52NM5R+oIY3M5uoA5k2+3Bpj9K4YDxBfgWmAZGpjUilDQS7ezVz0dF7phJgD5
 tLXgWXYZbV1wq6EOKqK0oYta2ByCKCosep62LNPGj41W9JpYcbEvwE2vGvRoKUo7S1ctYQKtEiK
 1F43JGj2Y1tMtRdJMFiONjM5Ze3RSSAaVQJgSVd6fENk/4rNPIsU7KADmULKX26hASnRttfQZJw
 OxUcBsf54EgwDTAI0yfDPRBIAl1xIJtqBAtkT/gD0NQl3cPP46hfuqdCe1sEorptR+Z0Mxz2VnU
 wFeaeYoPc+tlsjxRuLUoMNPB+P/sY5DJKnH4gefJ6BlXJruDzf4AFRL5AAmPErknOCpYoBrZn+x
 EUKXeMB0Mq8dD1+HaSiHigDuQ1DSfJPlZf7meVq6TGd1TA7gHntj/66nQ0u9RrBfXgK3auoMq+l
 P8yxB7mE5v9UvNqZ5Ddo70xYQJ1Zu1TzAZgLnwd0IfS3xt9mZpsz8xlx4LpctncsQQYV
X-Received: by 2002:a05:6a00:4219:b0:8e2:1c28:59b4 with SMTP id
 d2e1a72fcca58-8f274de9b80mr283918b3a.28.1797900970782; 
 Mon, 21 Dec 2026 16:56:10 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:10 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 55/91] target/riscv: clear mstatus.MIE if mstatush.MDT is set
Date: Tue, 22 Dec 2026 10:50:46 +1000
Message-ID: <20261222005122.284896-56-alistair.francis@wdc.com>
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

This is the same logic used by rv64 with the difference that, for rv32,
MDT is located in mstatush and MIE is still on mstatus:

- write_mstatush(): clear mstatus.MIE if mstatush.MDT is going to be
  set;
- write_mstatus(): for rv32, if mstatush.MDT is already set, clear
  mstatus.MIE from 'val'.

The logic for rv64 is unchanged.

Fixes: d2e92f1c6d44 ("target/riscv: Add Smdbltrp CSRs handling")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4827
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-13-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                    | 22 ++++++++-
 tests/tcg/riscv32/system/meson.build      |  5 +++
 tests/tcg/riscv32/test-mstatush-mdt-mie.S | 55 +++++++++++++++++++++++
 3 files changed, 80 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mstatush-mdt-mie.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 9414f741d5dd..429d7093a948 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2091,6 +2091,7 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
     uint64_t mstatus = env->mstatus;
     uint64_t mask = 0;
     RISCVMXL xl = riscv_cpu_mxl(env);
+    bool is_rv32 = xl == MXL_RV32;
 
     /*
      * MPP field have been made WARL since priv version 1.11. However,
@@ -2130,7 +2131,19 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
 
     if (riscv_cpu_cfg(env)->ext_smdbltrp) {
         mask |= MSTATUS_MDT;
-        if ((val & MSTATUS_MDT) != 0) {
+
+        /*
+         * For RV64, we'll have both MDT and MIE in the same
+         * register so the MDT state that matters is the one being
+         * written in 'val'.
+         *
+         * For RV32 MDT is located in mstatush, thus we'll have to
+         * check env->mstatus to see its current state.
+         *
+         * For both cases, if MDT = 1, MIE must be zero.
+         */
+        if ((!is_rv32 && (val & MSTATUS_MDT))
+            || (is_rv32 && (env->mstatus & MSTATUS_MDT))) {
             val &= ~MSTATUS_MIE;
         }
     }
@@ -2206,7 +2219,12 @@ static RISCVException write_mstatush(CPURISCVState *env, int csrno,
     if (riscv_cpu_cfg(env)->ext_smdbltrp) {
         mask |= MSTATUS_MDT;
         if ((valh & MSTATUS_MDT) != 0) {
-            mask |= MSTATUS_MIE;
+            /*
+             * Priv spec: When the MDT bit is set to 1 by an explicit
+             * CSR write, the MIE (Machine Interrupt Enable) bit is
+             * cleared to 0.
+             */
+            env->mstatus &= ~MSTATUS_MIE;
         }
     }
     env->mstatus = (env->mstatus & ~mask) | (valh & mask);
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 3217c519518b..79ad7b89ac0e 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -32,6 +32,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max,smdbltrp=on', qemu_args],
   },
+
+  'test-mstatush-mdt-mie.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max,smdbltrp=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv32' in emulators
diff --git a/tests/tcg/riscv32/test-mstatush-mdt-mie.S b/tests/tcg/riscv32/test-mstatush-mdt-mie.S
new file mode 100644
index 000000000000..8763bc876858
--- /dev/null
+++ b/tests/tcg/riscv32/test-mstatush-mdt-mie.S
@@ -0,0 +1,55 @@
+/*
+ * Verify that when mstatush.MDT = 1 MIE is read only zero (Gitlab 4827).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MIE 0x8
+#define MSTATUSH_MDT 0x400
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Write mstatush.MDT.  */
+	csrr	s0, mstatush
+	li	t0, MSTATUSH_MDT
+	or	t1, s0, t0
+	csrw	mstatush, t1
+
+	/* Check if mstatush.MDT is indeed written.  */
+	csrr	s0, mstatush
+	and	t1, s0, t0
+	bne	t0, t1, _fail
+
+	/* Read mstatus, set MIE, write it back.  */
+	csrr	t1, mstatus
+	ori     t1, t1, MSTATUS_MIE
+	csrw	mstatus, t1
+
+	/* Make sure that MIE is not set.  */
+	csrr	t1, mstatus
+	andi	t1, t1, MSTATUS_MIE
+	bnez	t1, _fail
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


