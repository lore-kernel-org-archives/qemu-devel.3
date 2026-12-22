Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDBD606A6AF
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hagQPHwE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAx-0000JQ-8r; Mon, 21 Dec 2026 19:56:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAR-0005sQ-8s
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:51 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAP-0001nq-2y
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:50 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f717c96531so2167845ad.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900947; x=1798505747; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CIOdmyCuw7wCnb0vwrwNkFqVukmbDPOtn5agDfwdhrg=;
 b=hagQPHwE3UEaBBPYSy9Kw/QaRzeO8mMbUCfAt7UbV0NQjTpDA1SpqhgvInO4Kal6JF
 DeylJj8GwaCD3cJHditgy4CZEsf9F6Z35dsV6vrLlIQ7RdlPe6fdJGj/AKqzyO2t7ng1
 nZOWFznDUUww4P/1wVRr/DT2Sd2/ZWXcKW5X6aAO0Y+66rrGnZKeJo332Tj7aKxTYeFW
 q5K92kErCE/AdkbC7xQK2lA7MLDLh/KL1oB6kWqEPL6k7/qoeaBCVYwL4LoEFf7ukTIR
 4weS7hF497U1om/AzGid2nXov7q4zQ8O+yXOLdeh3xIUpJs4tRl3Y7+tpoAIJNtkuDGH
 7JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900947; x=1798505747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CIOdmyCuw7wCnb0vwrwNkFqVukmbDPOtn5agDfwdhrg=;
 b=HJoPytWjhOHZqovaZQJvGX8OHOw14jCfSpZdgHDOCrqbIVaWL6lYcmWfqFtlS65Gtn
 2ex52QjCvpX3SOqvYo5TWCx7fap1swpj1nhkG3SvqgnkEUrvT3TpfCsgn+VhZksOykJ3
 YuNKwURm0oLi5vF4wCyJoH+dq4qDMxFq7jED29WWzcuzX3W4VQMpQivmVdOTiGwG/MxX
 Q8UegEDXo+GGSiTUKUqKRz0H3AZiuZEZ38P7PbPKd0MyL/5t9ofVH4sNqaV3NM//5QGe
 KVtH/0dwuLqY1D04EmoNHbU/ybwahrxp43Npor8c4NCZj+ifRvfQwoitU0aRxJLJsuLb
 H7UQ==
X-Gm-Message-State: AB4q+uFmju8x/mL5CqVXXnhze61iU+5BmoK3uBmkvTZXgRXM61Rw4Qyz
 jibDvQs0lNbBcmAC7tYvfuj8INrFldRVqC3sAKMKj7x1xxo5m6qqsD07u7rVPi4i
X-Gm-Gg: AZFdTZdzHrgXp/au+bt1UxiaQz+g6RKe865Z7WJQx3vocSz0xI1YDFDfmdCmKg7JlUX
 0TJ8gQupS+Iyu205E51VNBTsR6xtbEqpHa2dCN3WuXwTjLyP9pYK2Nss95eXha55EwzKRrZFl/k
 5IWDQclA2J7haL2kv+vI2OgKdar+N/DvgM0eqmfMEUf54GvGJzkXzoam3UIpk+aLXkrFGugxbBt
 /Wf8ayaKrC7/u4eARGqh4gX6jTYUvHupSoxti8etmsyRXykL8dREkTFtP4ycnHNGGdwa6S6qMvg
 17sNrm+eKfLW8ZuqQCaya9DlyHxA4LC8ZR5fDoUMU3iU1s5FZlVzb7oYBG2Y6w+jsy2kEImCZhh
 3CTL9e3xfCbJEmLaxHwF3a4r0tJZhHvx35SBJfLkbzLvqsh8SIyknKjpsq/6X+K3khoC5ub0nHD
 hI+75iFuC8m5bMSmZmuyQD2DtnX9ikpP83XbJoAsrp7P657dDeqh8s5yXJGBdeV5iQfxWm4CqBk
 P25IUH9ReFx3V6fhDHujbaU9/xhMYqKJaepUGU/aNEvk7wgV6ZdQkEnebOPU8j5PkPmCybqwWdu
 xDXlTDWvyii2JKO3SstxfcFPLefvUpU8yOArWM7PKX9rFA7QpetGFLx/I2hOQGZie+u5F62ygiJ
 taHmbkl5bDfaAZg==
