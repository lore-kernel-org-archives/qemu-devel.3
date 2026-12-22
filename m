Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB0C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mypm4jyB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBF-00023X-1e; Mon, 21 Dec 2026 19:56:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAh-0007C8-0O
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:07 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAe-0003oN-FB
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:06 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so102075a12.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900963; x=1798505763; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QXg3t+2V4WTgg6V+xEDqj9j5HnRZMVZ4r+5nRru3cxI=;
 b=mypm4jyB7CWPvgc77F9LIoFmZT/UZAx5aiJiRaORSa5OAv1GueihRVTIjZ6cyv/QxJ
 vU4DaCoCJmaXBlnWKY8KyicfAzQn5TArrQuI3CmQCeVIaOnH0uSEUlpILvsaCIVw7WLj
 iAZC9TTatpwlxTWJp91TCMIpJOPJ/lvD4FPjsn7cWsbup7/vZhlESydVfgwbEK48njkx
 9uG1iQvIKnaQuZ9j9CBXXliNshbpNaBGuYZIQ2moU9fS0ObbboARae4zgW8xrmAhqk4A
 ADc6Q9fHvtmfjulFlBRe7AqkNoLY+OIjQwU7VkG5R4GT0EN8LC345t6p5tdWM0zFSbB1
 kTWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900963; x=1798505763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QXg3t+2V4WTgg6V+xEDqj9j5HnRZMVZ4r+5nRru3cxI=;
 b=I20sNtgTpWAIEPhqY4mLBxbADqg+XcGcdKuc3Wc2LRKBKkxPLqBO0+wwrCZ8cKQjht
 y8ViROu/MYR2uG3zWs09ki402wLtaPVU1sYT/y404tIP1rzYWkSfGAH8s+ZvwkFNPWiW
 6vXSOAIFIuL41AVSUvtFfAVKWiml//h+TnfW9lZ+GLhhdow0CyGv1JG6yVwfLcg5hofB
 QHC5jdfyj+Vshuzbspapn2crlN8kk3Y2JzDgOA8nmZO51KLswXgXhbUlKQASV0FAmpmC
 RAMGZ/uisgtD2niIl/K7efJ6Xyq9iTl0tjgA/R0pqPnl+svKXuy79xKf8iTnBqXQpVoI
 JSxg==
X-Gm-Message-State: AB4q+uGO1ht/tl6oWQW+aLX5f4L887ltMq8fz7T0GDtUzaW48zyYu3Z0
 hlATtIFlsu0VT9lNNhzulAPmMEipcYoDEavmfO4By/v0Rj4QX9UFTSHAjpC4+jvQ
X-Gm-Gg: AZFdTZe60SM9NMMpybPVCH5kFFsmLmmEbQc4UMnj4hzl56+/Gx0RUXVR1fiZ4RmMmUY
 iqapRQg9bnaPojAMEJJzl6FDoTzHemWNfXyHr3/35UUZffPYkH6Yjg2PQmctIhOf5TxtQrn47cr
 aj8qU+OZNcOE8uNFgm/6CRDu97ZrwuHoGeCfCrbWJx8YnuSxlqieew+XuXCONzhpQs9RqDnz91p
 6puon4hPImyEbsKAinGDJ2pB6c6/2zqygF/1DRp9v6zAYmdF56etGPL3in6dj4HnDl3tDY/KTWO
 GFTGyDJtGSW4W4/HlPL4pj3bgfXQQmiFbzMyKGz0zKTdan25chd4WqluRJPVjkzeY2Y4F4+lPmS
 ZaCURsTxtuHX6dscl4ljazbiJBP6dAaY7Xz+hAAh0M3NHLfRAADmVAcYA3toBC6l4Q9tTgnYo29
 ASETjdPAMGyNZ76u3Pj+RGr/9pCfv9czM1rghFC6X21+EfTYePt+wPMfaAxblRuDrj7ucjWag1Z
 dIWDhjlAUXZgZfnbpRjs3kKV1nWa2WPZGG8+aMiQ+X/kFWOqOV4/6aLXZiHY1ZffWyPYOpn97oX
 yxAKlfXt3wPnkTCxZkwlSYw1zXxkc6RmSzf0sDIcF8puJ45qmk1B4kzVOix2djfIkwcadJkh9zq
 JurLn4mrkEi24dw==
