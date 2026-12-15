Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92087606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioja86+h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHg-0007Gp-1d; Mon, 14 Dec 2026 23:37:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHc-0007F6-PF
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:00 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHa-0002gy-UI
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:00 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso3479887b3.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309418; x=1797914218; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JiuF5I2UNiHkWw0YvdGLoKzw9yiT2xWvhKB+mIjSEag=;
 b=ioja86+h85ZMO1EG3AuKz1cazkSfTjn7zd01E7NjF3TVAXoIktHFoy73aY7r7nmDjW
 CGDyLOoS6vgqJIMyfrGplP+TWW+h9SSAf4MRJEyIeBltXZ5M7NiWccHuJkp2KkUjA7ct
 wa4W/XKPavRiuYoyQiaSMumJpIFP7klnLBpBj5k5zb9khvMPn/txu7WsldH6w3xHXRcu
 tdHWk0TeNPkkrbmG+0csAA1imyJ1UHdqJSkECx5UJ66maukDBMEg4XIylXfx4sTYo9Ll
 dhOQL8xIlaLpQy+YXPIGZTx8A0q5foujzWcXc33O+WA2LYdVGktpGVMAdPFKHzVkNN1K
 Sy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309418; x=1797914218;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JiuF5I2UNiHkWw0YvdGLoKzw9yiT2xWvhKB+mIjSEag=;
 b=BATn1aCmyjvRHYrsEiX1gEIpm9bRmZygD6Jwz+zFsT35UoMZ5Mj+b8J1Ds2PbyTkk8
 PZvDVXCHcqBQgQE8HkrkTZfAitnVxLzuK1C9auaoEaEByf6AMwQeyBxUUeeSwd9VZYZU
 OIMgz1txMqSQ/z9LEkDR+0EkkoR9JToxyvD2v1/YBvDWEvCeyqkugYDHMo1QtlMCsrs9
 uq73YKcmPfvW10RiqsglZZRpJi+frzEre+G6hOBxQxmZb22IsTJcU+dzVTYc3vxupUHB
 261FzFjc4zCTGf2pDnJDNNr/DOUFzN0XUzdM+Fq6T5+9U6+ZO2KB8duFgkUU7wqFSsyB
 6eDg==
X-Gm-Message-State: AB4q+uG+QDUUEDF4a6zhjMI8KBVuSZOyN+kJK4WNSKM+SEcUjMyg2usK
 tuCMhkJZNHxKylpmJTka8f3XNrPt2Izg5LhEfmW8Sr80K3Dz3XbKQnbHrmGp8m1mte8=
X-Gm-Gg: AZFdTZfCbULyb/DkPq7TzdamNd/C6i/Xy7EE9mH+d9/nN5iOmd5jnANxI55Y5KHjaMU
 PWQ+wGOnY0/D1OlJQoa7nihydnG5MUF+doI8DKII5t1lfM7i5SOFffVYkCnGFRKLi84UxkOMUkc
 gdgVX4Zsmjb0vKPsguvDgx9rr0YmkaUhflEZHDOpsSJV60OVWAhOOfqn5CSK0eKu6WzmGEcH2Sx
 oy/9EBZbUY29XXXe5MquW0cw0jHA2QFLQRS//T2usD5AD0zmKNrI6cKhTCBX6tGSl3GlO0jy11Z
 hVp1OTKCyNsLu8e/t5OvKH+Spenwc/hTAzGyL2jZhw3DfA+OkOvBHqOoWTWyAqFnoyck9O1XXX1
 D2iI2TcTjetp69Pjn40L5JwiLhkWsFFfqpSzBey/WHsoMQ9Xnn9h7BaLYKRvTkqVRxrHQsIt/sA
 8wg5OKxI3zaXKIvZPh6F8F8ZxUWRbOaLWoJKa1bqNPhuj2zTfBjlEubLbXW6bS3l6LjmAfznj6v
 d0JMXa7XjKwY/QzAuVvif0DqwZ9EPKrA+jimXJnQJN7C0QObEG+DpOEMRbYHw/2AiIxP6fXRzDK
 +O4wzpV3znXyaf0vZHkVAmUw/HO/B4NbyuAsO/ft71dsvQ2ohElbbnuwR6AdJxaTpZzbUVxSjV/
 26y8hN+wWvDyTqufFrztCLni7sDbMdn50D0keHad8NTrmhHTSdOjf/zFQaM3CPG8=
