Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A586606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mipQWh/C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboa-0006nz-61; Tue, 15 Dec 2026 18:20:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboW-0006if-32
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:08 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboS-00062I-2n
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:07 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67c24619b19so1327682d50.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376803; x=1797981603; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SypixJPPdihyEw12pYjfN6O/utgk/xyATT6hUhPZX6g=;
 b=mipQWh/Cd9G7VQmVHz2yKME0SwyuClBQLcTxLVjH9FmIo3ci5ySzT3o0mLhiIjE5r5
 7CmelSNnKY/uMvkwQ8o+AbmlSevZbw7uNK/ES5SG5nuEOiZfWpXI5Hy2OYmg/VvDXwmW
 /djXJ8lI8tG4h0oo6g313QAev1bOCktgycy9eSdKaK90NQ8gi2fk+eAVhn9P+bdYyHGS
 cFl1xYCvSVm9RRmvhApFdok0Q/p2oHl25I7Zn59f9uOUN16Lm77Gq2Qp0S4YgxAg5eRk
 YTZWMLVfq0JhnWgIzgONG4DngEaSQqbHQDfegtTkMSPsebxZusYWRffnOjrxeXgsen1k
 xZ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376803; x=1797981603;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SypixJPPdihyEw12pYjfN6O/utgk/xyATT6hUhPZX6g=;
 b=SvTS77cZ8+MAttfT4Dc48TufKDHvdNpgFNSVrJMqqdKC2hi+hzzBrpw8UjGTxbn7qT
 vztleC1K64EvPq4cEKo57X1PiyIfFl816FeDxuab3LgNA/tdTvOc6cE/otpljd75ioJh
 JbDEJDZNOXMeZRRyaUoPW4eJLeuK2Krq4FmaXogmz/0Z5uZiZ2ExxMtEkiWGX1XCvLmM
 +fbzWx6C5rDA+uhKuSyuT5XEulK23FNLl7q/8MIkGdvl0uTeyRSZU4av9c1bnNOE1J/Z
 opvQLSJJKiTLH9VCqq237l8ReoCpEvIt2JhIXdrZ6/16nAHYUH9WT/WOhfChnH6Ib6WW
 6CaQ==
X-Gm-Message-State: AB4q+uEpvrXjLwF4c0B4QhvvU5js1P0o76xShJXVEsdmvWUPYln3rrLv
 PWm5oA/Bd0TubSdCDkiIGmVHhdZDxvh+DMTuyeFIODcturn6w9eOAFQTFQfGu8R0ZqrfzA==
X-Gm-Gg: AZFdTZf9kx8N5pqspuP/3D9vRwCI6eHAcvJ6PBHzwqlSndvIAB88I8FCJhaqV18H4JS
 Ut6gPJdbm3BoPQRtKjKbx2nEFmtkYkw+tITRzWEc6jA+O9IgV0ma8P+SY13tkkS53xsyeKRCiKJ
 BwpJ1uv4x11lz8jD0ztn5PmNqcGPa1s2YCn+g7LCI+8xlf0SkflNbhiyIiycjvjVDUDlzuWmuwE
 cHSJSKepc1Vzv0w55B1JDEscByT77+oJJ2nM2/hTiIiBbOvyg563B7uWVBDovQQzlXyPtin1437
 H0uo17zrTq5k74ExLsQnJt6+wDIqgTWuGYE1TrQXD91Q9rjZ9k8qpyPFpT7+UbP16LfCSpaZGwo
 Cv7cCJugOvgBJDP+QDhMpNNQ16EDQDd2Ouvo2N8O4v+E+l/ZttFGJrShT6hOzVmaGnQ2k/YAGn8
 HslvB3gTVOlI7R0hzIOdW6+j0gBwFWk4Dk6dXh7fiUoNZu2Y43bEjzE+cA8L09YTLYIiio5qc9i
 bmHiFxFRsiaeHKz68s19jJdxWLEBK9zgs+SM0a3i3G3g3f2xp9bMp5/JkC4ssxDdYeAxW6SHGpl
 XebKZqXyg3d3ZIxbU9BGLLo606vXAiMz30oOfTsQcXeffr3xAbBKA0jqlO1EcCFTfalSmKbXknR
 Mgtnlr8oM74mcpQfnL5D/L4QZlh3U9YhmMM2G6D2POiBwYj7C5S62Kxkkm7YbXzQ=
