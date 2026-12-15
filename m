Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F53606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgFTXsdu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHh-0007IG-41; Mon, 14 Dec 2026 23:37:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHe-0007GL-RH
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:03 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHd-0002zb-4D
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:02 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-677bc4704cbso334159d50.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309420; x=1797914220; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ab/DcWATYj78iZAkkjlpKQzo0KpTYnEOEEBDCkJqADA=;
 b=WgFTXsduwPRBQqkJjXdX3KhIxtERH8sC6/t9LtRyc9mSrGTroUNvyRUd7lUscADw/a
 2BG/koQ/ENe+1YZeSQC1IGBvNKbLiIy87HL7MMjiYtmOmvRxxfNjOUX6XAKzISt7sKVt
 FvT8l4rNSYfE69oZMVNb2LzJNYPClMfhYMsKsoxZx63noI0jogL2t2rtzOfypzq3fdBV
 f5Rj2HgKU87E+eegJ3nYn/V8Gg0sm+1OeKcLc/6Tj/zgRB3x6SWRaoYx+x7P3Wz6zipn
 mRIwBkFDa121LVwa4svhXdvrl8H6/See/ZDQh2I/fS9sw3e8PqXJZygjN0IzlDQqEYm1
 Zk1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309420; x=1797914220;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ab/DcWATYj78iZAkkjlpKQzo0KpTYnEOEEBDCkJqADA=;
 b=v6wUu0pU6GyaLcp29jYABFKLz+Chnsz2bVn4lI/KxrYnkMwxQZy1c1GS4nbgI585Yr
 d0uFvging60jIqJOL7hfDRdsT9ELz8IwjIw3ZdztJkMohIKOJVdfcN3Hr/lYsXZ9XHuz
 dKiSZbgkTSAuUxk8TiMnsM0C0UWb32OmhW6vtUdRiPpOFznMINyjt02BRclw6Q6kXzXc
 hJ5jP7UNgyvkS2CYSxonFIu/Q0z6X/MzXL9TIWaLuoq6QSDHSA4nqyYMkbsgff3qCjYQ
 XFOka+bYVO3TE9GeiCBKF7g+W/EWqX66pxIViM/sBbWV4JUGDih3wxA/YuTc8nSGxh12
 OeeQ==
X-Gm-Message-State: AB4q+uHLvPvDPF49LHHGmWDceTmW6jyMWeEr3O02AopUwrrqipHoWSaY
 gSlZIWiPG0le1+0555524Ub30htFZzLVBmH5SbWU7UFeRfElFmHha2GrtaghFt9T/8s=
X-Gm-Gg: AZFdTZeZKT6Q0INCSjF6WNXNoz4JSN1sRviCuikJBN2QJP1hGZEJXVwCWeSDEVUlDJd
 adlt5/0bYX4vDkRhmVcnEEyv1calty3+ghbut6aV+g0Pc+6yUrIhfRYltSwa6iwd3u4/lLPYYaS
 kx2EsnbfZscXHXF4ImUoU/s/JYSxob1I1ZrIqUtrKtTefSwUIuJkvEPBheUiuvZt2JhOchobXfk
 pPArQHQK7hzp+omXf6Mk26vsWT31mTX87bxHmpNYOc1Wvp/VoyaN1gVGRwrainI9C6YoKbeUM0R
 l9uy0c4Pr0juZlDptHbEQopO9ABMU7Wl5HJcd73Ap1R4/hH7OxhQRdJs67QZrz/jGDx2cH8LkPF
 5qCD+cYvmy2qgz9tb8Y13rxLEsWWXj6ZBaKKzkBR9YARWKc2CTD7ReihXgkNpSL3zzTIkKVeEUD
 uY2ceBo4ZlhoTZemahRto2lvEbHd68Pc5Kd+bLggh5l6jJhdqkbAcbKqRFEKXtDKmSKhZMhYQUg
 BLD9shMORLgmFQopvnmnlOIqKZ04zsjVvrqIlI8FJ6g/y6Fy7GiFMk0oMtENCrHtOmmqe8Xbd1O
 hfQXnkkFMVvqoZpsebK5YzcWpDaB2zXrhmBPzGU8CgfCZT2rkiCzfIZSSe0H2ieDa/DPOo+7HJn
 dTQrgdEexY4fqrRaVxvMsG3vUIED54lVb0G2Upi8UstPEu4Le9ef5inRxt/yN+rY=
X-Received: by 2002:a05:690e:4104:b0:67e:5ac:c732 with SMTP id
 956f58d0204a3-68067df62e3mr3106861d50.82.1797309419881; 
 Mon, 14 Dec 2026 20:36:59 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8433823sm3763617b3.14.2026.12.14.20.36.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:36:58 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:48 -0500
Subject: [PATCH v6 5/9] target/alpha: Determine tininess from the delivered
 result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-5-01a5c85b22b9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1925; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=k9UXSvrtoINZfnnRC+mRrEXN4maC/JVXFot8hAkAgOA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt/9xJm+72S369bzj7+9UV0XwF8ZLDvjVlt+5RrLj
 /M9Qk5/6/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrqn4z/DN+68wWVW
 Ylc/jFQedtP370cJx5969neo3p5YLCkFubGhIY/ntu7ZpxtOHnggPqG+p7BEV6o/bWP14r77U37
 sbx6N3PTDgB
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb136.google.com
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

On Linux, an operation with a denormal operand traps for software
completion unless DNZ is set, and the kernel's math-emu detects
tininess after rounding (Linux commit b74843b38da8, "alpha: determine
tininess after rounding in the FP emulation"). linux-user does not
model that and follows the hardware for denormal operands too.

Signed-off-by: Matt Turner <mattst88@gmail.com>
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
2.56.1


