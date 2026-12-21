Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4645606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pwI+P7EI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUK-0001xP-8m; Sun, 20 Dec 2026 23:59:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU4-0001iZ-7n
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:52 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU2-0002G0-FP
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:51 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso9506190eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829126; x=1798433926; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lG5bsoeMJkG2sh+zd1t89vmgc4a/gQtEnKislbJBdoI=;
 b=pwI+P7EIk2AUHg/bjoMfuOnMI7yzeSekBb50wr5vC87u7ATwCHerszNq+61ymbcA4v
 XTkjnYGASXPD8IMtsQfw4dy4foV3c6ODlsTX4oekWU906n9URgNJLVwEb92C51Wjv1/a
 RIaI7bZMc7+BAhEiO8EFEWZgfQeGb+gue+qKvLWhXTCYck/PIDTVEi8IJn3MqNAx1KF4
 GhhZWV00AJ6x1QGt0dg1Z5v7V+JzAzmc7gHSt4/Kj2BIVdQzjQPrqWkw8Bm2an9egpq2
 GtRSLJQP87tYdwWbjfZYI0/jwztbuR+VBAF3D8/WBt5oFYWs5716qS15G+WYTpcx5K44
 Kkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829126; x=1798433926;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lG5bsoeMJkG2sh+zd1t89vmgc4a/gQtEnKislbJBdoI=;
 b=WCMp9kCa2TWt5BpdyqUdyJgpnAQPjXSs4ayhdYH/c+7W2cKjHzjvteMh5gKIhGEWtH
 u8j11DN/SNq0PHxiCiNR3CC/JJlagshUPI/jeZCzs5mTYF3KHtoIyvjiJdqsbUenHscD
 AcXECsVyXfEMgqG/rbOhe962gX844nIkKWQj/AlE6C2yZxt99bJUWOSOo1aCI08BDSGT
 DMUv52Z31idifR1mKI1uF6zYRpAEGG23Q/5FA5LjGD4YRsc3nwImmuuOqMDtFmIWlJP4
 iBsXWiNey9FLoBIzITaPPYwllfg+VZ0uCLqU1SW8zj/40tZ9kLfPO+0LAcOnpgCuDceY
 TIHg==
X-Gm-Message-State: AB4q+uHJ2LJN7BuOHdklrJwI8hWiP/y87CB2Lq+VRTqi9X+cY/JS7V+t
 4shdPOu3Qm4aoLR1oORHBJMmTyTLdiPVPgDZe6DUdeMUpGYtINht+iPnYeYbK6mCN1kJwCNt5Fm
 8A+aKpwo=
X-Gm-Gg: AZFdTZfd+RuMZqwEVm02DqOUcdBPlx/nOAjfyiid4+7EHL5EIUIl57SO2Jc5DBnzfaS
 vBh2dSNJvK6VwKQZFPlszLzvWie06ovAjbnuNp1qRROl8b9G6zPETc+7D2JDZUxebF/WeuHjpVS
 NDKWPCQ+OqTNIxtwbx0ONMKiEVZEV2XNVLgp9WmYM/hpm2uMFSgOAIp9ylFpfVotizY6xO2y2dW
 R2qI7dNxV3ylTImHYbmHTdlwvEABm6iuEa42SC5HrE1EWwGKoxgu8tjbqXgwrjFnaVX7chzOUH/
 bADwOfdXwgTBzQYb602jOdqLrzw2rSrRsW6axH0WipCa3yQQyAzJobCbr9Msdg60kVhycA1WwLU
 0vQZxKiUX4q1KwbhbmU7fsBXNGISrvwj5HbJvVtXLkRAtQrQ6pvtqMMATeYK1qSWrVEmVEnuOYq
 3hPCmDLCnoVFt1q7bpnlVe9mP8QT7qp4QS1arM8wA9V2b2f8SHepHqUKTf1CnJLml5hlG0BoRHU
 ibNA9TNIDMWhnZgmR6LCy0uFf9GaTdtJreW4n4f5cBALAMVHCFt8CO5mPutt27iNhVj74/F4F8b
 0+H/52Ikmbt33/byHk2mYy4cUHB4kZdXKi0yRFdXoWqmnxck5oOZyELSBI1rMM141ri1Zft+
X-Received: by 2002:a05:7300:578d:b0:38a:3dcd:159e with SMTP id
 5a478bee46e88-38a9cfd8ff9mr8973965eec.31.1797829126227; 
 Sun, 20 Dec 2026 20:58:46 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:45 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 08/16] fpu: Make the tininess detection mode an enum
Date: Mon, 21 Dec 2026 15:58:09 +1100
Message-ID: <20261221045817.3069207-9-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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

Turn float_tininess_after_rounding and float_tininess_before_rounding
into a FloatTininess enum, and the tininess_before_rounding flag in
float_status into a field of that type. After rounding stays the zero
value, so a target that never sets the mode keeps getting it.

No functional change.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-3-9724d5f78f6c@gmail.com>
---
 include/fpu/softfloat-helpers.h |  5 +++--
 include/fpu/softfloat-types.h   | 13 +++++++------
 fpu/softfloat-specialize.c.inc  |  2 +-
 3 files changed, 11 insertions(+), 9 deletions(-)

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
-- 
2.53.0