X-Received: by 2002:a17:90b:530c:b0:3bb:98cc:b823 with SMTP id
 98e67ed59e1d1-3bbbb5bf94bmr382716a91.38.1797900962829; 
 Mon, 21 Dec 2026 16:56:02 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:02 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 52/91] target/riscv: sanitize mnstatus.MNPP field
Date: Tue, 22 Dec 2026 10:50:43 +1000
Message-ID: <20261222005122.284896-53-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x52b.google.com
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

We need to handle mnstatus.MNPP the same way we already do with
mstatus.MPP - do not allow the reserved value 10b to be written.

Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4826
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-10-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                        | 11 +++
 tests/tcg/riscv64/system/meson.build          |  5 ++
 tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S | 75 +++++++++++++++++++
 3 files changed, 91 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 83eb44a5909f..ab278a97bc6a 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2024,6 +2024,10 @@ static target_ulong legalize_xatp(CPURISCVState *env, target_ulong old_xatp,
     return old_xatp;
 }
 
+/*
+ * This function is also used to legalize mnstatus.MNPP since both
+ * fields are located in 0x1800 and uses the same encoding.
+ */
 static target_ulong legalize_mpp(CPURISCVState *env, target_ulong old_mpp,
                                  target_ulong val)
 {
@@ -5891,6 +5895,13 @@ static RISCVException write_mnstatus(CPURISCVState *env, int csrno,
 {
     target_ulong mask = (MNSTATUS_NMIE | MNSTATUS_MNPP);
 
+    /*
+     * MNPP uses the same encoding as mstatus.MPP, ergo we need to
+     * 'legalize' it the same way.  Since they map to the same bit
+     * field (0x1800) we'll just the same helper.
+     */
+    val = legalize_mpp(env, get_field(env->mnstatus, MNSTATUS_MNPP), val);
+
     if (riscv_has_ext(env, RVH)) {
         /* Flush tlb on mnstatus fields that affect VM. */
         if ((val ^ env->mnstatus) & MNSTATUS_MNPV) {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index be9d892a95d5..9cd62c27e983 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -156,6 +156,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mstatus-mnstatus-mpp.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max,smpmpmt=false,smdbltrp=true,ssdbltrp=true,smrnmi=true', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S b/tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S
new file mode 100644
index 000000000000..b3a734ccf3f9
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S
@@ -0,0 +1,75 @@
+/*
+ * Test if mstatus.MPP and mnstatus.MNPP will write reserved values.
+ * See Gitlab 4826 for more info.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define CSR_MNSTATUS 0x744
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Set mstatus.MPP [12:11] and mnstatus.MNPP to 11b  */
+	li	t0, 0b11
+	slli	t0, t0, 11
+	csrs	mstatus, t0
+	csrs	CSR_MNSTATUS, t0
+
+	/* Set mstatus.MPP to reserved value 10b by clearing bit 11. */
+	li	t1, 1
+	slli	t1, t1, 11
+	csrs	mstatus, t1
+
+	/* mstatus.MPP must be equal to 11b (ignoring the last write).  */
+	csrr	s0, mstatus
+	srli	s0, s0, 11
+	li	t2, 3
+	and	s0, s0, t2
+	bne	s0, t2, _fail
+
+	/* Set mnstatus.MNPP to reserved value 10b by clearing bit 11. */
+	csrs	CSR_MNSTATUS, t1
+
+	/* mnstatus.MNPP must be equal to 11b (ignoring the last write).  */
+	csrr	s0, CSR_MNSTATUS
+	srli	s0, s0, 11
+	and	s0, s0, t2
+	bne	s0, t2, _fail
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


