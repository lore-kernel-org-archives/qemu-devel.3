Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB98B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzmA+zb+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbod-0006pg-BV; Tue, 15 Dec 2026 18:20:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboX-0006jX-5L
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:09 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboV-0006bI-5m
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:08 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67921b515a7so1574778d50.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376806; x=1797981606; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZM9ldff7IGpyYSppFm6Jh+tT8W5xHWFoGPW/WI2Thp4=;
 b=zzmA+zb++Z80IxChz/RSrOZVInymhb/BpF8dp3VugqEVvK8kEF6IbOTrQfLI+BS0sc
 yljZgIK4xvtSiQ0o0Cq+pHcOJj1Ahv17acEdSOaoFlMG0h2PexrNzcdNuo5PpZ0eiSj+
 98qy5QsGnQE+1qbNjq/Vj6kRyKhmxuHe4bo3hFMeLYmUmUne+6RUG2HnnD0XdeolEJTr
 K1KKENYvnP1sU3EaG1qJX+eoAjf9uV8JTjLVS5OEDUvEzVAzmZvXyQ6bxOAAf6Qt/EJj
 PgW9rINGw5OICDvkONqx/jgzx71WWq7pNzq3krjI4tmMIx65I0avTM5sRX5OaxBsz1UI
 9zJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376806; x=1797981606;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZM9ldff7IGpyYSppFm6Jh+tT8W5xHWFoGPW/WI2Thp4=;
 b=o3VFDn18h2JGYldJula8bMTT8petmwiGBS6Zddvn6uDrcCCafCUtuKUjsKU1m9XYYQ
 55JCDJnBkOohxl/ciiJev3U9/kjDG/70geTnkgmlADN5y91/Phu0BZTW8bczqk2MPhQs
 V5U/W5PjAqK3a4/2ThefUISmb0JCQJPFwEBGu/qJJFh0sOxvGXThC7uhHCERt/WYLVeZ
 z/FclTS9SGl4yWXWjG0PRoI2pKXXyDa815RT9koMIQFwxFQYnVhPCESlNrZWhhDYuANf
 iIVZNf/Ta0ddYbx5DR2pPUQfKJ49g/rwcfF0ZZY2POlmnpogI5Tr2B2zxset1LRrrkI5
 uxIQ==
X-Gm-Message-State: AB4q+uE7uMqk6xmknL5LDc19ryFJVuxxFPW3Ak9eq9BZmG30ZbzTdm6a
 hj2rTltRkElcHjeo+IMBmFcw92v14Dq2fDwA8LWiNX95aGVmGeBkXWLtr8KMGqoAOQK36Q==
X-Gm-Gg: AZFdTZdofuuSvJxQgNVZ/knwz+p0yb1cfN00406qoNtxBrloT4uGGqYqDGaQwEotGLM
 HZ8TCTuHxNKhqa4FV5NJJ+R6a52cRxeKDPuWT+RKgvqEl6xe7YexSEJ3sl9BznnjD5TC3faxMyr
 OW4a9ssCCII1yKed4BdvVaq4wgByTa9P9VmV+9oYv3ZBY0kEhHyKmjeKtgEOBJVeiQm7E8d0GXP
 IXdKvVg+m1W4pgdrzMkd2aewwYeLpx8mX402MWxI9CRweIZJ1B96PoP4N4V/S81Z8bTaSOn52Eo
 dyNCfKJgUoEioSbRgxb687pTYBSrfWAbvtWJLXP8imSAzbvVoJh4kIG9OQOiKVb2rOJLajVYNTH
 D3SoXsov5LdEkeAazzDnUtDtloIk/XKDeIODd9ng/rG+2JWykRSMIebDPC0VPkWBlMFCAJru0wK
 3dLOrIpYzdv5beezuZx46YEEV8RDyhA8qJXw3cYEGa7Ql8iGAPf238Q+PNU9p/lpcB1pN1UqAXw
 BH1QOhSHlKoZpKiHNMz0bugTGacJ37iFX43zmPg7ZL7R9sXTJ4VWj8UTH8EBFo6g9+cIQ4w4Dqr
 6hXHsmF95RM5TaqROtFMfn8kZj0wu6fIC9sEuXCLlPgjuCr9eqwSRcSkqp8Nw+11Nw2OKYma3t7
 6hFIZzhlD2KTIOu+egydbqBLZREuOzbmYMF1eLFLQQNWXNw61gylMaFgrM6G9YMo=
