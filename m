Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9DE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=preNOzAs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHt-0007Ml-Uy; Mon, 14 Dec 2026 23:37:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHq-0007MV-Kk
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:14 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHo-0004iJ-6U
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:14 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67bee1f693bso274363d50.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309431; x=1797914231; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n88gWJUPtEGbMWAiYSYD2yD3N/vBMZ+FobHKvYgbwZ8=;
 b=preNOzAseiumKFxmGDu8igMB7Sa0oysqS3kn9Pr6jIGcgmy01sE1e5wmTFWDw+cr4H
 BDj9lHSYAuhYE/A8nymqDfWFNTaeh3HfRjLzk8WjBqjhpbhIPdZILfN2JWxV1O8JhpiD
 KL54fZkdEyHpfbt+5JZkVhDTy78pmKZNDWCx8tw34BfC4yXiSTiuS9x31jHYImb3dgwt
 f3Wo+VHQc+UzjOm6YW0UQdRS0hlo82jkazEkhtACREwJJPAmG7a5Bqsr1/u6y40tnELs
 hsRn5nCY/EOpMHOoDn+ukBUMPjzfUdDSTEy9bik3s/L/ptuvuVlO1H/oto6Z6/7xdXuA
 X6Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309431; x=1797914231;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n88gWJUPtEGbMWAiYSYD2yD3N/vBMZ+FobHKvYgbwZ8=;
 b=MdCYUIzWG6lFWCU+mmV5FGZ8MwEG/S8ekfvBF5ejRRkDqgHHqSgSYYVE7PvxZweGRk
 mZ3D93JgEZse5uiFU/+Q1zRGXSk4ePPjQZhzotifm85Mjd9eQejoPjTfMbFM0E8cGz4h
 n/mVRF7d003BehSwzvtjrsoWmBLJtkj1F6k6D4uhdvt3Hjc1ktJMbXeOtIH8A9SxyewI
 kOBAWpaAycuobTo2XHpnXDCNUluNaALpIv2utpNJoMFDkWGngst2COwDG1GcoSQ6GeeG
 Oa3+ucQQUNXMDpSnp7SnFdocCBECRd+gCt8jle91AmN6KkVnZMxkVua7Pg3r3bAIpmeV
 P+LA==
X-Gm-Message-State: AB4q+uFq79HP9pSekqgAQkBrKMhtPVHO3TGhkRftoNrZqm7ufmhOD+vX
 pI0NuL3/7bGtaW7TdO7DEI8Qz/G0HbDgLb+6/2FdArNu2PcTnZ5QUgkVioNLNZk7T9E=
X-Gm-Gg: AZFdTZcGqOiKze9kjMtBHgB8uvkITDGncJhocO5mBR0ZRJg1UJkzugQ2V7tNoiUETlw
 bma+qzwOgEl30bZvE9UXyu9EK/MTaiDFrOOM3+hj04HIF6roc0MEhC5sZEwjm4eCfkeFkjgdPUB
 D4CFPINTX6XceWJBakm4flNnGvnSJjBOpuYtnMt8CiJTNb0EA/ZNJ0GDYoz5FWSkb6GsBee/CCa
 mXSSw4z0Ixq5kpHGiOpdca6d4MHa0uOn7EutzOKtn0IFHK8r6ILDn66P5XX75NevkBcnvwaKYKg
 Imvqw6y7WU3sGLzpuPjNjXmEsUiohSGWk0zr0NSZWqP4hEcgJAZm6TZ/R2wmpj0uVT/5era8CKM
 vwtRqI35X96zsqSLxC2nRDzLR3j+EuZZjCUXGYvKBuKFV/1C+ZEjSDSDKZqccmq9BFcfcVk7qpV
 k7sPNpg/mHnr4cMdON/AV91Gwod4VUBQFUC/baJ8gfSkgwshv+MuHnrWlUdSgVPkc1Jzuw9zIGP
 +BPNokxu1zjy/QFcD00847DBkrqSIx1i7GX0SQz7mr0sYhTp6gwwd8ipZKnPqy4Ts5wn3DG1M1F
 jnEKSp6H/p704rtJFQNzV7PmN88RRkbuyJGQsbugCiZNvfShVFKMsBwwL8NQ4flqUaTjyI7fExF
 CH9jiTOCR7zlAZuSDTxtFWUnvWxPv8NG6PlixQ1cNQkOUd0cGzXLq4DLrEOCVSoA=
X-Received: by 2002:a05:690e:150e:b0:67d:b299:df5c with SMTP id
 956f58d0204a3-68093c3aaa4mr298188d50.22.1797309430921; 
 Mon, 14 Dec 2026 20:37:10 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a84338bfsm3751407b3.7.2026.12.14.20.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:37:09 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:52 -0500
Subject: [PATCH v6 9/9] target/alpha: Prefer the NaN in Fb when both
 operands are NaNs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-9-01a5c85b22b9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11574; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=W6+YpbYHWRntSg7zaihpQWtmOPpAxTDXt4nMgq20K/k=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt8N/VXx61DZPsvfyzYuc//foS7xRuKexxznubsMJ
 Rf+nS7+v+MjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCuWejI8M/QaE7k4x
 mTJrzZqDN9m+OMhzJ/BAu2fs0QeMq7yFL+8JbpDP/jVbwtLYqc736Q6zpXG6gkcjdy3+4lDYe9d
 aedPWWd0cwKAA==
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
---
 target/alpha/cpu.c              |  9 +++----
 tests/tcg/alpha/float_madds.ref | 56 ++++++++++++++++++++---------------------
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
2.56.1


