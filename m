Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CAB606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yPcSxZU3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUR-0002G9-0w; Sun, 20 Dec 2026 23:59:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU8-0001m0-RO
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:58 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU6-0002hp-F8
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:56 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-386bd881d39so8178210eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829132; x=1798433932; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fDEF25yqnMSG6lCl1ED0YqM4h2a6LKSIXCba6u3fy84=;
 b=yPcSxZU3Zi+tISMiDhllW/F2WaXY30JJvM/lDTw71J+iIJwN4TkP3drHFOG+mRWM+b
 E5JXITrISYdVk8qybffvid7s2dxrq/OlkFFDVBGpTi4yp/YWYFeMuimwB5kVrDJA+LOl
 DeF06F6IzbyRpiVzmtWdrYqGIu4HE3C7rnNJB1xG4kJ7FETwkE3z5uu3NAvlwVsc0Sqt
 FvBas4bu1nEOprHQmIpbDOdS5iPPuvnxycUw36ht8+Tai2ZNC2QcctKRpceYI13FFk98
 dRyxgEoL1jCWFo8qGbXovDo2I1rtr5CGCy7z5GgXn5nJWhP09MCnn6EZlX9JNztBeFOd
 N7yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829132; x=1798433932;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fDEF25yqnMSG6lCl1ED0YqM4h2a6LKSIXCba6u3fy84=;
 b=0rGhcqL8tgzSntGLrWnHBNKfAHrJ59f61J5KFTYL6/yDdeq1cCbyceIJFHXCoZYiqk
 LJ11QuerC1ruA5U3TJCBaCx2AdiXEs9F2KfKfx5aHZzQAU8h9TL+ad2VBzM16OPdMJVh
 du2yD8Znt9mX+elUZtBtVX6dMhMNMXBMIl+OZM6tBNBmwDfncnsBvSIGeZIQoNDRZDK0
 ojAmpqVQ4SDqpLrOIrcEBmkGGhAvsBbBlA4AVgo9FdHJll30iYX1D0H4d8qRubb9tk2/
 PHpDgtxoSPhx1JavpKTIF4rZOXUFsu0jupTeL2mj9lZAw3lm6DKK3oj2uDsoIWre2iVI
 e0zw==
X-Gm-Message-State: AB4q+uGqVHjlCwPRI63P3qf1o8nb+Y76CQxd/eu1klw0Pm8f0tvBvCbl
 PymZDhD9hJhUaavrL0SHmuhYqEuF9LJNifExuWlpVrq2ZqFAYuZ5nbonGoRCtnQVWc+2VV/7uFM
 I1AyZNe0=
X-Gm-Gg: AZFdTZf6G3dgwNVjBa8v0gzFqakEwNW9hRVFByAqz3XeCjubqOCMCyETlECY5d3T+6t
 FTTiS+8W3JcBClpV7jCnEq7IW81bxvgwW0/8ctXo4oS+lkASrL6b27ED90a09AAWOmMcuz7CHG6
 /9nDhL+PUKt3N+JrCMkhiLUhRh2pyXzLV/B4NPY4Mcfz7hjJLg24/MQ8T2DyC+g+rCtw/A3tuUS
 1rMNYqTmcT/nkW/OY7O+XGIMAbhtS0aDd2xPzMK1xF5y/0zas5IDlJP3QlKPCI8pvrutd8D9S2N
 f/ScjZe6c5IvjCwipMGM4itNr5Phg2AuMwnEXAg5DtnaaT2RHbeDZFu/PIN3Oqjp9igyFCQnfKO
 75I83Y7Slc25PeG63Zhx0iG5b6lAo1V9KyohIYdsNwNhSI//MaBeBmAZcwfsk7TpH8QiugP1Hi9
 CrY11DEXY3uckqB105vDGBl59K+7UPoWvU+7uhu0OyD+kKFEQQfJ1dWoIINDp3Keks7/gvvefCl
 dC3P6dc6A+RZu8RRnHXwiCTfaGWc+RcGDH5uEMltbabRGo6MQsR8Vpzruvg96cNVXz/gyIfVaOg
 GCizg14pzi44FIVAHDR1VWYhee3zjMc9jStvdHgD7VHAJKAvCbamRhwvMJwi+ZFR/ET3j1vi
X-Received: by 2002:a05:7300:434d:b0:386:2184:42a7 with SMTP id
 5a478bee46e88-38a9cf401cdmr8107330eec.10.1797829131581; 
 Sun, 20 Dec 2026 20:58:51 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:51 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 10/16] target/alpha: Determine tininess from the delivered
 result
Date: Mon, 21 Dec 2026 15:58:11 +1100
Message-ID: <20261221045817.3069207-11-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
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

Alpha raises underflow only if the result it delivers is tiny.
softfloat implements IEEE 754 tininess after rounding, which rounds as
if the exponent range were unbounded. The two disagree about a result
that rounds up to the smallest normal:

  0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024

The binade below DBL_MIN has a finer spacing than the denormals, so
with an unbounded exponent the quotient rounds to a value below
DBL_MIN and softfloat raises underflow. Alpha does not. glibc marks
math/test-float32x-float64-div as XFAIL on Alpha because of this
(glibc commit a32db99a38), and under qemu that test unexpectedly
passes.

Use float_tininess_after_formatting.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-5-9724d5f78f6c@gmail.com>
---
 target/alpha/cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index fd099c8e70..df985412de 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -220,6 +220,9 @@ static void alpha_cpu_initfn(Object *obj)
     set_float_2nan_prop_rule(float_2nan_prop_x87, &env->fp_status);
     /* Default NaN: sign bit clear, msb frac bit set */
     set_float_default_nan_pattern(0b01000000, &env->fp_status);
+    /* Decide tininess from the result rounded to the destination format. */
+    set_float_detect_tininess(float_tininess_after_formatting,
+                              &env->fp_status);
     /*
      * TODO: this is incorrect. The Alpha Architecture Handbook version 4
      * section 4.7.7.11 says that we flush to zero for underflow cases, so
-- 
2.53.0