X-Received: by 2002:a05:690e:43d7:b0:67c:1e57:3c47 with SMTP id
 956f58d0204a3-680a5ab993amr132370d50.93.1797376805915; 
 Tue, 15 Dec 2026 15:20:05 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953823bfsm1302687d50.13.2026.12.15.15.20.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:04 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:00 -0500
Subject: [PATCH v7 04/11] fpu: Add float_tininess_after_formatting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-4-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3656; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=OXwkfTICenbwSdixnkON7u4FjGh9u2zqzNTUa1Yvbvw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8tO6Uo8cWK/uTh7yrpfnAt0WMXbbXyVJb+vmtvR0
 dO+oXZjxwcWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzjwMvw3zfGdLP0qt
 v/okXr+91Z7Lx/eGgEyb7J0pB5tnqDzBvtfww/7hg9etWwUMhawVUlVqjn323OH152UWsXi9/4u
 WWdoScvAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb131.google.com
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

Alpha detects underflow from the result it delivers in the destination
format: a result is tiny only if it is not normal. IEEE 754 tininess
after rounding instead rounds as if the exponent range were unbounded.
The two disagree about a result that rounds up to the smallest normal,
such as

  0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024

which is tiny after rounding but not after formatting.

Add float_tininess_after_formatting, which decides tininess from the
rounded, denormalized result in partsN(uncanon_normal), and widen the
tininess field in float_status to two bits to hold it. With
flush_to_zero and float_ftz_after_rounding, only a result delivered
below the smallest normal is flushed.

roundAndPackFloatx80() keeps treating anything but before rounding as
after rounding. No target that uses it needs the new mode.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 fpu/softfloat-parts.c.inc     |  7 ++++++-
 include/fpu/softfloat-types.h | 12 +++++++++++-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/fpu/softfloat-parts.c.inc b/fpu/softfloat-parts.c.inc
index deb712e092..bc12dd7726 100644
--- a/fpu/softfloat-parts.c.inc
+++ b/fpu/softfloat-parts.c.inc
@@ -426,7 +426,7 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
         bool has_pseudo_denormals = fmt->has_explicit_bit &&
             (get_floatx80_behaviour(s) & floatx80_pseudo_denormal_valid);
 
-        if (!is_tiny) {
+        if (!is_tiny && s->tininess != float_tininess_after_formatting) {
             FloatPartsN discard;
             is_tiny = !fracN(addi)(&discard, p, inc);
         }
@@ -463,6 +463,11 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
             p->frac_lo &= ~round_mask;
         }
 
+        if (s->tininess == float_tininess_after_formatting) {
+            /* Tiny unless rounding produced a normal number. */
+            is_tiny = !(p->frac_hi & DECOMPOSED_IMPLICIT_BIT);
+        }
+
         exp = (p->frac_hi & DECOMPOSED_IMPLICIT_BIT) && !has_pseudo_denormals;
         fracN(shr)(p, frac_shift);
 
diff --git a/include/fpu/softfloat-types.h b/include/fpu/softfloat-types.h
index 9805f263e5..0d87172b3f 100644
--- a/include/fpu/softfloat-types.h
+++ b/include/fpu/softfloat-types.h
@@ -128,10 +128,20 @@ typedef uint8_t float8_e5m2;
 
 /*
  * Software IEC/IEEE floating-point underflow tininess-detection mode.
+ *
+ * float_tininess_after_formatting considers a result tiny only if,
+ * rounded to the destination format, it is below the smallest normal
+ * number. After rounding instead rounds as if the exponent range were
+ * unbounded. The two differ for a result that rounds up to the smallest
+ * normal number.
+ * roundAndPackFloatx80() treats float_tininess_after_formatting as after
+ * rounding.
  */
 typedef enum __attribute__((__packed__)) {
     float_tininess_after_rounding,
     float_tininess_before_rounding,
+    float_tininess_after_formatting,
+    /* One value of the two-bit float_status::tininess field is unused. */
 } FloatTininess;
 
 /*
@@ -428,7 +438,7 @@ typedef struct float_status {
      * Items that, in general, will be set at cpu realization because
      * the behaviour is baked into the specific hardware implementation.
      */
-    FloatTininess tininess : 1;
+    FloatTininess tininess : 2;
     /* do we detect and flush denormal results before or after rounding? */
     bool ftz_before_rounding : 1;
     FloatSNaNRule float_snan_rule : 2;

-- 
2.56.1