X-Received: by 2002:a05:690c:e298:20b0:8b7:5954:a729 with SMTP id
 00721157ae682-8b7a534b78amr3977267b3.2.1797309417670; 
 Mon, 14 Dec 2026 20:36:57 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a84338bfsm3749527b3.7.2026.12.14.20.36.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:36:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:47 -0500
Subject: [PATCH v6 4/9] fpu: Add float_tininess_after_formatting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-4-01a5c85b22b9@gmail.com>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>, Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3632; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=8IbKJL2SaS5pPiiXR9z3H4RirGIVCny/dmc8bu/Zum4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt8xFXy4svibzbPW15qLr/xVP3bALNjQ5OqnB7w/c
 30/78hU7/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrincz/NN5NWv+e6
 uL/Vui38qFn1nQ/iL7bPuR7ZJJ+7QTPHNr5eUYGb5v8mVbYsbVY3qr5gnr9SimE1NztrzmrvbS7
 j13sO/ELmYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112a.google.com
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
rounded, denormalized result in partsN(uncanon_normal). With
flush_to_zero and float_ftz_after_rounding, only a result delivered
below the smallest normal is flushed.

floatx80 keeps treating anything but before rounding as after rounding.
No target that uses floatx80 needs the new mode.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 fpu/softfloat-parts.c.inc      | 7 ++++++-
 fpu/softfloat-specialize.c.inc | 5 +++++
 include/fpu/softfloat-types.h  | 8 ++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/fpu/softfloat-parts.c.inc b/fpu/softfloat-parts.c.inc
index deb712e092..a704a3a39b 100644
--- a/fpu/softfloat-parts.c.inc
+++ b/fpu/softfloat-parts.c.inc
@@ -426,7 +426,7 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
         bool has_pseudo_denormals = fmt->has_explicit_bit &&
             (get_floatx80_behaviour(s) & floatx80_pseudo_denormal_valid);
 
-        if (!is_tiny) {
+        if (!is_tiny && !get_tininess_after_formatting(s)) {
             FloatPartsN discard;
             is_tiny = !fracN(addi)(&discard, p, inc);
         }
@@ -463,6 +463,11 @@ static void partsN(uncanon_normal)(FloatPartsN *p, float_status *s,
             p->frac_lo &= ~round_mask;
         }
 
+        if (get_tininess_after_formatting(s)) {
+            /* Tiny unless rounding produced a normal number. */
+            is_tiny = !(p->frac_hi & DECOMPOSED_IMPLICIT_BIT);
+        }
+
         exp = (p->frac_hi & DECOMPOSED_IMPLICIT_BIT) && !has_pseudo_denormals;
         fracN(shr)(p, frac_shift);
 
diff --git a/fpu/softfloat-specialize.c.inc b/fpu/softfloat-specialize.c.inc
index 916a390f21..bbb35f847d 100644
--- a/fpu/softfloat-specialize.c.inc
+++ b/fpu/softfloat-specialize.c.inc
@@ -84,6 +84,11 @@ static inline bool get_tininess_before_rounding(const float_status *status)
     return status->tininess == float_tininess_before_rounding;
 }
 
+static inline bool get_tininess_after_formatting(const float_status *status)
+{
+    return status->tininess == float_tininess_after_formatting;
+}
+
 static inline bool get_ftz_before_rounding(const float_status *status)
 {
     return status->ftz_before_rounding;
diff --git a/include/fpu/softfloat-types.h b/include/fpu/softfloat-types.h
index c63a92b0ac..63f882439a 100644
--- a/include/fpu/softfloat-types.h
+++ b/include/fpu/softfloat-types.h
@@ -128,10 +128,18 @@ typedef uint8_t float8_e5m2;
 
 /*
  * Software IEC/IEEE floating-point underflow tininess-detection mode.
+ *
+ * float_tininess_after_formatting considers a result tiny only if,
+ * rounded to the destination format, it is below the smallest normal
+ * number. After rounding instead rounds as if the exponent range were
+ * unbounded. The two differ for a result that rounds up to the smallest
+ * normal number.
+ * floatx80 treats float_tininess_after_formatting as after rounding.
  */
 typedef enum __attribute__((__packed__)) {
     float_tininess_after_rounding,
     float_tininess_before_rounding,
+    float_tininess_after_formatting,
 } FloatTininess;
 
 /*

-- 
2.56.1