X-Received: by 2002:a17:902:d484:b0:2f5:63ca:fd98 with SMTP id
 d9443c01a7336-2f772266cd0mr2456795ad.65.1797900947421; 
 Mon, 21 Dec 2026 16:55:47 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:46 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 46/91] target/riscv/tcg/csr: filter bits when r/w HVIP(H)
Date: Tue, 22 Dec 2026 10:50:37 +1000
Message-ID: <20261222005122.284896-47-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x62a.google.com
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

rmw_hvip64() is not filtering out the bits from mip/sip, hosted in the
'alias_mask' variable, when dealing with HVIP.  The bug is rather
straightforward.  Given:

uint64_t alias_mask = (env->hideleg | ~env->hvien) | VS_MODE_INTERRUPTS;

when env->hvien is 0, alias_mask will be a full 1s mask.  This mask is
then used to retrieve the mip bits (via rmw_mip64) and then later when
filtering ret_mip.  The end result is that HVIP ends up providing read
access to bits it can't write.  The spec says:

"Bits of hvip that are not writable are read-only zeros."

So we're in a direct and trivial spec violation.

Fixes: 40336d5b1d4c ("target/riscv: Add HS-mode virtual interrupt and IRQ filtering support.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3133
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-4-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c               |  8 ++++++
 tests/tcg/riscv64/system/meson.build |  5 ++++
 tests/tcg/riscv64/test-hvip-read.S   | 41 ++++++++++++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hvip-read.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 0e2ef8530b62..c94ce885945e 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5139,6 +5139,14 @@ static RISCVException rmw_hvip64(CPURISCVState *env, int csrno,
     uint64_t wr_mask_hvip;
     uint64_t wr_mask_mip;
 
+    /*
+     * alias_mask, aka the bits that comes from sip/mip, should be capped
+     * to just VS_MODE_INTERRUPTS when reading/writing HVIP.
+     */
+    if (csrno == CSR_HVIP || csrno == CSR_HVIPH) {
+        alias_mask = VS_MODE_INTERRUPTS;
+    }
+
     /*
      * Both alias and non-alias mask remain same for vsip except:
      *  1- For VS* bits if they are zero in hideleg.
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 6c3de329659f..9754c2a55ae9 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -126,6 +126,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gc'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hvip-read.S': {
+    'cflags': cflags + ['-march=rv64gcv'],
+    'qemu_args': ['-cpu', 'max,smpmpmt=false,pmu-mask=0xfffffff8,smdbltrp=true,ssdbltrp=true', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hvip-read.S b/tests/tcg/riscv64/test-hvip-read.S
new file mode 100644
index 000000000000..20a149292410
--- /dev/null
+++ b/tests/tcg/riscv64/test-hvip-read.S
@@ -0,0 +1,41 @@
+/*
+ * Test if a HVIP read is returning 0 for all bits it can't
+ * write.  Based on Gitlab 3133 testcase.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+	.option norvc
+	.text
+
+	.global _start
+
+_start:
+	li    t0, 2
+	csrs  mip, t0
+	csrr  t1, hvip
+	bnez  t1, _fail
+
+	li    a0, 0
+	j     _exit
+
+_fail:
+	li    a0, 1
+
+/* Exit through the semihosting SYS_EXIT_EXTENDED call with a0 as the code. */
+_exit:
+	la	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	8
+semiargs:
+	.space	16
-- 
2.56.1


