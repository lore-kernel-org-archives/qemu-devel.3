Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ABF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvGLMyy6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHe-0007G7-OL; Mon, 14 Dec 2026 23:37:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHc-0007Ez-3J
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:00 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHY-0002Jp-EM
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:36:59 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b5981c4834so3372817b3.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309415; x=1797914215; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XcsxBbU3Iqtk+uzY+ve2IY4PBYkXyidPId3dC0eyRFU=;
 b=WvGLMyy6VMQufKjloSFG/4tW+HRsGomS2kdIctwviomVdjUxx28O3jCw1gUQHV+eLx
 4NPCf4/kIjIRWBfguHklxvVqSftGPu6n2ZC2i0Wtj6fJEpT2wS1qW8TS/iuuYfvKFtLG
 OIPDr8wB4pOtqgcE38RJEolazK4jWx2PDWQaMmjFiA92pLgS6ZpOwx1vS8rgon7l0pRK
 EPdTXeJIRsrFk+q2W0fIwXi1SBVBTJSuwMMSF5YKQ3MVZEfINQcuqerEw7gmMDNBgvPm
 98SyiWjGZcNUFUp903cb2WkEntTNzfusyhf2FQXRU8FyzAxgw7YxcTBgmQI/FFuLx5yv
 0wmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309415; x=1797914215;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XcsxBbU3Iqtk+uzY+ve2IY4PBYkXyidPId3dC0eyRFU=;
 b=OEJXug7/xv6aSPwglU03zhl+7YNiUl3K/DK1uuJR6tTRGfGpTo5TYFTIsR3QW5u6LM
 UCTbsJnCSHE7s6vbbpyQM37rnQvXeOzCq9yFKmvgzjtCDlQ0LJRGiClkcG//T15W7Vfm
 nkhrRsthaJM3oOZcayDSEGM97T7bg+678Y9AO8LXsB5+2kU2sAxHvQgSX4DQUkSr7lIv
 qie/mFmfE6TAlFFmJMWwRTU+Z3mWZudh0IyP0A9VGg6jFY1V9WozT+jI7MYqLXRed7mR
 b0yWufRCpxRG9+aM/dnffcfqmyiy2F6hXXn+nr3LT/RwBVBODccN/GdrsrEbrj9CKCTs
 WgGA==
X-Gm-Message-State: AB4q+uFYS+K8D/th0OyQpwnz4v4SeEpNZghP9Ol3vqIARt6NlUazUEHs
 0jBIeL/6ISLVgEyK66bBsf8KU4X15a+Nkh2bNWQolDXsD+qJj6cR6Rp40LetoDL5bVE=
X-Gm-Gg: AZFdTZdsaQDpFqWkdfapl8iSrEYkOd1/jgyGth7WWaM602AlwcmvTfHJybrxFbQhO8S
 qALm2TT8Frl6FYNmXcQh17DlDaHwa8clbv6D0dVYwygyNKA528Dgr2pz93MMNIFThFVcUXNViaV
 VI7PEhuM7rb8fwRXQwEZlgtaMJ1cwp709+HoGQ/L4+31qgaZ7fX6X6EUd7Y77bG6PmfQqqWmIie
 sGTXqByLhg7cxumrda6pl+bdM7LiIyYAynGdXgXIJ4hE1SR7k9TjJERSPW3BJmM1/DyG2dGQ3Nu
 3laDibyLmEMNVnxnDTRTDnE72u8aARROq18+o6OIXa035PQyVhJFQPoH6mLQepd/wi4FCUbXkXg
 8zipy1gHGOBHSLxyZM052Rp+tqSwcy37P3jNHcOnFJz81ak3JWzr8aXYxUgrwCPEZAnU3IgE/iF
 iJqFqIA3de5FpcXHmomBI302yCGET9Eeh9dqBrSbLBf8aK5XwwC6zQy01f/1cel6yhj4K8Uzj8i
 NtctjVoPrj9sxviyElGMUct2Z6iEdFNqQWPdP522RA0a0QiWaKPMw5l+r1Ah1myMMxYviy88wuZ
 4YpiEReAKPzvgstZ97RWkRbcxTv9j7bc7eFi8QFDRqDh80ezTq+eyzgfp5fB1lh65LT8n3WccmX
 GgY0mQzLLWgZll9YN2basw7hQh+/CCHwUcjWg8LrHXg6B9XGmI9ee6EAW2gElDAI=
X-Received: by 2002:a05:690c:6b12:b0:8b3:549:b097 with SMTP id
 00721157ae682-8b77762aca3mr44375877b3.60.1797309415091; 
 Mon, 14 Dec 2026 20:36:55 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a844d2ddsm3760827b3.18.2026.12.14.20.36.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:36:54 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:46 -0500
Subject: [PATCH v6 3/9] fpu: Make the tininess detection mode an enum
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-3-01a5c85b22b9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3524; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MuM5ENR2hB3c4AeguXArD03TxKhjXbxlP7GZXDWIOhA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt+xufLRQ7eN5ZLTsZ9rxJwWvdRa4a1S4LZmyvYro
 a6s8pOcOz6wMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaZbYMPx68/71iTl
 XF2Z9xfRb+p9YJpMZ9yRa9IHw3IPaITlm4ISPDprWbj6xq5yurPF/jdLxjdU2O7uHHmRYL7z7js
 /vVMFuHBQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1131.google.com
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
float_status into a two-bit field, so that a third mode can be added.
After rounding stays the zero value, so a target that never sets the
mode keeps getting it.

No functional change.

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
index d7f5303a6b..c63a92b0ac 100644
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
+    FloatTininess tininess : 2;
     /* do we detect and flush denormal results before or after rounding? */
     bool ftz_before_rounding : 1;
     FloatSNaNRule float_snan_rule : 2;

-- 
2.56.1


