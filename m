Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44445606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vpg/SzyB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUO-0002DU-Am; Sun, 20 Dec 2026 23:59:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU7-0001lt-Lr
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:57 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU2-0002VM-K6
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:53 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ac0618b8fso881356eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829129; x=1798433929; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E1wnttiMPMUXborDtmYKLiEsNi1ngT86A2HEo9sdjPE=;
 b=Vpg/SzyBcLQo6tmeqwzjo/K2KqmtEKLXzR13MuHx3CgW/Yqn4Lq2hyZgfJppe16WhA
 MyzNNrpby8vzHXvZ6Ix4Guc70SS398flvJjA06v6R4BU8xSp+b9osmFKso8PVP4GykA8
 ZofH7l9of+0B0A2hL8g2FQRAzmoOyjuyNAds6MDy9PNDIwInhiHPDf0/XbWOakCi+lRB
 qryxu8WWH4MwyuPPk6TfThEZ881KLqNy/komapq3By+wEOR7JNWQAOXce4CmBJt5Zz8a
 ka5eOOAAesgVUGEQam0+3+Lqjk2q0ZdD6yzmCrgFd78TtIyFEMKIY9BwlSWKJ48Rp3/1
 AqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829129; x=1798433929;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E1wnttiMPMUXborDtmYKLiEsNi1ngT86A2HEo9sdjPE=;
 b=q1/iCnNZ7lsV87eeYlanqrTdnHmBwcleub8Mw2j7TQ+m6Pz1V2sksI4yoShKFFA/Ef
 m0SjSOB6tOH4oHoka5soc+L0Mle6Gx6N1x2H3ep0rXDkz1+s9bzPCq14ZFmVQsUrHYGI
 D8XoUxMh9ZJM3ew9sZPGk6IykXIpmSe3Avs0YngllrpDOipXRkqSNgB1pPJz+ZKAbZKK
 qUc1RZjseRiPjXSa9QBHhgddXHR1hADLKmrTg3mkqZe4a1ZFOdZK+BznQ/06ONDdRmHc
 M8jntB0c3X3adOTqF0S9klECAGpiGC86Sj5xbyvfeDdDmMA4e7aDmMgqQXoY6VyhA1Ad
 jRlA==
X-Gm-Message-State: AB4q+uFtMPoChYO16/4uFXB2c+S8SLHKJLryByIqzR2ruW0hNobmuS1O
 cEJ2r3qNcSQeotpoykYw3YjQXnx2+klsPOrjNaNBK3leatsGgCFkMpyPXwD3QTLDb3guVHViBWh
 TOpkSjFE=
X-Gm-Gg: AZFdTZeScXIpj6cjHeLRZPJeBqWtNTC6qh5ED2MZcYfCKqKXN2wePjT8MMo6VbjFBuC
 +p56aRc+4cey9MIcc5OXkhiWIawJ57naSNxKj1z3982Fz5A0nzGOo/7AfMVGC6ZwRY+CmsuIJx5
 vgK5hO7CF9SqRgYiHFRmrIdnZTzKXiKAPNDg/JtKuXkVu/NHfMTIxTRWbglc+sj9lsBY/d+DCno
 rfT1d2iXK3eOVnMzTNw9LK1gIHtTyg2QWNw1a8IuE6l/80NmNFG62K3FVS6RMMFtPIu06T9D1Qw
 gPegndk3mcnKIyiaz1O0fg0/RH8y/EG+3hGykfx3Q6I5d0CBTF9LvAOW8N3GMnIozMtMmcqPWNk
 pSL4FncD6lkp6yA0SHpfOpdiJI8KkQO7EgetvrMi45LiRKaoIPriQUdZsFwNkURzWcrcOzUvf7Z
 fjBq+XeG6qjtNDhVxtN3E2RkcgP3cVZP45IOoglix8I6z2x0LUBtHiCjrpIDF+Uzv6p4yVe2qnv
 IfOrqz4DeMczDJE1FhTDYr3sYmw9rTPlawNdjzRG0R/HmcKy9NN/nyMlhpg2Yr0RSERnewHPH1c
 4XJBkYB+OJNUD6tLvIEZntx3Uj9CVVeCEgASz9cMzHbSp4LzgHOCYc+1dtIolyMA8IVBtkX0
X-Received: by 2002:a05:7300:d0b:b0:38a:7078:1c21 with SMTP id
 5a478bee46e88-38a9d0406f5mr9195236eec.20.1797829129084; 
 Sun, 20 Dec 2026 20:58:49 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:48 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 09/16] fpu: Add float_tininess_after_formatting
Date: Mon, 21 Dec 2026 15:58:10 +1100
Message-ID: <20261221045817.3069207-10-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-4-9724d5f78f6c@gmail.com>
---
 include/fpu/softfloat-types.h | 12 +++++++++++-
 fpu/softfloat-parts.c.inc     |  7 ++++++-
 2 files changed, 17 insertions(+), 2 deletions(-)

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
 
-- 
2.53.0


