Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508F0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPZYHabC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboY-0006kP-DR; Tue, 15 Dec 2026 18:20:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboV-0006hv-QN
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:08 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboT-0006Hw-L2
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:07 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-68093fbb824so1253629d50.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376804; x=1797981604; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G6Olq/IKiYATChuUPZvsKfeopIEkDM+ev7dwQvFJg+w=;
 b=cPZYHabCJcGUQfjYZZIv+9saNntBANQMUBQYkO4ALXBBsuAvO1dExZusk0mZ7eO6TF
 H9pXy6omkGpgJpAGYOp338FO/KV7XQYEl9rRFizoCbFLSzZ9O8rKVa6ayjq6XoU2RGxr
 TnP/aHlmkQImTAJzj2Ijox0MvNOV7jNTwzY+q0hVsMPIZhI2JxADbNJWh1a6sYkoD9LN
 wYX8DAKx6WC3l++qg0kbpn3cY4RbXazY3bZHQ35CQCEtjtlXgsb0/9LBkKGY3obePA+O
 bw76uHb6S4A2P0HFJoKEobkUbhiAPmOv5BeufllPjkgSnxTsRXGZbfJMnaMcqV9IbCWd
 qL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376804; x=1797981604;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G6Olq/IKiYATChuUPZvsKfeopIEkDM+ev7dwQvFJg+w=;
 b=BfPVGdhK/ZSD+Gu+coKxMB+00hF0Rv0UxjHR+5ZvFYhLr1yLB/FHhYsLMIakR02Jo5
 x/r2ELCazAGqqkG+NxTHsbb9RPMTcupYcIRGg8Vn0Z+5ZoXcbdTrCnEzx0+7nmjBvAsA
 uRUtzfQflNV7eclnI2pBL4ocsNOdSM21ezX1LqgbQUabTMity+m3Gd0zNmnkNUHm6o41
 yIjBpUmCr1zhctsF2Qu3Af1zT9TKW9q+gkLt35p4lt2gLBVO3kOsHIei/5tClfo/WYMj
 jXZvN2UdFaO+NIkaLfhY6Je5drarvH9VvJ53SBtjlvufWQOOO0uLmYWgnfr6xspi4530
 mtdQ==
X-Gm-Message-State: AB4q+uEKfdT+a++zIvES06vpihP0SFNs2c03Q+piNjdi9Y6xCZdfnAeD
 qA4WP+9BB1/RDzJhob7v13w7KC1O5h1G97L59fN6JgRBZGjx92bqs5FPQ38Rm1+1e73KoA==
X-Gm-Gg: AZFdTZcgtT51LfGmIBOuHnjJMy+dKZC2NAsg+ucSLS7UfO3LdVqlYFdoI/i5xM/EzZZ
 wOAEJSLsWcPu5mqOwApWBjwIBR2HOH6yAuON7Ce5+j8iZ5296eJiwgf64+sSMsP3xwyABhrBmUV
 m/RfrcqiS6ouwGrlUkT1F6w5sziXY6rtOon8alrMHCT1rZ9TFUPB+SA2WAU8/RIk/NiKyd2UKr6
 ibKqILDmQikcCwr5nE1CnA4MIBXQZLdtnPgxeG5z7tb9VjTVDMJsDXNP5I2AfFaVJfhlad+b6zO
 dvmOSPSUlieJSo8EaqL6rJdGcxFKRXViskV8VpU7uYVt5jaJBBbszHV6iMtWGYP4YuJR8o4sYT+
 XpmplXUdfdqX+MJU20ym578+TjNDItP1ty1kRGUYHiB9y7JqM7y3ad0usak4kPZgBktJu9TGMxf
 1ZAZX0tXwTHnhSRA9ja6NlE3OEf8wVFyF8rVTdpJmMaSTBu/cMr5ZrpxJ9U9Mfj7vtEDK9dG45n
 5la5uzrKx8lfTAk1igpTQtndo3iIYAX0Azv6+qqTl3jHSWEuQPC18/K1FX7A1kMB6RzomoGiTDM
 Kd6xvinTYvUHiksn4k1yshT5ow2Oubd9E2TmCkr5ZFr495KYX91cixSquIK1W5MfwLdK4ybxM+d
 0kVcRWdqlC6wXTFRCJKytTrFaQP9WC3QkQ1IxyjVG1PGiusl1aUiNrUGCLkHFDHOa
