Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA320606A697
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLqEb2Op
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBC-0001lv-H2; Mon, 21 Dec 2026 19:56:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAZ-0006Mg-3K
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:59 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAW-0002x0-PP
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:58 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so2267685ad.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900955; x=1798505755; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=25SBGiW2kzcOn32BDp2cIRPebS9FHTngsxOrw5trp/8=;
 b=mLqEb2OpQqlI2PEleoQgzzC9Qd9uksGN+7HAGbV/xECKZl7sEFO+cU7O/j3DMi+IaM
 GeV/dI/+x8K9L0CM6xAPdRvTn16vmgKVzlPZVM62GZQLk3JHMAvYgM4TfF9xYV3NyLTd
 1uT/p7clfA6pkU5chLeoYNWh6jzM3xIML+wDAhNjWWaU0lbchB1PMcjPDoeTbhPc6LZ9
 TKLPzvJhXMGr9ONqSKhUwbayRcJl5P5p9gRaOivBAvu4XR0+rn0iRfakGgo12m6rXwwv
 AzAjaUGeX/XdDrBTWVODdm3qTvIL5bHMvnvRY6b4sAetWC0dBAAweO8DfYEtLjwJoDrK
 zJnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900955; x=1798505755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=25SBGiW2kzcOn32BDp2cIRPebS9FHTngsxOrw5trp/8=;
 b=NZ/K0a1sGywX5+sVHenANj5G5PP6VMb3JivLiEGiyLxhJWseNvN0boaouQHgLq4CHK
 0+DHZhuqA3D7qSs9BJPswYihCK79XeFMlszDscNcPxWh7krzcn6FJaojlp7C0h7uVXJ+
 csHvHUQzHxG6lM7WiYvBR7HZYuJqfaJmTWsI9DrrhRjQ+c3sIlwtKQXLjdPN5yUewuOA
 +/+qIfE4h7QUOnHtoFgswSRbuurxNfz/CJy+CBG/uVA/fA/3J0DJ3NyrG8KRQ+G/iamV
 HGGh08MVo+jsBfyptlf9jkkqq73PkkSSH0c00G+wcMyeWPkgpUhRa9utS5zs/+QaFdxU
 4HZA==
X-Gm-Message-State: AB4q+uHwGpkUr4GmejwVte8oHf0EyP+Us2iSGObgNg/PFIbRkJu07S0+
 W5GWzX13SR896fPK0nocVV32Y/+H2t127afCB1CimmWgyHBoJYu3L3fBpZpbYZoB
X-Gm-Gg: AZFdTZeJxC3+e09elFLmyCBVTncz19pmpMZdeMJQpt19QMWlp11ovaWmU4mgc2rJ31w
 zXeEJ8PTNQH2kqqefUd7VI9c2G0anmi9F1QtnA+icVB6bfjz5gqNUbIsQWZZ7P2t9JaEItnHSCU
 qex4iHqURlXMWH8BQK3zZGeIpB9/+iwRxsLXbnTqKs+WkEUaPu0bXXMSkk6B6EtND2Psk4cWTJG
 FKboGciHcJAX5qSKs+PuzvIu8c8QuUZvSyVoLu/UTwHxatWVJQM+56jOJMFrFDclg3NSuEOy25Z
 Liu/HpiJUcI3P97j/oloMZZADirL3jWJsjOecQ+M5nnkY0TnXDYYxqfljOWWxRNfce1lS2O57sz
 I1k3Z3lCWkLWOg9AAtli44WIQjS2wjgGq4Bcz2tw0d+jo1tpl+WXhnrCGJssQDsTszGk4z6QcKr
 18gox/MKnLaTQvAkA62GeZiDsBDK9b1HTlQRTYuVlHGCxfL1SFOtGtiM5aFoSTvBeXLxM0pt17u
 Nn7B7YHdXTunwkapkG63+UnbPpaG51uncSRtLapK6sFEt1/39tCaQxgc78Ddd3qRipXIlVf/ZsK
 pCHHZWQwaCEJ1FUZU53UlMK6CHtv22tZBE9E4ZhEvIIxAKd9eB1HGSxLDouSvZDryyat
X-Received: by 2002:a17:90b:5101:b0:3ac:ffb8:1809 with SMTP id
 98e67ed59e1d1-3bbbb7d3e49mr334595a91.39.1797900955060; 
 Mon, 21 Dec 2026 16:55:55 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:54 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 49/91] target/riscv: allow hvip.VSTIP writes when
 (m|h)envcfg.STCE is set
Date: Tue, 22 Dec 2026 10:50:40 +1000
Message-ID: <20261222005122.284896-50-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x62f.google.com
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

Priv spec says in the hvip section: "Bits VSEIP, VSTIP, and VSSIP of
hvip are writable.".  There's no reservation about hvip.VSTIP being
writable, i.e. this should be the case at all times.

The issue lies in rmw_mip64().  The function, used by multiple CSRs, is
filtering out VSTIP based on the STCE bits being set.

Make an exception for hvip.VSTIP.

Fixes: 3cb2edae7401 ("target/riscv: Fix VSTIP bit in sstc extension.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4593
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-7-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c               |  8 +++-
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-hvip-vstip.S  | 65 ++++++++++++++++++++++++++++
 3 files changed, 76 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hvip-vstip.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 6989393bac90..a715f48e0132 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4041,8 +4041,12 @@ static RISCVException rmw_mip64(CPURISCVState *env, int csrno,
         /* STIP is not writable when menvcfg.STCE is enabled. */
         mask = mask & ~MIP_STIP;
 
-        /* VSTIP is not writable when both [mh]envcfg.STCE are enabled. */
-        if (get_field(env->henvcfg, HENVCFG_STCE)) {
+        /*
+         * VSTIP is not writable when both [mh]envcfg.STCE are enabled.
+         * Note: VSTIP is writable via CSR_HVIP at all times.
+         */
+        if (csrno != CSR_HVIP
+            && get_field(env->henvcfg, HENVCFG_STCE)) {
             mask = mask & ~MIP_VSTIP;
         }
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9684628014e3..87a26389ee17 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -141,6 +141,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hvip-vstip.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hvip-vstip.S b/tests/tcg/riscv64/test-hvip-vstip.S
new file mode 100644
index 000000000000..f89e3e32b548
--- /dev/null
+++ b/tests/tcg/riscv64/test-hvip-vstip.S
@@ -0,0 +1,65 @@
+/*
+ * Test if hvip.VSTIP is writable with menvcfg.STCE and
+ * henvcfg.STCE set.  See Gitlab 4593 for more info.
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
+	/* Enable menvcfg.STCE and henvcfg.STCE (bit 63).  */
+	li	t0, 1
+	slli	t0, t0, 63
+	csrs	menvcfg, t0
+	csrs	henvcfg, t0
+
+	/*
+	 * write hvip.VSTIP, read hvip again and verify that
+	 * VSTIP was indeed written.
+	 */
+	csrr	t0, hvip
+	li	t1, 1
+	slli	t1, t1, 6 # bit 6: VSTIP
+	or	t0, t0, t1
+	csrw	hvip, t0
+
+	csrr	t1, hvip
+	bne	t0, t1, _fail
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
+	.balign	16
+semiargs:
+	.space	16
-- 
2.56.1