X-Received: by 2002:a05:690e:484c:b0:680:48ac:6a73 with SMTP id
 956f58d0204a3-680a445c0ccmr169473d50.26.1797376802455; 
 Tue, 15 Dec 2026 15:20:02 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8462cf4sm16248757b3.26.2026.12.15.15.20.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:01 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:19:58 -0500
Subject: [PATCH v7 02/11] target/alpha: Report integer overflow as invalid
 in linux-user
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-2-9724d5f78f6c@gmail.com>
References: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
In-Reply-To: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=27018; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=YBGf7DfRbBpOmB/lLNHprE8YYc0mPhdE1LkV/oN8X/0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8t+mf9k9vb7W2znH93y6Jnwi/Cdc67+jAvc1M/8I
 baK4//Gyo6PLAxiXAwzxRRZ4tYrssxq27HU57T0L5g5rEwgQ6RFGhiAgIWBLzcxr9RIx0jPVNtQ
 zxDI0DGKh8jpMWhkFheXphbpphUUOeTllySWZObnFevlF6TmFaQX6KVlppVkZOQXFacCjdDLSy0
 xdXV0MzI0MLF0tDBzsnA0NXF2djJ0cnN0dHZ1MrI0NzFwtnQ0cbU0Z+DiFIC5JvE8w3/vh3zveu
 dumhfxRd215ZyoUErNrdc5q5Z1sNwS+q/Gsugewy+mabK7LvdOTQxQyeJ/bZAvwCAvJGEb9EXv6
 ow79qYfhTgB
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb12b.google.com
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

A CVTTQ whose result overflows sets IOV and INE in the FPCR. With /V
the IOV traps, and with /S the kernel completes the instruction in
software. Its emulation reports the overflow as an invalid operation,
so on hardware the program sees FE_INVALID. For example, (int64_t)0x1p63
compiled with gcc -mieee is a CVTTQ/SVC and raises FE_INVALID.

linux-user stands in for the kernel here, but it records the IOV
unchanged. glibc maps that to no FE_* flag, so the program sees no
exception.

