Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C871606A33B
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HeknHw8E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoB0-0000j0-Pz; Mon, 21 Dec 2026 19:56:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAn-0007hx-Ph
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:13 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAh-0004BZ-1y
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:09 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so151330b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900966; x=1798505766; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6urzxpqZNXkUNAn4d9HmaOjLMm76VfbjfUJ0JJ4coC4=;
 b=HeknHw8EkGy+NkPfuYF9t21cGhRUuUpxaJ1S0qg3Ug8S3yMjmPY/OczIJWY1iFpX+c
 c0wt75TyMk86yvoPSJn9wjJgoVXXM4OOjfawnRADMqkeouTQwXZTOwJnDO1OFO9xHkih
 Cb4yC4ncQwxo6LsLW5yqvyYimBSh84Z3P7v1Ora9MlN5gHPz9FRGnhMSiSf1/M5KKv2u
 nDOk6odQ46qgOLBKC0SfFffcS68N2kJZKb0G+Q+MNfBS5AKutyp7iHnEQkd/2IOgZG15
 uFQcaBuGJoRBE46bgo3gggslQja41MKAjY+jOW4Jyzi9nZzT+g5HNiAiHwtWZgA3bvfl
 8ofA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900966; x=1798505766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6urzxpqZNXkUNAn4d9HmaOjLMm76VfbjfUJ0JJ4coC4=;
 b=dMKiI+nRqDSw8PZq8zC/Vm/Kld77czzSFShhIBjhNgs3Chrt3ag3C3M4bVNEWY6KAc
 v36NyIXcLqghZv8hCk5YZ6CzXjZdIRhPVLnq3IYCD3zMlLKFkxgqj3NpNqWb08sBt1Wh
 bbedeWokZEABBcbx5WhGMrjKKIWdaUWUQL4PbhVLQPWJqnf+uI42351wxWDvET4QMU6e
 ZieDhbhhbLyFeDSmLul/2HV6u5BUsukjGEFCE7vFKqrR8MlbsxWsD9+Mcn+F+a9OrHOK
 QWdISgAghsQcCED+FjIMsK1MFE80UeK6xk4qG1gkjvfqmvy7ZBz725tDrFn56/Xv+lM9
 sPQQ==
X-Gm-Message-State: AB4q+uG8BQyao5eYCKT8vyaRvpWYh3pl/XlLeQcBAFCFgsc1yFVp8JRF
 csH79eAxPNX9cJ/yFYrdWtL8WShYn033hTxAu2aR+HT3JspU8sNmm8Jlcq/lXDEv
X-Gm-Gg: AZFdTZeulwKOejbmke/ftxRH5UPQhOxpSsE+ZncWaqfIIkC2kETHc8Vnr6L8v0IzEqr
 EGFaNs/kCRoBaQct3RJMpUBoAk/pM6qKNBtC197L5YbPHu0pwlt58ET/6Q/H6BXOCVgcwnVheA4
 ckwsD7taCXag911/87msEgzN6dud5ilAaqErYzclgDqGK7evAzr6qZalWiMLtcOtF5yffpVvkRC
 sFTrd3f5gZSCGLdX7NLvPMT7gDzolEwhgRyGmLR1xy6W+ygOcZIHqK3I8SS9zRYb7FSPoyaFm8B
 XrKGDhg977c5lzrk4KAvtxtw8tbvXL1vmlHzVzmnYrQTytpmWedn//tDZQYx954J3grYo27QSpj
 s3L9nzXkPcwaRxrTYQ+v6lU0JlDR9igexg+uOl8aNt0ZYV4JA9Af/wOAEX0+qYhSWQ+dN9jV/Nz
 BodhnZhABRFRslBb1V4SpW8rpS6g7We19c2MxE/oM8/DupdrY6JRYTDxBrGEkYZE7sJMfnwWEtc
 grTDMdq6ps+0UFk/OYeTghEgsdejSlaC0s+z70otvDWdnzWMWPFdQNt8hICkbX7OFRaDFrpnHcy
 18fQZlZlYdUU3uIao/lqi8JDdQoaX/RG64etzUSVcKkTWrjjv2Eg5sZ1d4TRnmMQ1UQg
X-Received: by 2002:a05:6a00:1703:b0:8a0:2580:c43f with SMTP id
 d2e1a72fcca58-8f274d806f8mr365969b3a.20.1797900965645; 
 Mon, 21 Dec 2026 16:56:05 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:04 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 53/91] target/riscv: do not write RVG in misa CSR
Date: Tue, 22 Dec 2026 10:50:44 +1000
Message-ID: <20261222005122.284896-54-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42f.google.com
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

It seems like we can't write RVG into misa.  The bit has been marked as
"Reserved" for priv specs 1.11+, i.e. it does not represent the
extension pack "IMAFD_Zicsr_Zifencei".  The official explanation, at
least from what I could find, is that setting RVG is redundant with
reading riscv,isa and/or other extension discovery mechanisms.

To make matters more interesting, 'g' is still supposed to be present in
riscv,isa.  Toolchains will keep using 'g' in their 'march' normally
too.  So aside from sparing one bit in the MISA every other use of RVG
is still valid.

We have a good chunk of code that uses RVG as a synonym for that
extension pack and, for now, I don't see a reason to refactor it.  We
will cross that bridge when/if RVG acquires another official use.

For now, if we're running priv spec 1.11+, filter the bit out of misa.

Fixes: 4f13abcb2bcb ("target/riscv: add RVG and remove cpu->cfg.ext_g")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4811
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-11-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c               | 17 ++++++++++
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-misa-G.S      | 51 ++++++++++++++++++++++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-misa-G.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ab278a97bc6a..929ee0a2796b 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2239,6 +2239,15 @@ static RISCVException read_misa(CPURISCVState *env, int csrno,
     }
 
     *val = misa | env->misa_ext;
+
+     /*
+      * RVG is reserved for priv > 1.10 but we're setting the
+      * bit internally as a shortcut for IMAFD_Zicsr_Zifencei.
+      */
+    if (env->priv_ver > PRIV_VERSION_1_10_0) {
+        *val &= ~RVG;
+    }
+
     return RISCV_EXCP_NONE;
 }
 
@@ -2267,6 +2276,14 @@ static RISCVException write_misa(CPURISCVState *env, int csrno,
         return RISCV_EXCP_NONE;
     }
 
+     /*
+      * RVG is reserved for priv > 1.10 but we're setting the
+      * bit internally as a shortcut for IMAFD_Zicsr_Zifencei.
+      */
+    if (env->priv_ver > PRIV_VERSION_1_10_0) {
+        val &= ~RVG;
+    }
+
     /* Mask extensions that are not supported by this hart */
     val &= env->misa_ext_mask;
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9cd62c27e983..d91e28a4d213 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -161,6 +161,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max,smpmpmt=false,smdbltrp=true,ssdbltrp=true,smrnmi=true', qemu_args],
   },
+
+  'test-misa-G.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-misa-G.S b/tests/tcg/riscv64/test-misa-G.S
new file mode 100644
index 000000000000..45a9ca720ba9
--- /dev/null
+++ b/tests/tcg/riscv64/test-misa-G.S
@@ -0,0 +1,51 @@
+/*
+ * Test if RVG is being set in misa.  See Gitlab 4811 for more info.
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
+	csrr	t0, misa
+	li	t1, 1
+	slli	t1, t1, 6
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


