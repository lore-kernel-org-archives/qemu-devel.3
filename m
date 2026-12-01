Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07C2606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Gq6b5v/Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQII-0007E9-T8; Tue, 01 Dec 2026 11:01:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQI8-000780-O1
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:21 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQI6-0006m1-GR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:16 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f020d0169eso59592645ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140873; x=1796745673; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cyXQNmE2DqJhuxrdBq7udan4OC1vbdGnIzXpNemCrS0=;
 b=Gq6b5v/ZMDiKCXlf+ORL0VHdFLidYiRkdwbsYk9AMBQMr3uRDGl+F5ePx2Q9j1vc6d
 dicS4R07PyLzY19vHCF4wdY7+xqnOVj2bYi8N/McrtpF+XCA/vaKn+pZjUwn/teFua9c
 iHkigfhS/gx2siqBZ9l5d5ZJi/nTJu4AcO+FvswDDnWFtbdzeCMxPxDLkvRFSij/k6ZH
 rKb4hx4THtzE3NV9EXVlTLfen5laahVKlYSb5y1cFR1DNd0//MFxZDAmGIOzRnMGtkDL
 bISCnI67J6wORgxLyXdhtcpWZsaHf1sa9l6KfX/RXUyi+g+1kFflyyxnsjdbubnJtG7r
 U3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140873; x=1796745673;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cyXQNmE2DqJhuxrdBq7udan4OC1vbdGnIzXpNemCrS0=;
 b=X8rkUTmv3rCBY/AJnWx+UguLEkF+U8wdVp9jfrFMk518Y32lxRFWkpwcdbWRVN7yB2
 IM/Hsq8xNOCCLcxoLVzWu4ymO2ay6ar0lPp4oCiRJvep8nAjzPq2vLZgoX8WfSCgqPiV
 At7CRkF7EEMIJPF+osdXm3Ozm7etVKy3kiP13ftabbuxTMEY7+ZsP0cCjoeR2wt8zXa2
 q3vsrWhAUhaBy6JdRiJL43gjenIEu4LO7B9YmrI0vSsb7T5RKjb03ya74b4p4KSn2zt5
 4sl5nJFo4KhFiOZIqrnae4Cpdd7yDJBOjUP+XDlyYEXZtW8/tMwc/Bs0E0jrI/jLCcaW
 OnxA==
X-Gm-Message-State: APuU4Z8+u70H1CXEOnodkL2PIYrp8RMfyTHB5/E6n1AgJY2EySEaJFgr
 /iqNeK/H1DdMqbVoXU1sJNOOwaFE7RTF4NxoCyBgOu9dj+lmzky2ZiP+TKY4/0AMD/5RzR1hJ+7
 F7bc1ZXmP/4pSHtBObBUoNI/jbFHPs4JZK+EIe2HL5zvPZa7pg3Lxrh0rTMwz/FOF2cA6+aW7k9
 NOw1gRS7Ei5Ysp/o927H5IFDa5Yxs5gAC7nYFgsRE=
X-Gm-Gg: AZFdTZfs8VDaOTHJ37bhn+Eel8DhMM+LKv/dCTTZOJSuDu1nXwRtrsFR3RpHvpPIWSG
 R2wDmyg0FnN2AbE4jUnhuINqGV5nXwef5+4sskNW+5kC5gBbvPHELAgvkXleWBO9OEtFsqPJFZJ
 hGui/+YIX0Cau+ET2irIZ0MzCjeKGIa6LMZN40pwzu4+bPRfK9FFt9I9TtDHCVRY1HzZV9H7DFb
 AifokduJIk0wdWHUGziY76CndMX3Ad9YJaiheAaQHSrllgj5Tbj4bGKL0Vj30+ZDp1IwwSF7+o5
 L8wOV7R6/FJgB9Dpi8SGam9YqkE8bvBkToRMYKB0Z4hkK3cTkkgiqeUXGNYP085FIsJXr02dwAR
 20Ix1MmwTMVYg/qGkU1fMpmeCLUOM1dKIYZ8LLHZrlgTX1InJHkJLn5WMft6esnL32KowssKEi2
 xoOFBOkSsBg4Gd3YWUNM7EOKZm+7RSk4QhTj2gqVEYnQsBNDs2MSz1kJ59k9V+ZlszmZMPeNp9f
 EsRlSmSJ+PkhlUsjQXEwYi8Uy3dSZOUUwMPWypTBgEKNONR/ThdTmS0yU2DCn2XYgK/ItJ6Q8tp
 tMwN6cQvKBlrTJvF+vQCxWflSV2bjiw2UtxSxN6Tzzf0a2TVD+pzEfBg7Rxuu/CKmyDxQzwmrzN
 ErWFFncSRBeMa1PBYIQXp2rgso9pQI1JK+hhRd0XT3P1S2Hh0MMQVd17dmicfxRS1K2c+Pzy7TH
 zd9ZwLGMuNpPnVx3hf1wFeDQfkoOBw+XdtbPQ=
