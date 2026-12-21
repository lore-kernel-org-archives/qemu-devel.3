Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF27606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VMV4ipG4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUp-0002Sj-UI; Sun, 20 Dec 2026 23:59:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU6-0001lr-Qk
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:56 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU0-0001zq-Pv
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:53 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38acbc73b74so2052eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829123; x=1798433923; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1gAEf+pBAqOcPnhR+B6rcUXY/nBax0oIdY09aWgyd3I=;
 b=VMV4ipG4uAPOWtL0mBIsgG7bk5ybJOxjHSOL70Mdh+WPTUWYuO7pTxd7IJIku6kfaZ
 rU0sepMa5ywfK58lHAwNHgvkzIRj6BdF9NFZOfjksoOZlSsG61mu11slKvqMQqyH6RiK
 iVroUT3yMk7s+xZrebYRqoigakceiDCMrZ3x2LYLAGZWxs6HD5HSZfRs9YKLvhVwRv4W
 +zcje2ModjDKzlji9Tyw3wQiIxrrnU1Ow0wDloKHa7M86kmbiVv7FrXK6UTKttYGdSwL
 ovGxcBsgiG6/GBfxjPzrvd3a458F09TIMNTWdBUR7zRAyiiqf/GrQc61SzpckFc32RBH
 ap1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829123; x=1798433923;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1gAEf+pBAqOcPnhR+B6rcUXY/nBax0oIdY09aWgyd3I=;
 b=mPDpGBV9PooyTWrRy3NhrjBcCXOvSHbeFT4w/Iu6si3bvHNjYxyHhTjNLFV5coJ1DU
 PO29Ox1k8MnBgiurL9N4DdylbsEcz+sruJs1FIGTFjHw+poiXI6ekXbhhTAAAxQiTQoe
 zZrr7/9tSakwrDQy+8DcJFRPwWNLBzkkiJc3N6lGxIMfTFDQ8I7KvgFiuu6syXm1xsIa
 dlsg2crlQMbrP2R8nXsTVXEzBQrBYx0Pdd6HtLCeh88kubSpK0cClY4uOr9lPOb4tbS7
 77GUrv2o5/PgmfjACq3now2yUGSjjytp1LrQhD+sz7H+XukpugMmRiAXUZV6+xl0RQIM
 H1JA==
X-Gm-Message-State: AB4q+uGgEaQ8ff8C6Igk3xXFHmEryyf5Xz6VIi39xWeV2WGv5JEGw69c
 7klmSKjQZxfNWTHGgsS6mhRnXARtePFYCkKdk600sdt+s39Fz2P0UNgpvjM+RGnRFWSTGjTxX1m
 XBrwRT+I=
X-Gm-Gg: AZFdTZfYix1iHhMsDE94cjdqdORC0Hw7kEIl9cmfJpTapMIvaVeYRIT9wWwl9Ya5LnR
 T92Au4gWrPDSwafO5U8fY2FgXF5ucjx+6L8lV5JSeiTYnXon+JsrCG+3sS5M2sGggojfsgKOK7K
 aV7yA3dez7Xx/c76NEXwGupr8hyvmb9MGgEGve5inJajle0DSAhYk7GdGoDPDqjmDblmT7LVj8Q
 4Q84E8HrqVcVwRXEKtooCN479bLmhmc+Vk7XKQuMKc6tXuj/hFhrI3HHTMh+MOaK36vl64S1Q3n
 5AF6nKa6e/7pSH6fnzbNQlIizb0LoVEMgEDXee7r3xxZyVNVPe200gd/HT2z9uWeFwiijKAtn8r
 H2s/vuWXu4ojZSFhtWbzKdblCjBnamPwxFq5p7SPdR7r3/9R5kFaCbF79Ku4/PcOQ77JMcqWz52
 3GDGmW8IYO75f0EeKXkISMfRsSEalNQ4eBbm5KjY+g/vVCwTjnxX65zXDMLLvO5R4coes8/MrkG
 uEYOcjbnbi2MNMeSDj1hqVrk73RLEg9+wWFnf64WbGjMnBvTl6z1Ahw4wH/geZEj8lSEGXJVWrg
 rnuURU902bSXQATIhXtd+iQeV/IA5gBRLoWnd7+vjUckv8QFThl2HJZGHHfbAYshXJwldA3q
X-Received: by 2002:a05:693c:2252:20b0:38a:9ce4:6c9 with SMTP id
 5a478bee46e88-38a9ce409bdmr5689390eec.8.1797829123284; 
 Sun, 20 Dec 2026 20:58:43 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:42 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 07/16] target/alpha: Report integer overflow as invalid in
 linux-user
Date: Mon, 21 Dec 2026 15:58:08 +1100
Message-ID: <20261221045817.3069207-8-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-2-9724d5f78f6c@gmail.com>
---
 target/alpha/fpu_helper.c       |  11 ++
 tests/tcg/alpha/test-cvttq.c    |   6 +-
 tests/tcg/alpha/float_convd.ref | 256 ++++++++++++++++----------------
 tests/tcg/alpha/float_convs.ref | 160 ++++++++++----------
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
-- 
2.53.0


