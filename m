Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B532B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swm8Kkz0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboo-000712-Aw; Tue, 15 Dec 2026 18:20:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbol-0006xh-2o
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:23 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboi-0008Oe-7i
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:22 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db0791748so1498226d50.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376819; x=1797981619; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n88gWJUPtEGbMWAiYSYD2yD3N/vBMZ+FobHKvYgbwZ8=;
 b=swm8Kkz0QfRFekQpxRz5dXLIQdDkN0xhVOIUz/nl3uUKmHef0Xk0C7rI6U94u+K7Zp
 BL79p9KEINaKP2+RPZetvm7Zmh6rcbIhZDUZyMvrlz4OllYUNBTxD+IhfqyMsmknilMU
 k0g49pzg4+2S/SD0EgS+HodG2wVofEU6714rXGj9P//Vbp46TgwKfW1OQdbIpmqJch56
 UYci4H+kaTsx/elmdpzMKvclo8vQcq9aOl17CMPLOqA2fQLprQVyTNo8U58aRJJVRPRn
 EBFhN9rQcRD0OyFxjBmhBoCLjjUOyEQOD7aOI0i8s2erTiwOgmLS71ipTVVqBoMbjDhB
 U20A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376819; x=1797981619;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n88gWJUPtEGbMWAiYSYD2yD3N/vBMZ+FobHKvYgbwZ8=;
 b=fcLEYsQj5c3XeZ4MlhXD1tKs+Mjg4Ynn2J/Ebht+vjXo3xsdPX2yksNZUt8kp3WGHd
 IS4mRNbbEdLxnMHAFy9fVEwTFQ0M7pEC/55oWKrb3Wh8Q1rQONHccgRKthS258yC8r2s
 PoXbv3NuwUZ2s8sxuEwgXmC+GEsCWZ+8yQm5kPS2RUAkRf/s2Qf07xzCHa510pNY+CcX
 shwgWB49wivz7K6mVylFB6hYl7q7prxlHzYn/znD+BFNeLQ4aR0GUcW/B1hbJ7H7oqEP
 k9pO0mWVrWsjbSKfcph/Cvle5GINEsv5RDGzGio1a0UfvstVTvMuPev0Zid/2FLkeZqZ
 LnHw==
X-Gm-Message-State: AB4q+uHdjgEDogYzAAfpMIP7Q1DjS+c8UHrGsXn8/qbGEhKbyV06qms/
 8jeAqCgKXA9yUSYKi2RrJlkRF8FkSQ0Yy83tRRIfZsJLLQ6FCosXFhs6lnlJZaTC5ZJEJw==
X-Gm-Gg: AZFdTZf8WZae6/e/tBuINC1t96GXCEH7hnlV2oXoKtlKjC4NRTJWpAKqk4CRdO3yXWv
 Kc0Tai7Fn7vOnAIn3wFrpQ/SO5Fy9HwxsJSyeDeWCR91udmhpJ3mFZZaDVuQIH4meiDu0ePMZvV
 0gJBKjgkFaLvnBmDZhYhJ4/DvzMlkbd2SIfSH+Zz5X+c3RE6NmpiWHD34B7Cc4pqV2L30lCx5x3
 hq7mv05QMH6YplqRZPSFUjtUL80PAUZCh0FgpahBKyREdO1GbKZtPJ7ENrfV5DPkHLDLGz5Zx/K
 eCD53Ts2e1AakljKU6F8eex8to2rNcDpuC9oEG1m5pfotDw3EMayb/Zl9qIf9d/ZsUuWA18s61v
 ocFYJkiixw17KPosPN7bH6P6JlZMYueFhLEr62fkd531u9Ji97+Q/LrCAwDPj8l6YL6L2rOCB91
 WtA1KZy+ijPrQ11WnQf5oCHRpRRXr5Zbxb+NZhNvCOAGfuio4CTX7a7/YPFRaazhHq30Do8QE/Y
 yPQ/Y/3mcXAwsNeRJgOYZLKaRSAIyJxfUTSfrwLlJdXhmK5d4OlA+SrE5J0ssA+F3tFmDfTrF5Y
 nIu1jKE/NwiaLl5pPcsIo7dtl7xWjy12JQAoEcS3msXy3rsk37MHXwWubaDLxDR4qat5dO0/LbX
 11/+Z8ve9komzgJPYoWCJQb129hK2bqQDgz3sBoYfAEbfJ00jo6RdrUrNJWFHNIpra0obbP9zWC
 iaDvjw9IKd