When an IOV traps for software completion in linux-user, report INV as
the kernel does. Since Linux v7.3 the kernel also drops the INE that
the hardware recorded alongside the IOV, because its emulation does not
raise it (commit bcfe3187412e, "alpha: don't leak hardware-fabricated
FP exception bits to user space"), so drop it too. The IOV itself stays
in the FPCR, as it does on hardware. CVTQL/SV takes the same path, and
the kernel reports its overflow as invalid too; on the ES47 it reads
back IOV and INV, as it now does under qemu. System mode is unchanged,
since there the guest kernel does the completion.

Update the float_convd and float_convs reference files, whose
out-of-range integer conversions now report INVALID. Both files now
match the output of the same binaries on an AlphaServer ES47 (EV7)
running Linux 7.4-rc1.

tests/tcg/alpha/test-cvttq expected IOV and INE for an overflowing
CVTTQ/SVIC, the bits the hardware records before the trap. On the
ES47 the program reads back IOV and INV, which is what it gets now.
Update its expectations.

Acked-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/fpu_helper.c       |  11 ++
 tests/tcg/alpha/float_convd.ref | 256 ++++++++++++++++++++--------------------
 tests/tcg/alpha/float_convs.ref | 160 ++++++++++++-------------
 tests/tcg/alpha/test-cvttq.c    |   6 +-
 4 files changed, 222 insertions(+), 211 deletions(-)

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index a7bff29647..2616a9a569 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -88,6 +88,17 @@ void HELPER(fp_exc_raise_s)(CPUAlphaState *env, uint32_t ignore, uint32_t regno)
 {
     uint32_t exc = env->error_code;
 
+#ifdef CONFIG_USER_ONLY
+    /*
+     * An integer overflow that is not ignored traps for software
+     * completion. The kernel's emulation reports it as invalid and
+     * drops the inexact that the hardware recorded with it.
+     */
+    if (exc & ~ignore & FPCR_IOV) {
+        exc = (exc & ~FPCR_INE) | FPCR_INV;
+    }
+#endif
+
     /* The qualifiers suppress traps, not the recording of exceptions. */
     env->fpcr |= exc;
     exc &= ~ignore;
diff --git a/tests/tcg/alpha/float_convd.ref b/tests/tcg/alpha/float_convd.ref
index 1791d27c6d..f69bbf5971 100644
--- a/tests/tcg/alpha/float_convd.ref
+++ b/tests/tcg/alpha/float_convd.ref
@@ -19,34 +19,34 @@ from double: f64(-inf:0x00fff0000000000000)
   to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffffffffff0000000p+1023:0x00ffefffffffffffff)
   to single: f32(-inf:0xff800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.1874b135ff6540000000p+103:0x00c661874b135ff654)
   to single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 5575456338684674048 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 5575456338684674048 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 5575456338684674048 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 5575456338684674048 (INVALID)
 from double: f64(-0x1.c0bab523323b90000000p+99:0x00c62c0bab523323b9)
   to single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 7936327705845301248 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 7936327705845301248 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 7936327705845301248 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 7936327705845301248 (INVALID)
 from double: f64(-0x1.00000000000000000000p+1:0x00c000000000000000)
   to single: f32(-0x1.00000000000000000000p+1:0xc0000000) (OK)
    to int32: -2 (OK)
@@ -205,22 +205,22 @@ from double: f64(0x1.fffffffc000000000000p+30:0x0041dfffffffc00000)
   to uint64: 2147483647 (OK)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffffffffff0000000p+1023:0x007fefffffffffffff)
   to single: f32(inf:0x7f800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(inf:0x007ff0000000000000)
   to single: f32(inf:0x7f800000) (OK)
    to int32: 0 (INVALID)
@@ -266,34 +266,34 @@ from double: f64(-inf:0x00fff0000000000000)
   to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffffffffff0000000p+1023:0x00ffefffffffffffff)
   to single: f32(-inf:0xff800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.1874b135ff6540000000p+103:0x00c661874b135ff654)
   to single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 5575456338684674048 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 5575456338684674048 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 5575456338684674048 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 5575456338684674048 (INVALID)
 from double: f64(-0x1.c0bab523323b90000000p+99:0x00c62c0bab523323b9)
   to single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 7936327705845301248 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 7936327705845301248 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 7936327705845301248 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 7936327705845301248 (INVALID)
 from double: f64(-0x1.00000000000000000000p+1:0x00c000000000000000)
   to single: f32(-0x1.00000000000000000000p+1:0xc0000000) (OK)
    to int32: -2 (OK)
@@ -452,22 +452,22 @@ from double: f64(0x1.fffffffc000000000000p+30:0x0041dfffffffc00000)
   to uint64: 2147483647 (OK)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffffffffff0000000p+1023:0x007fefffffffffffff)
   to single: f32(inf:0x7f800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(inf:0x007ff0000000000000)
   to single: f32(inf:0x7f800000) (OK)
    to int32: 0 (INVALID)
@@ -513,34 +513,34 @@ from double: f64(-inf:0x00fff0000000000000)
   to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffffffffff0000000p+1023:0x00ffefffffffffffff)
   to single: f32(-inf:0xff800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.1874b135ff6540000000p+103:0x00c661874b135ff654)
   to single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 5575456338684674048 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 5575456338684674048 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 5575456338684674048 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 5575456338684674048 (INVALID)
 from double: f64(-0x1.c0bab523323b90000000p+99:0x00c62c0bab523323b9)
   to single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 7936327705845301248 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 7936327705845301248 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 7936327705845301248 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 7936327705845301248 (INVALID)
 from double: f64(-0x1.00000000000000000000p+1:0x00c000000000000000)
   to single: f32(-0x1.00000000000000000000p+1:0xc0000000) (OK)
    to int32: -2 (OK)
