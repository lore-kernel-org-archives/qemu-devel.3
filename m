Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232BC606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWyzrY12
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbUlr-0006DC-6d; Wed, 09 Dec 2026 22:24:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUln-0006Cj-Go
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:35 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUll-0007dk-4u
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:35 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67db89857abso1852918d50.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 19:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796873072; x=1797477872; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p/QvgM3B0JkPv2M2O7Yn2C7PKaGK0n3HYKzA3tgadUc=;
 b=LWyzrY12QfhO2rxOw/gP1fn5QaxG2i/gKBAWQzsQVdJWgFPNYlrepk+SJAbDPxinvt
 nYR9I3JBZIrCrdB0utnlPPCE5qyVZ+7YXUlNIKGOecDGrwe3s8T5x+U8YYdO3vQb2JuQ
 X1I+w7w1mcf/q6bH/xP2LKQHeTyykBfBJaI31szQQIi9EiN7p2iblFvEQ3zlr38B27Wt
 cNTYn9UWAqymFCM3N49TpPMMqldR6SyVDqfTl6rPBZYWj3PtYWfhOLJspiC6vnaNOwLo
 1J3+wLJFxWp1Av9YpgW3490TY/cObJWp/zdtauakYsmW422KVDbnvXE0WmKh5Ypgsmb2
 aqBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796873072; x=1797477872;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p/QvgM3B0JkPv2M2O7Yn2C7PKaGK0n3HYKzA3tgadUc=;
 b=NB/pgFC0JmEIu4bpc1Dvt6m/QO2Zv4H4UqJ8Omw0ZnPu5SDBdLElzPEb1l0f+VmraW
 fL4eecDX2nuSV75Qi4jh5g9gQjvqEWZad2YnhhER2aqbV6xryyudfM1UDBlGnH64KcBe
 lCxorr1WnjAID7EyaVkxAlN9PuSzlv0hltIQDFeTvtZRC/oKTMDt2rUJb968xTaj+ZIE
 JovqUTZskY39J/yX21/iT8XKiSe6D/zznbZ9j1cqykAtcMntNOdzilE2vC2iRH5UNMH+
 eupq6I09FtectumDJggIB74gWrKrx3jUjYLkKJ2+lt5xLwDOy1kT/GrGYMqCmCkez8A4
 Ru3g==
X-Gm-Message-State: APuU4Z8b+bTMv53uYdDfILd4hXealxea1uCof/5b+89a5HdzkqEum0wX
 GjEhv6jit+20i5mwX+PDslaJhCu+Hufoh7ZnOPb4x/wiqUYUfJltUIxLg00Lhyo9
X-Gm-Gg: AZFdTZdi1OUEew8ZDDrwMvAtloKJqlUcu3iLC4vVO+S9Km2S6EaGvw1ZiZCdNbFj9wY
 f6f7jJ8RdC1ac6LQAK0IGApz8FdzBLL8ZyjvXn+bptHzO53hsOq0+ULKhWf4y0COMLaz6MwmpPZ
 NfgZEQZdC1fbiUtlYbGStN9oUEa4yNHbfHTYBgXE0ft9OVGaITO9iNb0MW4zWVCUMiU9zAoNA3Q
 xE80hV2olpJHXAsNh/57crk9laRCKe1EUDiabMUaRQ66SwHxr2+MWI+sEbeRSSPG/yDpJxH6mOr
 8Jmo+FHXvvdhr7Jjlplz9QCcECxl8BxNOnV18SNAlNSZ1IIrk+EeoJBHVOpM85XYgjB379OUqXm
 dd4akwb168ZdmOe6n3herkvmXfLh7pPJ6JMsc9Y84cJyOWpFGMc709H4w4cOefGPMkmWJ9Tt/Ul
 aikPzzTwk+e/buTjA9RrGMYo92wt6DUfVOZ1y96Z6TUPCA+4hGCL4CcgK4VAQH4q8vY5NhT98UW
 gbaavnGZMdW9T9t8+fpTfSMNDcAZeuw7LDjyO2iMtg/Lthfjt9wtU413lpP86B2lpdV5xYP7kkb
 smQVJrBUTJQX4CnWJVnyNa/UIZZSUjGk6eEYu+2GZoH2CHhs/A2q950+cgx79LsntoZMZ3OTLDb
 FcksP1ctObN218+Eb9IAtTiW/Cx8fCRQB3JDDnQG9LTMdnoT20iX28nYcVZ9vUo0=
X-Received: by 2002:a05:690e:4088:b0:67d:ea5e:e50a with SMTP id
 956f58d0204a3-6802da8c76dmr2061934d50.46.1796873071351; 
 Wed, 09 Dec 2026 19:24:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802cb14e8csm2305901d50.23.2026.12.09.19.24.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:24:30 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 22:24:22 -0500
Subject: [PATCH v5 5/5] target/alpha: Prefer the NaN in Fb when both
 operands are NaNs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v5-5-84a97754bfa1@gmail.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11464; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=YIzudxxhTBxagzu9MHTfJ13aVOw3w/EKzpuxc6WDXcg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlpBPNfd8vS7vUlRPdwvNcaP2UjN/feaMMkj5cmcD2g
 2XJ0jcLOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaOjVGhguS/627E5
 edPpU68a53Y+BL5/4Z/odkD62zWlrBfuqNkgUjQ/eLT/KxH7X6GS7Wdias2NJkN0uELbn+R2BR2
 8Rm9Zt3GQE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb130.google.com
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

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c              |  9 +++----
 tests/tcg/alpha/float_madds.ref | 56 ++++++++++++++++++++---------------------
 2 files changed, 32 insertions(+), 33 deletions(-)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index 25f2687695..18cfeaa59b 100644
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
 #if defined(CONFIG_USER_ONLY)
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


