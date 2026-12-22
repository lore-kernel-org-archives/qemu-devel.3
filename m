Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580CE606A685
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFXHgkvK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCL-00063W-W1; Mon, 21 Dec 2026 19:57:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCK-0005uD-69
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:48 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCI-0000GW-48
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:47 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f71330bc20so3081565ad.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901064; x=1798505864; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HtTcNP1DZYPwdodwUoySCbGJFN8FMTP8yJL6mqNlWKM=;
 b=MFXHgkvKuew5s0j1kPLNS2aymnNMv+N4krpbB0rIZYxrflt08Mwy0Dk/tHxtDXj1Zu
 O1W/yb4+1h27+xd8Qrbtd9krchALmVx8Yx3y3VMZXfp3wMsre3FdMK248cNfhwz4dI1w
 m0Pqv0Z0ACkkCoBk03Bf8JY7WporL3HJ/tQjFYYQM1XwhduwCRB8XOs/nGE73fv0Oo4b
 uIXr0S+0d4iiKRsymZqrvWxJ1Qney2DwiBiuviro2fO/b7FBWZdSsc6kxvg1sQGjWfm9
 SEqXA8LmJ0Q50WCqA4DRxXFwwWACcTghL3li2iF9+2UXYDVX7r1F59KMk9sR9BgyYD0/
 M+4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901064; x=1798505864;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HtTcNP1DZYPwdodwUoySCbGJFN8FMTP8yJL6mqNlWKM=;
 b=kBmrpHYfjkcI3BtEgGgEYkLOurOaV3ve9HG8PTbTsRO2sMtpM1SuTTLNsl+IGa+QHl
 3kA2yi2vPfnRl3QHbpbE7hyASwJNrRTIOd5XsX8zH+oWLosTUXi8oBkVGTylC3puwbEx
 ks8yuUoHMr1Z5TX+t7dAnmDn1tS0K1UNcN6d2s54YumXSnGDoWQOFSDDXm2Oj/smaJAJ
 PWF310zhGgLvA9/+ndC7LVkNLEUhEYH7bw05fFCpqlTigbuvBaEfioym0pEOtThDffzC
 BrC9x52MYK+c8hSkq7DqMX8evFGCR6rfJOBnAlbFWss77T/3PI2MCHoUYMj8llXeCM2K
 fQFA==
X-Gm-Message-State: AB4q+uEhjhSR8fwUNo0zF6rXEJV/mr6U3hUqGBpKlVO69/Ua8jj6MRbm
 ajtOTUY+1MePI5W8y+VRGDy4hh4B9ry1LCmNa8fhCYn4q+ftGUUoU6EXdUQDXV41
X-Gm-Gg: AZFdTZcQ6Syd1zcT+T6uC+DVeoO2DNVkcMu1xo1uPADqiNd8rM9L4Md/zb+AgLkt6jo
 Qzj0SWT+GApeNgrOggu0T9EmwayA/t4J4bsi800eRrV7yiB2pNdeSll9aqh/N4WWOuXggO0UXWg
 X85jhfQ0T9NV4fK3wx8JpZplzQqQktCmqNNri0j0CXiW6Ks2ter0gFYmJKpJ8jFX+G6KvbTmt07
 4384/sCh+7ZzLDk/aBzsZNqZZqQrSW46YhQ1AmsvxDE6Q0DH7mbzM1Au3krlIRj6XJqXAqB5PaI
 oFLl4YdifuvUhaDHVCbR/CpD76qnYE57/Utbo3Xyv8jzUGMDjCZKQFEYXGTkSv5zMB4FoYjPhkr
 On/qVxsIQg2lo65oJ5Ot3dEulrqLGfpaEaxEupXWqTh2br/T7mKC4cKjyRxeggbP0IR+iu5lGZP
 4H58NSg69oWWZHcrPLPw0Mr4WqtVZPLVSatNLGIvCL1YS/5RfR/3CIEV8CLZQ3dKB7AbIV4HsGi
 akExUwkyxcv1M3K0oga+Q+nQfHiP/sIBOyw1j+TUEoFTNk0VbS2LfprSIvA7AMtF9OZ7NXqflmg
 YiaukENW2vmi0S5bnRX4tv9/M/610OQF5e9RGSjvLm509U7OyidNlfagcRu0G8uB6nCD
X-Received: by 2002:a17:90b:5786:b0:3b3:ff66:4097 with SMTP id
 98e67ed59e1d1-3bbbb5c12a5mr514367a91.26.1797901064297; 
 Mon, 21 Dec 2026 16:57:44 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:43 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 89/91] tests/tcg/riscv64: Add a sc.w and lr.w test case
Date: Tue, 22 Dec 2026 10:51:20 +1000
Message-ID: <20261222005122.284896-90-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

This adds a test case to ensure sc.w and lr.w generate the correct
faults.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216052759.902340-3-alistair.francis@wdc.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 tests/tcg/riscv64/system/meson.build |  5 ++
 tests/tcg/riscv64/test-sc-w-traps.S  | 80 ++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S

diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 00f7aa486ce5..f3e3a90e1fa1 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -226,6 +226,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gc_zicsr_zfhmin'],
     'qemu_args': ['-cpu', 'rv64,v=true,zfa=true,zvfh=true,zfh=false', qemu_args],
   },
+
+  'test-sc-w-traps.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-sc-w-traps.S b/tests/tcg/riscv64/test-sc-w-traps.S
new file mode 100644
index 000000000000..53816b83ce9b
--- /dev/null
+++ b/tests/tcg/riscv64/test-sc-w-traps.S
@@ -0,0 +1,80 @@
+/*
+ * Test that lr.w and sc.w correctly generate faults.
+ * Derived from Gitlab 4100.
+ *
+ * Copyright (c) 2026 Western Digital
+ * Author:  Alistair Francis <alistair.francis@wdc.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap_load_fault
+	csrw	mtvec, t0
+
+	li	x8, 0x100
+	li	x15, 0xADDEDCAB
+	li	x14, 0xBAD
+
+	lr.w	x14, (x8)       # should raise load access fault
+
+_fail_load:
+	li	a0, 1
+	j	_exit
+
+	addi	x6, x0, -1107
+
+	lla	t0, trap_store_fault
+	csrw	mtvec, t0
+
+	sc.w	x6, x15, (x8)   # should raise store/AMO access fault
+
+_fail_store:
+	li	a0, 1
+	j	_exit
+
+trap_load_fault:
+	csrr	t0, mcause
+	li	t1, 5		/* Load access fault. */
+	bne	t0, t1, trap_fail
+
+	/* Skip next two instructions in _fail_load */
+	csrr	t0, mepc
+	addi	t0, t0, 12
+	csrw	mepc, t0
+	mret
+
+trap_store_fault:
+	csrr	t0, mcause
+	li	t1, 7		/* Store/AMO access fault. */
+	bne	t0, t1, trap_fail
+
+	li	a0, 0
+	j	_exit
+
+trap_fail:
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