@@ -699,22 +699,22 @@ from double: f64(0x1.fffffffc000000000000p+30:0x0041dfffffffc00000)
   to uint64: 2147483647 (OK)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffffffffff0000000p+1023:0x007fefffffffffffff)
   to single: f32(inf:0x7f800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(inf:0x007ff0000000000000)
   to single: f32(inf:0x7f800000) (OK)
    to int32: 0 (INVALID)
@@ -760,34 +760,34 @@ from double: f64(-inf:0x00fff0000000000000)
   to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffffffffff0000000p+1023:0x00ffefffffffffffff)
   to single: f32(-inf:0xff800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000)
   to single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(-0x1.1874b135ff6540000000p+103:0x00c661874b135ff654)
   to single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 5575456338684674048 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 5575456338684674048 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 5575456338684674048 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 5575456338684674048 (INVALID)
 from double: f64(-0x1.c0bab523323b90000000p+99:0x00c62c0bab523323b9)
   to single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b) (INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 7936327705845301248 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 7936327705845301248 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 7936327705845301248 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 7936327705845301248 (INVALID)
 from double: f64(-0x1.00000000000000000000p+1:0x00c000000000000000)
   to single: f32(-0x1.00000000000000000000p+1:0xc0000000) (OK)
    to int32: -2 (OK)
@@ -946,22 +946,22 @@ from double: f64(0x1.fffffffc000000000000p+30:0x0041dfffffffc00000)
   to uint64: 2147483647 (OK)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000)
   to single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(0x1.fffffffffffff0000000p+1023:0x007fefffffffffffff)
   to single: f32(inf:0x7f800000) (OVERFLOW INEXACT )
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from double: f64(inf:0x007ff0000000000000)
   to single: f32(inf:0x7f800000) (OK)
    to int32: 0 (INVALID)
diff --git a/tests/tcg/alpha/float_convs.ref b/tests/tcg/alpha/float_convs.ref
index e988df4f37..b5ae214b69 100644
--- a/tests/tcg/alpha/float_convs.ref
+++ b/tests/tcg/alpha/float_convs.ref
@@ -19,22 +19,22 @@ from single: f32(-inf:0xff800000)
   to uint64: 0 (INVALID)
 from single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
   to double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59)
   to double: f64(-0x1.1874b200000000000000p+103:0x00c661874b20000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b)
   to double: f64(-0x1.c0bab600000000000000p+99:0x00c62c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.31f75000000000000000p-40:0xab98fba8)
   to double: f64(-0x1.31f75000000000000000p-40:0x00bd731f7500000000) (OK)
    to int32: 0 (INEXACT )
@@ -157,16 +157,16 @@ from single: f32(0x1.ffc10000000000000000p+16:0x47ffe080)
   to uint64: 131009 (OK)
 from single: f32(0x1.c0bab600000000000000p+99:0x71605d5b)
   to double: f64(0x1.c0bab600000000000000p+99:0x00462c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff)
   to double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(inf:0x7f800000)
   to double: f64(inf:0x007ff0000000000000) (OK)
    to int32: 0 (INVALID)
@@ -206,22 +206,22 @@ from single: f32(-inf:0xff800000)
   to uint64: 0 (INVALID)
 from single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
   to double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59)
   to double: f64(-0x1.1874b200000000000000p+103:0x00c661874b20000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b)
   to double: f64(-0x1.c0bab600000000000000p+99:0x00c62c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.31f75000000000000000p-40:0xab98fba8)
   to double: f64(-0x1.31f75000000000000000p-40:0x00bd731f7500000000) (OK)
    to int32: 0 (INEXACT )
@@ -344,16 +344,16 @@ from single: f32(0x1.ffc10000000000000000p+16:0x47ffe080)
   to uint64: 131009 (OK)
 from single: f32(0x1.c0bab600000000000000p+99:0x71605d5b)
   to double: f64(0x1.c0bab600000000000000p+99:0x00462c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff)
   to double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(inf:0x7f800000)
   to double: f64(inf:0x007ff0000000000000) (OK)
    to int32: 0 (INVALID)
