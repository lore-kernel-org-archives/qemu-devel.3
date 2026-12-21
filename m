Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6217D606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jphSbjCq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUu-0002be-NY; Sun, 20 Dec 2026 23:59:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUL-00024U-Fl
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:09 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUI-0003n4-AD
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:08 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38ab585c86aso879002eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829145; x=1798433945; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6CeFbg4Pl4bM3bHDmX5EDTEYjVlBpYrazpQu03GP44g=;
 b=jphSbjCqiyPKACsum8Ur4GC7bqQdzi5eu6Qvz57joaVrXLg73JXBqjmORItJSX/u2O
 T5MuYBk9M515LetvCFxMJj5dLGxF8p1fawkyQpULbs8l3LtFEzG0EtKA2BA+Ax1N+kgz
 xgNtlVJymdFCl0FA4QgberXr96ddvq1NsPX27FOfgU92EM/f5NHX55rEpA05ihT4zSjS
 7PplygX9y7kP2VGJ3FEUB9a+vXDTNPTv5HQiOBmBOn1aM7+eJf083HvaSyNVgeQPd2EQ
 /BDexFxLmGD/RX+Nf9WbbHDNXHIHZxYjEVXqpgmMDhdHbHyX4vd5qK2B8NMO0NxkYazi
 5t2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829145; x=1798433945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6CeFbg4Pl4bM3bHDmX5EDTEYjVlBpYrazpQu03GP44g=;
 b=UrH3cdro5Rgl4gqOyLtCgYUiprtMym1bBur5fdve2aNYftZgQrYw+TgD4HOhHJyqQt
 FPLAq+AqRkinhngnM6NCmApME8+zG9cFalXBu7HiJetRFgrnXcuJxshPXtvmL9fU96Do
 oNLpqY8mfeO8KKTjy8WmO5+AG7B+bE3md8OfY7UBWSkdqc5eXMvPP8elcBMqGjrbn5fY
 1i12kx0KHcTp/R7G+QXHODivHyUGftVFJs8KxxVJPSPXBKrRwf3wTe5vccp3+AfVAXeJ
 KTrRdFq3yKN9QSJfPxnupO3efsE8KTVoIpdCvCLjSOfwldimmWKJX+7VkEHL7bQaF5rQ
 MFzQ==
X-Gm-Message-State: AB4q+uFXRRS4kqWtYhveKMNif8iTjoQeXyvleyB7xMstUNJcBwkl7Kjh
 EFDwcktLJN8FSM6CXpbHts9H7xMn917nrEeCqsC7P5EaCaIqWeBRJzgWUO0KdpWkIPsXPktN9yg
 EV0lshnk=
X-Gm-Gg: AZFdTZeLErtc1Vk+AU22WliXKbFOkJsdbZNeCP9MdQg3HwoZoT267Cy4Q2ORb536VjG
 OgDQcrAxzdEimjgKxSaKZXIDEoF4rLpzMVaxX10mEbuxy7y2rbSJBAqam7kCdMpRO5+pztUtKpP
 3C06y6fxBt8mxCp4wvMQVO7dnObgiiE/K/zoksl5/c7azY4Zw7tWLZucQrOzjs/ZQvp6NskEWy+
 CqJKvvuxNn+LoI8QamLIIAq0Zdl53yNlQNIWRTvjqWGUZ9O237PkNVCgTKl8nwTYfdYW9rAMFnd
 0qVlcpLh+hvzB3IbOMzPI6Kn6dY7W+5vtKpZb+pUya0uRrtI8lFp7aMw6VegTaTSmXePzZhjeT7
 caWhwPENIoIDsAUfK7HK0NoNLuVMXOYBXPODkcy/5g3S3RkRo50D5Fjz9icO8WF4CPmynQawKRl
 wMf5h6QSm3oOIdYRyT0lYCLtpK8i1ql5SYq4E9BojLTvQk1lkgjCSvZsajYppy0HcLNwXSsUn1l
 pCJ4QVzP8eHoEx1dB43V++sQDSzYQJdj7mUmb7UVPUVsE5NzNsO6/PK2w+OVStRhVUmGAFoIAWx
 JVV0NNv+LG5UWmM7ZMNmcVBAJDEf0EfCwRb46GRCoOHyzp1Jocwjur0FuiAkkDi5l3ZkREVc
X-Received: by 2002:a05:7300:3241:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-38a9a3617edmr8177628eec.12.1797829144686; 
 Sun, 20 Dec 2026 20:59:04 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.59.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:59:04 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 15/16] target/alpha: Prefer the NaN in Fb when both operands
 are NaNs
Date: Mon, 21 Dec 2026 15:58:16 +1100
Message-ID: <20261221045817.3069207-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-10-9724d5f78f6c@gmail.com>
---
 target/alpha/cpu.c              |  9 +++---
 tests/tcg/alpha/float_madds.ref | 56 ++++++++++++++++-----------------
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
2.53.0


