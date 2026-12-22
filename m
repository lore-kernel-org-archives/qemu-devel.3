Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D498606A6AC
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvW1DlBh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC6-0004eM-Ks; Mon, 21 Dec 2026 19:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBv-00049v-Kl
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:24 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBt-0005NY-Kz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:23 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b970c6b56eso95759a91.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901040; x=1798505840; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EG1hOsjn6YiyLJ5f5u9owPjmugNrDcZiqj8PeUVRZnU=;
 b=PvW1DlBhxw96OlNONJoorOloV1i1wWbh97FW2ITxiX1qXtRkzRx8aZzsKhe1cJOX/n
 lruvDGvfCJuxghMQsnwMXatu28+Z+QUSp9NXJnLJSOzxF2wZXalinn/EG9I7hczdIuOZ
 l3KcNbTN2TQsCB/sL1fYKIVqgV/ckKgsBqtY2vwvSDKKUsscR5nwwLRXOVuOn9H/er5Q
 2L4frmWgrZFJU1T0NsQ/wyblfAnXTSyJtRW7rQXDTp10if+5cRSfSuODgAAxeilp222Q
 pSNYOjkG/96tNRgdMAPF15Zno2WN8ZbvuVnt7bAFhuv++T4AfbDdEnh5uuPF4Gqk/vTX
 Xrqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901040; x=1798505840;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EG1hOsjn6YiyLJ5f5u9owPjmugNrDcZiqj8PeUVRZnU=;
 b=i/LSrYTgVYfKXwYiPMg0jbTZOcAiqWstHjmK/2UjI35jrNrgdlZFIG0AjkAjicVIq/
 DJOTRW6JpQJomAIFRhyf+2A/efuDVLQzEbUGokbELIo6QRGMUaIY4YZ90EdKAmoBWzAi
 FGMWBaADnVUZobNzNfkWNNJvbwSxC0zEL6Befwx33ch9/RRY010Ck7SDtBQRs+jAGkYR
 lNttRpWaU5D/rnPp18gNmgFHdly4QxacUOz6BjFwUS5Cl4FmvsM2B+vZZW1FzTVG1vDK
 CIGRxWwTvGALz939ogqcNHz24ddD5VuY+L7xFbGtB1mGgPMpmU7Q1oae+6xHU8j5jbxw
 Coqw==
X-Gm-Message-State: AB4q+uERRt6MF1aMle9HigmNi2p1XZJo4qOoKE0ea/i9aRPZeEyvyO8J
 nRWDrjn/uxkwE5oflr/oPCZP3NY9jeJljVeEdSCNCA10K+PBxdkxaNZKQBkvF+5N
X-Gm-Gg: AZFdTZfY76tdOPnp2rjAmcjY7X7/fLMtk/lvT2BB0xIk/0RyFb6ql4jvBBYNc9Pp/7w
 NjjfLMJsk9EaZ+//cEyXdOWF329ASOgZ+PoEWiu6zuMh33ck63S8keMz502T7qELIYPR3UmJ4Q1
 vQ/T/zz9mpIIT5/IL/ZKmfcnT+L8h5RraBYmCdCMRYOqU6YYMbAfPvKBWaz1m40jWkeyslzuhrq
 XBMLf5bgymamdHWDH/1sfWKCZ07/djb96gMpKpbJqvnEgeeNL9EomCvCwUdSTsNQT5oigHnNyKu
 8MhopMkidjf4q6BipC9q3lEwD7rr02rPBuFCyzMMKbDZh+s2RMru07bgnf57t1gTtOV6hu7/cST
 05WjPHMSL9/4TpBSoETyXR78HUqv/TtCd08GQFtCHNB4tveyywkbMly8yhULRVaWwfHAN3oEEkE
 7n2RsKU/ngu8BnJ1ZAQ/ZcZK4hyyTR5n1QbpdOAV1jK7H/RfN5xPygjYdjAmvpVdBK4UjRZIjyv
 Il8lwZqMh2TwBP/K0AKFBW90XndPpsx0JHc0/F4l9eDK0dHEeNLoRonfcMyUgmy4oZebAiFb8B3
 xqCUsFCOclono9Z6T52FLWj0xvHD7pRgyiTwx5OjdBRubkfqLqj+GtTHiSYIB5LEzL18
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id
 98e67ed59e1d1-3bbbb6bdc45mr344629a91.51.1797901040103; 
 Mon, 21 Dec 2026 16:57:20 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:19 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 80/91] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Tue, 22 Dec 2026 10:51:11 +1000
Message-ID: <20261222005122.284896-81-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x102e.google.com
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

We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
Filter them out right at the start of the function to avoid using these
bits in the address calculation algorithm later on.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-5-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/pmp.c                    | 15 +++++
 tests/tcg/riscv64/system/meson.build      |  5 ++
 tests/tcg/riscv64/test-pmpaddr-reserved.S | 72 +++++++++++++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index cdcdea64d8dd..79332e5503b1 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -603,6 +603,21 @@ void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
     bool is_next_cfg_tor = false;
     uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
 
+     /*
+      * For RV64, bits 54-63 of the address registers
+      * PMPAADDR(0-63) is a WARL zero field (priv spec,
+      * section "Physical Memory Protection CSRs").
+      *
+      * Similar to what we're doing in pmpaddr_csr_read() we need to
+      * check for TARGET_RISCV64 to avoid compiler warnings with
+      * the target_ulong 'val' being a 32 bit variable.
+      */
+#ifdef TARGET_RISCV64
+    if (riscv_cpu_mxl(env) == MXL_RV64) {
+        val &= PMPADDR_RV64_RWMASK;
+    }
+#endif
+
     if (addr_index < pmp_regions) {
         if (env->pmp_state.pmp[addr_index].addr_reg == val) {
             /* no change */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 44b6994281f8..3eec2cc6d0d9 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -186,6 +186,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-pmpaddr-reserved.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S b/tests/tcg/riscv64/test-pmpaddr-reserved.S
new file mode 100644
index 000000000000..d71ec95f4da4
--- /dev/null
+++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
@@ -0,0 +1,72 @@
+/*
+ * Test if reserved pmpaddr bits are zero on read and write.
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
+	la	x8, dpage
+
+        /* A=TOR, RWX */
+	li	t0, 0x0f
+	csrw	pmpcfg0, t0
+	srli	x9, x8, 2
+
+	/* Reserved bits [63:54].  */
+	li	t0, 0xffc0000000000000
+	or	x9, x9, t0
+	csrw	pmpaddr0, x9
+
+	csrr	t1, pmpaddr0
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
+	.p2align 12
+dpage:
+	.fill 4096, 1, 0x5a
-- 
2.56.1