X-Received: by 2002:a17:903:228f:b0:2f0:7707:2294 with SMTP id
 d9443c01a7336-2f077072a3dmr346835835ad.22.1796140871887; 
 Tue, 01 Dec 2026 08:01:11 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:11 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 01/38] fpu/softfloat: Support OCP(Open Compute Project)
 OFP8 checking functions
Date: Wed,  2 Dec 2026 00:00:21 +0800
Message-ID: <20261201160100.1911581-2-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Include following checking functions like other fp types:
- *_nan_is_snan
- *_is_quiet_nan
- *_is_signaling_nan
- *_is_any_nan
- *_is_neg
- *_is_infinity
- *_is_zero
- *_is_zero_or_denormal
- *_is_normal

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 fpu/softfloat-specialize.c.inc | 55 ++++++++++++++++++++++++++
 include/fpu/softfloat.h        | 70 ++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+)

diff --git a/fpu/softfloat-specialize.c.inc b/fpu/softfloat-specialize.c.inc
index 8b765ef623f..22a3188f99b 100644
--- a/fpu/softfloat-specialize.c.inc
+++ b/fpu/softfloat-specialize.c.inc
@@ -255,6 +255,61 @@ floatx80 floatx80_default_inf(bool zSign, float_status *status)
     return packFloatx80(zSign, 0x7fff, z ? 0 : (1ULL << 63));
 }
 
+/*----------------------------------------------------------------------------
+| Determine if a OCP FP8 E4M3 NaN is signaling NaN.
+| E4M3 has only one NaN encoding, so classification is policy-based.
+*----------------------------------------------------------------------------*/
+
+static bool float8_e4m3_nan_is_snan(float8_e4m3 a, float_status *status)
+{
+    return get_float_e4m3_nan_is_snan(status);
+}
+
+/*----------------------------------------------------------------------------
+| Returns 1 if the OCP FP8 E4M3 value `a' is a quiet NaN; otherwise returns 0.
+*----------------------------------------------------------------------------*/
+
+bool float8_e4m3_is_quiet_nan(float8_e4m3 a_, float_status *status)
+{
+    return float8_e4m3_is_any_nan(a_) && !float8_e4m3_nan_is_snan(a_, status);
+}
+
+/*----------------------------------------------------------------------------
+| Returns 1 if the OCP FP8 E4M3 value `a' is a signaling NaN; otherwise 0.
+*----------------------------------------------------------------------------*/
+
+bool float8_e4m3_is_signaling_nan(float8_e4m3 a_, float_status *status)
+{
+    return float8_e4m3_is_any_nan(a_) && float8_e4m3_nan_is_snan(a_, status);
+}
+
+/*----------------------------------------------------------------------------
+| Determine if a OCP FP8 E5M2 NaN is signaling NaN.
+*----------------------------------------------------------------------------*/
+
+static bool float8_e5m2_nan_is_snan(float8_e5m2 a, float_status *status)
+{
+    return frac_msb_is_snan((a >> 1) & 1, status);
+}
+
+/*----------------------------------------------------------------------------
+| Returns 1 if the OCP FP8 E5M2 value `a' is a quiet NaN; otherwise returns 0.
+*----------------------------------------------------------------------------*/
+
+bool float8_e5m2_is_quiet_nan(float8_e5m2 a_, float_status *status)
+{
+    return float8_e5m2_is_any_nan(a_) && !float8_e5m2_nan_is_snan(a_, status);
+}
+
+/*----------------------------------------------------------------------------
+| Returns 1 if the OCP FP8 E5M2 value `a' is a signaling NaN; otherwise 0.
+*----------------------------------------------------------------------------*/
+
+bool float8_e5m2_is_signaling_nan(float8_e5m2 a_, float_status *status)
+{
+    return float8_e5m2_is_any_nan(a_) && float8_e5m2_nan_is_snan(a_, status);
+}
+
 /*----------------------------------------------------------------------------
 | Determine if a float16 NaN is signaling NaN.
 *----------------------------------------------------------------------------*/