X-Received: by 2002:a53:9012:0:b0:67d:c8a9:c5e6 with SMTP id
 956f58d0204a3-680a5a4ebfemr144580d50.62.1797376818737; 
 Tue, 15 Dec 2026 15:20:18 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953aacf4sm1304174d50.18.2026.12.15.15.20.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:06 -0500
Subject: [PATCH v7 10/11] target/alpha: Prefer the NaN in Fb when both
 operands are NaNs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-10-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11574; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=W6+YpbYHWRntSg7zaihpQWtmOPpAxTDXt4nMgq20K/k=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8u2Frc+Orr6VO2xpcLHbi4+/X7J79j4j84MTIyhG
 ktDVVNud3xkYRDjYpgppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjlE8RE6PQSOzuLg0tUg3raDIIS+/JLEkMz+vWC+/IDWvIL1ALy0zrSQjI7+oOBVohF5eaom
 pq6ObkaGBiaWjhZmThaOpibOzk6GTm6Ojs6uTkaW5iYGzpaOJq6U5AxenAMw1XTUM/+P5nQ47ar
 7NnfZq5XE9rSrmaXrbO81dln69xLNa45dszl9GhkV6c0NeC3QV7jie0iu6JSreucn9+AbHO7mPd
 Dhcn+ZuZwIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb12d.google.com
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

Section 4.7.10.4 of the Alpha Architecture Handbook says that when both
operands are NaNs, the result is the one in Fb, whether it is a QNaN or
an SNaN. Commit 8403a5015c kept x87 propagation, which picks the larger
significand, and left a TODO about it.

On an AlphaServer ES47 (EV7) running Linux 7.4-rc1, ADDT, SUBT, MULT
and DIVT with /SU, ADDT/SUI, and ADDS and MULS with /SU all return the
NaN in Fb, for every pairing of a positive and a negative QNaN and SNaN
with different payloads. qemu-alpha now matches the hardware in all of
these cases and with a single NaN operand; 35 of the 140 differed
before.

float_madds.ref was generated from QEMU and encodes the x87 choice in
the NaN results of glibc's fmaf, which computes in T format. Regenerate
it. It now matches the output of the same binary on the ES47.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c              |  9 +++----
 tests/tcg/alpha/float_madds.ref | 56 ++++++++++++++++++++---------------------
 2 files changed, 32 insertions(+), 33 deletions(-)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index 05ac9cb9bf..725b0d4b23 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -212,12 +212,11 @@ static void alpha_cpu_initfn(Object *obj)
     env->lock_addr = -1;
 
     /*
-     * TODO: this is incorrect. The Alpha Architecture Handbook version 4
-     * describes NaN propagation in section 4.7.10.4. We should prefer
-     * the operand in Fb (whether it is a QNaN or an SNaN), then the
-     * operand in Fa. That is float_2nan_prop_ba.
+     * The Alpha Architecture Handbook version 4 describes NaN propagation
+     * in section 4.7.10.4: prefer the operand in Fb, whether it is a QNaN
+     * or an SNaN, then the operand in Fa.
      */
-    set_float_2nan_prop_rule(float_2nan_prop_x87, &env->fp_status);
+    set_float_2nan_prop_rule(float_2nan_prop_ba, &env->fp_status);
     /* Default NaN: sign bit clear, msb frac bit set */
     set_float_default_nan_pattern(0b01000000, &env->fp_status);
     /* Decide tininess from the result rounded to the destination format. */