@@ -393,22 +393,22 @@ from single: f32(-inf:0xff800000)
   to uint64: 0 (INVALID)
 from single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
   to double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59)
   to double: f64(-0x1.1874b200000000000000p+103:0x00c661874b20000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b)
   to double: f64(-0x1.c0bab600000000000000p+99:0x00c62c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.31f75000000000000000p-40:0xab98fba8)
   to double: f64(-0x1.31f75000000000000000p-40:0x00bd731f7500000000) (OK)
    to int32: 0 (INEXACT )
@@ -531,16 +531,16 @@ from single: f32(0x1.ffc10000000000000000p+16:0x47ffe080)
   to uint64: 131009 (OK)
 from single: f32(0x1.c0bab600000000000000p+99:0x71605d5b)
   to double: f64(0x1.c0bab600000000000000p+99:0x00462c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff)
   to double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(inf:0x7f800000)
   to double: f64(inf:0x007ff0000000000000) (OK)
    to int32: 0 (INVALID)
@@ -580,22 +580,22 @@ from single: f32(-inf:0xff800000)
   to uint64: 0 (INVALID)
 from single: f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
   to double: f64(-0x1.fffffe00000000000000p+127:0x00c7efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.1874b200000000000000p+103:0xf30c3a59)
   to double: f64(-0x1.1874b200000000000000p+103:0x00c661874b20000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.c0bab600000000000000p+99:0xf1605d5b)
   to double: f64(-0x1.c0bab600000000000000p+99:0x00c62c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(-0x1.31f75000000000000000p-40:0xab98fba8)
   to double: f64(-0x1.31f75000000000000000p-40:0x00bd731f7500000000) (OK)
    to int32: 0 (INEXACT )
@@ -718,16 +718,16 @@ from single: f32(0x1.ffc10000000000000000p+16:0x47ffe080)
   to uint64: 131009 (OK)
 from single: f32(0x1.c0bab600000000000000p+99:0x71605d5b)
   to double: f64(0x1.c0bab600000000000000p+99:0x00462c0bab60000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(0x1.fffffe00000000000000p+127:0x7f7fffff)
   to double: f64(0x1.fffffe00000000000000p+127:0x0047efffffe0000000) (OK)
-   to int32: 0 (INEXACT )
-   to int64: 0 (INEXACT )
-  to uint32: 0 (INEXACT )
-  to uint64: 0 (INEXACT )
+   to int32: 0 (INVALID)
+   to int64: 0 (INVALID)
+  to uint32: 0 (INVALID)
+  to uint64: 0 (INVALID)
 from single: f32(inf:0x7f800000)
   to double: f64(inf:0x007ff0000000000000) (OK)
    to int32: 0 (INVALID)
diff --git a/tests/tcg/alpha/test-cvttq.c b/tests/tcg/alpha/test-cvttq.c
index d1ad995312..1a75012205 100644
--- a/tests/tcg/alpha/test-cvttq.c
+++ b/tests/tcg/alpha/test-cvttq.c
@@ -56,9 +56,9 @@ int main (void)
         {  1.5,  1, FPCR_INE },
         {  0x1.0p32,   0x0000000100000000ul, 0 },
         { -0x1.0p63,   0x8000000000000000ul, 0 },
-        {  0x1.0p63,   0x8000000000000000ul, FPCR_IOV | FPCR_INE },
-        {  0x1.0p64,   0x0000000000000000ul, FPCR_IOV | FPCR_INE },
-        {  0x1.cccp64, 0xccc0000000000000ul, FPCR_IOV | FPCR_INE },
+        {  0x1.0p63,   0x8000000000000000ul, FPCR_IOV | FPCR_INV },
+        {  0x1.0p64,   0x0000000000000000ul, FPCR_IOV | FPCR_INV },
+        {  0x1.cccp64, 0xccc0000000000000ul, FPCR_IOV | FPCR_INV },
         { __builtin_inf(), 0, FPCR_INV },
         { __builtin_nan(""), 0, FPCR_INV },
     };

-- 
2.56.1