diff --git a/include/fpu/softfloat.h b/include/fpu/softfloat.h
index d48fc6b0437..4d91599e25d 100644
--- a/include/fpu/softfloat.h
+++ b/include/fpu/softfloat.h
@@ -222,6 +222,76 @@ bfloat16 float8_e5m2_to_bfloat16(float8_e5m2, float_status *status);
 float8_e5m2 bfloat16_to_float8_e5m2(bfloat16, bool sat, float_status *status);
 float8_e5m2 float32_to_float8_e5m2(float32, bool sat, float_status *status);
 
+/*----------------------------------------------------------------------------
+| OCP FP{4,8} classify operations.
+*----------------------------------------------------------------------------*/
+
+bool float8_e4m3_is_quiet_nan(float8_e4m3, float_status *status);
+bool float8_e4m3_is_signaling_nan(float8_e4m3, float_status *status);
+bool float8_e5m2_is_quiet_nan(float8_e5m2, float_status *status);
+bool float8_e5m2_is_signaling_nan(float8_e5m2, float_status *status);
+
+static inline bool float8_e4m3_is_any_nan(float8_e4m3 a)
+{
+    return ((a & ~0x80) == 0x7f);
+}
+
+static inline bool float8_e5m2_is_any_nan(float8_e5m2 a)
+{
+    return ((a & ~0x80) > 0x7c);
+}
+
+static inline bool float8_e4m3_is_neg(float8_e4m3 a)
+{
+    return a >> 7;
+}
+
+static inline bool float8_e5m2_is_neg(float8_e5m2 a)
+{
+    return a >> 7;
+}
+
+static inline bool float8_e4m3_is_infinity(float8_e4m3 a)
+{
+    return false;
+}
+
+static inline bool float8_e5m2_is_infinity(float8_e5m2 a)
+{
+    return (a & 0x7f) == 0x7c;
+}
+
+static inline bool float8_e4m3_is_zero(float8_e4m3 a)
+{
+    return (a & 0x7f) == 0;
+}
+
+static inline bool float8_e5m2_is_zero(float8_e5m2 a)
+{
+    return (a & 0x7f) == 0;
+}
+
+static inline bool float8_e4m3_is_zero_or_denormal(float8_e4m3 a)
+{
+    return (a & 0x78) == 0;
+}
+
+static inline bool float8_e5m2_is_zero_or_denormal(float8_e5m2 a)
+{
+    return (a & 0x7c) == 0;
+}
+
+static inline bool float8_e4m3_is_normal(float8_e4m3 a)
+{
+    uint8_t em = a & 0x7f;
+    return em >= 0x8 && em <= 0x7e;
+}
+
+static inline bool float8_e5m2_is_normal(float8_e5m2 a)
+{
+    return (((a >> 2) + 1) & 0x1f) >= 2;
+}
+
 /*----------------------------------------------------------------------------
 | Software half-precision conversion routines.
 *----------------------------------------------------------------------------*/
-- 
2.43.0