X-Received: by 2002:a05:690e:4894:20b0:67e:c948:108 with SMTP id
 956f58d0204a3-680a59ff9e2mr106473d50.20.1797376804232; 
 Tue, 15 Dec 2026 15:20:04 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095362403sm1275116d50.8.2026.12.15.15.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:03 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:19:59 -0500
Subject: [PATCH v7 03/11] fpu: Make the tininess detection mode an enum
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-3-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3557; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=N/zbo3VBbwGgPfZuB0Dh6RHZiC56roTEJvCXPNLaLpE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8sGBtyPOaJ9VOlOyBQpm1vfT5wVjetv26pkOf1hk
 7OVt9ONjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnm5jmG/5n27Bfa2U
 Qux6VeXWXiNPfFkQmWM3na/Dx3zfzKmvzj5AFGhi69s1Ubdt6qNZ5nk9PFKjLfaZ3p3z0zDz/7v
 aqw989cJl4A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb132.google.com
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

Turn float_tininess_after_rounding and float_tininess_before_rounding
into a FloatTininess enum, and the tininess_before_rounding flag in
float_status into a field of that type. After rounding stays the zero
value, so a target that never sets the mode keeps getting it.

No functional change.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 fpu/softfloat-specialize.c.inc  |  2 +-
 include/fpu/softfloat-helpers.h |  5 +++--
 include/fpu/softfloat-types.h   | 13 +++++++------
 3 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/fpu/softfloat-specialize.c.inc b/fpu/softfloat-specialize.c.inc
index 8b765ef623..916a390f21 100644
--- a/fpu/softfloat-specialize.c.inc
+++ b/fpu/softfloat-specialize.c.inc
@@ -81,7 +81,7 @@ this code that are retained.
 
 static inline bool get_tininess_before_rounding(const float_status *status)
 {
-    return status->tininess_before_rounding;
+    return status->tininess == float_tininess_before_rounding;
 }
 
 static inline bool get_ftz_before_rounding(const float_status *status)
diff --git a/include/fpu/softfloat-helpers.h b/include/fpu/softfloat-helpers.h
index 8df0273132..af3be94680 100644
--- a/include/fpu/softfloat-helpers.h
+++ b/include/fpu/softfloat-helpers.h
@@ -53,9 +53,10 @@ this code that are retained.
 
 #include "fpu/softfloat-types.h"
 
-static inline void set_float_detect_tininess(bool val, float_status *status)
+static inline void set_float_detect_tininess(FloatTininess val,
+                                             float_status *status)
 {
-    status->tininess_before_rounding = val;
+    status->tininess = val;
 }
 
 static inline void set_float_rounding_mode(FloatRoundMode val,
diff --git a/include/fpu/softfloat-types.h b/include/fpu/softfloat-types.h
index d7f5303a6b..9805f263e5 100644
--- a/include/fpu/softfloat-types.h
+++ b/include/fpu/softfloat-types.h
@@ -129,9 +129,10 @@ typedef uint8_t float8_e5m2;
 /*
  * Software IEC/IEEE floating-point underflow tininess-detection mode.
  */
-
-#define float_tininess_after_rounding  false
-#define float_tininess_before_rounding true
+typedef enum __attribute__((__packed__)) {
+    float_tininess_after_rounding,
+    float_tininess_before_rounding,
+} FloatTininess;
 
 /*
  *Software IEC/IEEE floating-point rounding mode.
@@ -333,12 +334,12 @@ typedef enum __attribute__((__packed__)) {
 /*
  * When flush_to_zero is set, should we detect denormal results to
  * be flushed before or after rounding? For most architectures this
- * should be set to match the tininess_before_rounding setting,
+ * should be set to match the tininess setting,
  * but a few architectures, e.g. MIPS MSA, detect FTZ before
  * rounding but tininess after rounding.
  *
  * This enum is arranged so that the default if the target doesn't
- * configure it matches the default for tininess_before_rounding
+ * configure it matches the default tininess setting
  * (i.e. "after rounding").
  */
 #define float_ftz_after_rounding   false
@@ -427,7 +428,7 @@ typedef struct float_status {
      * Items that, in general, will be set at cpu realization because
      * the behaviour is baked into the specific hardware implementation.
      */
-    bool tininess_before_rounding : 1;
+    FloatTininess tininess : 1;
     /* do we detect and flush denormal results before or after rounding? */
     bool ftz_before_rounding : 1;
     FloatSNaNRule float_snan_rule : 2;

-- 
2.56.1