diff --git a/tests/tcg/alpha/float_madds.ref b/tests/tcg/alpha/float_madds.ref
index 76996f432d..79419f003e 100644
--- a/tests/tcg/alpha/float_madds.ref
+++ b/tests/tcg/alpha/float_madds.ref
@@ -1,8 +1,8 @@
 ### Rounding to nearest
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/0)
+res: f32(-nan:0xffc00000) flags=INVALID (0/0)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-nan:0xffa00000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/1)
+res: f32(-nan:0xffc00000) flags=INVALID (0/1)
 op : f32(-inf:0xff800000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/2)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
@@ -168,7 +168,7 @@ res: f32(nan:0x7fc00000) flags=OK (27/1)
 op : f32(nan:0x7fc00000) * f32(0x1.fffffe00000000000000p+127:0x7f7fffff) + f32(inf:0x7f800000)
 res: f32(nan:0x7fc00000) flags=OK (27/2)
 op : f32(inf:0x7f800000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (28/0)
+res: f32(nan:0x7fc00000) flags=INVALID (28/0)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(inf:0x7f800000)
 res: f32(nan:0x7fe00000) flags=INVALID (28/1)
 op : f32(nan:0x7fa00000) * f32(inf:0x7f800000) + f32(nan:0x7fc00000)
@@ -176,13 +176,13 @@ res: f32(nan:0x7fe00000) flags=INVALID (28/2)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (29/0)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(nan:0x7fc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/1)
+res: f32(-nan:0xffe00000) flags=INVALID (29/1)
 op : f32(-nan:0xffa00000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/2)
+res: f32(nan:0x7fc00000) flags=INVALID (29/2)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/0)
+res: f32(-nan:0xffe00000) flags=INVALID (30/0)
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/1)
+res: f32(-nan:0xffc00000) flags=INVALID (30/1)
 op : f32(-nan:0xffc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (30/2)
 # LP184149
@@ -192,9 +192,9 @@ op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.0000000000000000000
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
 ### Rounding upwards
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/0)
+res: f32(-nan:0xffc00000) flags=INVALID (0/0)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-nan:0xffa00000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/1)
+res: f32(-nan:0xffc00000) flags=INVALID (0/1)
 op : f32(-inf:0xff800000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/2)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
@@ -360,7 +360,7 @@ res: f32(nan:0x7fc00000) flags=OK (27/1)
 op : f32(nan:0x7fc00000) * f32(0x1.fffffe00000000000000p+127:0x7f7fffff) + f32(inf:0x7f800000)
 res: f32(nan:0x7fc00000) flags=OK (27/2)
 op : f32(inf:0x7f800000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (28/0)
+res: f32(nan:0x7fc00000) flags=INVALID (28/0)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(inf:0x7f800000)
 res: f32(nan:0x7fe00000) flags=INVALID (28/1)
 op : f32(nan:0x7fa00000) * f32(inf:0x7f800000) + f32(nan:0x7fc00000)
@@ -368,13 +368,13 @@ res: f32(nan:0x7fe00000) flags=INVALID (28/2)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (29/0)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(nan:0x7fc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/1)
+res: f32(-nan:0xffe00000) flags=INVALID (29/1)
 op : f32(-nan:0xffa00000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/2)
+res: f32(nan:0x7fc00000) flags=INVALID (29/2)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/0)
+res: f32(-nan:0xffe00000) flags=INVALID (30/0)
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/1)
+res: f32(-nan:0xffc00000) flags=INVALID (30/1)
 op : f32(-nan:0xffc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (30/2)
 # LP184149
@@ -384,9 +384,9 @@ op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.0000000000000000000
 res: f32(0x1.00000000000000000000p-148:0x00000002) flags=UNDERFLOW INEXACT  (32/0)
 ### Rounding downwards
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/0)
+res: f32(-nan:0xffc00000) flags=INVALID (0/0)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-nan:0xffa00000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/1)
+res: f32(-nan:0xffc00000) flags=INVALID (0/1)
 op : f32(-inf:0xff800000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/2)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
@@ -552,7 +552,7 @@ res: f32(nan:0x7fc00000) flags=OK (27/1)
 op : f32(nan:0x7fc00000) * f32(0x1.fffffe00000000000000p+127:0x7f7fffff) + f32(inf:0x7f800000)
 res: f32(nan:0x7fc00000) flags=OK (27/2)
 op : f32(inf:0x7f800000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (28/0)
+res: f32(nan:0x7fc00000) flags=INVALID (28/0)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(inf:0x7f800000)
 res: f32(nan:0x7fe00000) flags=INVALID (28/1)
 op : f32(nan:0x7fa00000) * f32(inf:0x7f800000) + f32(nan:0x7fc00000)
@@ -560,13 +560,13 @@ res: f32(nan:0x7fe00000) flags=INVALID (28/2)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (29/0)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(nan:0x7fc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/1)
+res: f32(-nan:0xffe00000) flags=INVALID (29/1)
 op : f32(-nan:0xffa00000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/2)
+res: f32(nan:0x7fc00000) flags=INVALID (29/2)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/0)
+res: f32(-nan:0xffe00000) flags=INVALID (30/0)
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/1)
+res: f32(-nan:0xffc00000) flags=INVALID (30/1)
 op : f32(-nan:0xffc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (30/2)
 # LP184149
@@ -576,9 +576,9 @@ op : f32(0x1.00000000000000000000p-149:0x00000001) * f32(0x1.0000000000000000000
 res: f32(0x1.00000000000000000000p-149:0x00000001) flags=UNDERFLOW INEXACT  (32/0)
 ### Rounding to zero
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(-inf:0xff800000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/0)
+res: f32(-nan:0xffc00000) flags=INVALID (0/0)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-nan:0xffa00000)
-res: f32(-nan:0xffe00000) flags=INVALID (0/1)
+res: f32(-nan:0xffc00000) flags=INVALID (0/1)
 op : f32(-inf:0xff800000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
 res: f32(-nan:0xffe00000) flags=INVALID (0/2)
 op : f32(-nan:0xffc00000) * f32(-inf:0xff800000) + f32(-0x1.fffffe00000000000000p+127:0xff7fffff)
@@ -744,7 +744,7 @@ res: f32(nan:0x7fc00000) flags=OK (27/1)
 op : f32(nan:0x7fc00000) * f32(0x1.fffffe00000000000000p+127:0x7f7fffff) + f32(inf:0x7f800000)
 res: f32(nan:0x7fc00000) flags=OK (27/2)
 op : f32(inf:0x7f800000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (28/0)
+res: f32(nan:0x7fc00000) flags=INVALID (28/0)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(inf:0x7f800000)
 res: f32(nan:0x7fe00000) flags=INVALID (28/1)
 op : f32(nan:0x7fa00000) * f32(inf:0x7f800000) + f32(nan:0x7fc00000)
@@ -752,13 +752,13 @@ res: f32(nan:0x7fe00000) flags=INVALID (28/2)
 op : f32(nan:0x7fc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (29/0)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(nan:0x7fc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/1)
+res: f32(-nan:0xffe00000) flags=INVALID (29/1)
 op : f32(-nan:0xffa00000) * f32(nan:0x7fc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (29/2)
+res: f32(nan:0x7fc00000) flags=INVALID (29/2)
 op : f32(nan:0x7fa00000) * f32(-nan:0xffa00000) + f32(-nan:0xffc00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/0)
+res: f32(-nan:0xffe00000) flags=INVALID (30/0)
 op : f32(-nan:0xffa00000) * f32(-nan:0xffc00000) + f32(nan:0x7fa00000)
-res: f32(nan:0x7fe00000) flags=INVALID (30/1)
+res: f32(-nan:0xffc00000) flags=INVALID (30/1)
 op : f32(-nan:0xffc00000) * f32(nan:0x7fa00000) + f32(-nan:0xffa00000)
 res: f32(nan:0x7fe00000) flags=INVALID (30/2)
 # LP184149

-- 
2.56.1


