Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2FB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P+qXLT+m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUw-0000tf-QB; Fri, 18 Dec 2026 11:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUi-0000s0-RS
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:45 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUg-0007Xj-QG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:44 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so12841105e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610061; x=1798214861; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=umV0mwsUCxxFGu1+E90zqdz4GScqbH+NimmiJ6F0LVY=;
 b=P+qXLT+m2aEtICaKiSu/hmOi+5GxJoWsv6sGyqEEkS3c3ps9MD3+SY8+C3e22Nntv4
 8rTEgImk/4FnIhdrCondkOwk8JXnfoLF0ZZyW0Axkr/Z3ddfAbTUAdaYKEij18h/aE3p
 kQQaWvuuZKio5Q/X3f1HhpsucGJct8PJPTrJNztzbz3oYY1aDU3wsn1RtIeCDvXUwfVs
 2HrbmAjUd+M502HQeYbcqZoLxZDzQA/RoDk7FY+E+/SuOvnnqXol5NKaXj75xI0afKcK
 rMTqtvop4Ib3+Jfn8y+M4r4S5ScaVl38j0S9MGIxxQr5sBjsmW5sHEoTTps43D7o94gF
 xngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610061; x=1798214861;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=umV0mwsUCxxFGu1+E90zqdz4GScqbH+NimmiJ6F0LVY=;
 b=vnyp64ocm3CNZAuZUvzVWGID7B/niUTEV2oVz2h+PSPsqYkSnMo5dstnIt8wt9Detp
 debtr/3nPzqFsTu9NQf4qADLOKA6MJI6THp1ZD2w9vmuKzQHfnPdrFFCyXWGHRWdHudn
 odp9nTgTs2hoCmo7WEDkTXxbI+E7gp+oTZ92zdQ53pUqM7MQt73whHumErzBP480Eyuv
 iFgMbJUnt1k/svQ1iXxr4b9gpPWeIiNI2tZEsB4a6HCN2cP5HYVkc3YfjgdWrhqTc1tg
 XIytCmfePbJny1O3O4hmqqV6Zd5SBThtybAP1o724Ne+RHAC+OjTRJZMOnIzQR7eldeN
 mKCw==
X-Gm-Message-State: AB4q+uE8CohSWJQtt/yxo4lnrZZPiqmeyrCBd701pWImSVOt8gwFY3Wt
 3gVMV6TNKFDh3XXpKd3yFa493YAsX3haYM8btSrWUf448BbNvup3iJAYI31hJLHMYrjKGd+s3ya
 2sGVBunI=
X-Gm-Gg: AZFdTZde7hxu5lIOEKT6CaqQ1lhjDPgpdFBJM7nGX/a/tw5jfFP2/U9rQbLk8ilz9K1
 f6P607RAdLwcCO1KHoOueHMnAz05XHI6pb9t0gXf40Czxkfs6QrI4L57g7METmKXiFVYLGNrBXV
 UKDwH/jnp34Mk2/bhJkyNYoQTJv49Ks/YOMNyjVGb5RfqmJBzc+E0TRJywgqcqjdGe6Tx0mPM5f
 seuwJBiB61lcHbYat6ZTDJ3bcugHj2J7PfoN323gBQPGGx21z/zrAli9gsP3w2JO2hsXWA0Yw/G
 EUSaTCtFdm3s2XiC5FfFieUpp6yb0fV1RNucEWJ5w+ZI1+C3pYvEWQeZCQd9xcNAcXL++QVlANO
 zy7tn+7Ir0d9G922Q/m2+u8xqMaSsDTBlwcR7E8WTCR9wDpSJSuVDJTuxDR3n7hJaPQHqx0n7f+
 qohnT/XtLkeN2rwVOTIX6ncx9WrMT2pYI1UxvFHJYGKQKGJ6pnibVWoyQSxJKVnPGDY5EE4whZW
 jegi9VoX0VEz9gkjhXb+XxAVIClj56jYFWdBcwtpQdNRVSk3khzBJqw6h9inDvukq7HWQm4Dtnz
 h3yr90OdMSm4dftbd/NGR/bpms5PNUKR2nNF0kYx0wMGRHB16ZLb5Bk0hz1tNDK7K/Qmc5EjRjG
 cSWOMkM+gfSyK03gY2t00ILkOqghgcVT/y2/h4XmHTjeg7IsyrSdrtso=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id
 5b1f17b1804b1-4bd9e0dd1a2mr108318765e9.26.1797610061307; 
 Fri, 18 Dec 2026 08:07:41 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.40
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:40 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 04/42] target/arm: Implement FEAT_HAFT
Date: Fri, 18 Dec 2026 16:06:58 +0000
Message-ID: <20261218160736.656188-5-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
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

From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

We already have hardware access flag management[0] so it's just a matter of
get_phys_addr_lpae() setting the access flag bit in the table descriptor
if necessary.

[0]: added with FEAT_HAFDBS support in
  <20221024051851.3074715-1-richard.henderson@linaro.org>

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261203-feat_haft-v2-1-dca67710a28e@linaro.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 docs/system/arm/emulation.rst |  1 +
 target/arm/cpu-features.h     |  5 +++++
 target/arm/internals.h        |  2 ++
 target/arm/helper.c           | 10 +++++++++-
 target/arm/ptw.c              | 17 +++++++++++++++++
 target/arm/tcg/cpu64.c        |  2 +-
 6 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/docs/system/arm/emulation.rst b/docs/system/arm/emulation.rst
index d1467ef4bfb..828fd08c0f5 100644
--- a/docs/system/arm/emulation.rst
+++ b/docs/system/arm/emulation.rst
@@ -97,6 +97,7 @@ the following architecture extensions:
 - FEAT_GCS (Guarded Control Stack Extension)
 - FEAT_GTG (Guest translation granule size)
 - FEAT_HAF (Hardware management of the Access flag)
+- FEAT_HAFT (Hardware managed Access Flag for Table descriptors)
 - FEAT_HAFDBS (Hardware management of the access flag and dirty bit state)
 - FEAT_HBC (Hinted conditional branches)
 - FEAT_HCX (Support for the HCRX_EL2 register)
diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index b0edec28378..164cf1aa16e 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -1386,6 +1386,11 @@ static inline bool isar_feature_aa64_hdbs(const ARMISARegisters *id)
     return FIELD_EX64_IDREG(id, ID_AA64MMFR1, HAFDBS) >= 2;
 }
 
+static inline bool isar_feature_aa64_haft(const ARMISARegisters *id)
+{
+    return FIELD_EX64_IDREG(id, ID_AA64MMFR1, HAFDBS) >= 3;
+}
+
 static inline bool isar_feature_aa64_tts2uxn(const ARMISARegisters *id)
 {
     return FIELD_EX64_IDREG(id, ID_AA64MMFR1, XNX) != 0;
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da3..0b7966737b6 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1447,6 +1447,8 @@ typedef struct ARMVAParameters {
     bool ds         : 1;
     bool ha         : 1;
     bool hd         : 1;
+    /* TCR{2}_ELx.HAFT or VTCR_EL2.HAFT */
+    bool haft       : 1;
     ARMGranuleSize gran : 2;
     bool pie        : 1;
     bool aie        : 1;
diff --git a/target/arm/helper.c b/target/arm/helper.c
index f413b15eb74..cf6143ff7cb 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -10108,7 +10108,7 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
                                    bool el1_is_aa32)
 {
     uint64_t tcr = regime_tcr(env, mmu_idx);
-    bool epd, hpd, tsz_oob, ds, ha, hd, pie = false;
+    bool epd, hpd, tsz_oob, ds, ha, hd, haft = false, pie = false;
     bool mtx, aie = false;
     int select, tsz, tbi, max_tsz, min_tsz, ps, sh;
     ARMGranuleSize gran;
@@ -10127,6 +10127,7 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
              */
             hpd = true;
             pie = extract64(tcr, 36, 1) && cpu_isar_feature(aa64_s2pie, cpu);
+            haft = extract64(tcr, 44, 1) && cpu_isar_feature(aa64_haft, cpu);
         } else {
             hpd = extract32(tcr, 24, 1);
             if (r_el == 3) {
@@ -10134,10 +10135,14 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
                        && cpu_isar_feature(aa64_s1pie, cpu));
                 aie = (extract64(tcr, 37, 1)
                        && cpu_isar_feature(aa64_aie, cpu));
+                haft = (extract64(tcr, 42, 1)
+                        && cpu_isar_feature(aa64_haft, cpu));
             } else if (!arm_feature(env, ARM_FEATURE_EL3)
                        || (env->cp15.scr_el3 & SCR_TCR2EN)) {
                 pie = env->cp15.tcr2_el[2] & TCR2_PIE;
                 aie = env->cp15.tcr2_el[2] & TCR2_AIE;
+                haft = (env->cp15.tcr2_el[2] & TCR2_HAFT)
+                       && cpu_isar_feature(aa64_haft, cpu);
             }
         }
         epd = false;
@@ -10187,6 +10192,8 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
             && (r_el == 2 || (arm_hcrx_el2_eff(env) & HCRX_TCR2EN))) {
             pie = env->cp15.tcr2_el[r_el] & TCR2_PIE;
             aie = env->cp15.tcr2_el[r_el] & TCR2_AIE;
+            haft = (env->cp15.tcr2_el[r_el] & TCR2_HAFT)
+                   && cpu_isar_feature(aa64_haft, cpu);
         }
     }
     hpd |= pie;
@@ -10266,6 +10273,7 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
         .tsz_oob = tsz_oob,
         .ds = ds,
         .ha = ha,
+        .haft = ha && haft,
         .hd = ha && hd,
         .gran = gran,
         .pie = pie,
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff9383..d6ccc861135 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2215,6 +2215,23 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
          * which are all arranged so that 0 means "no effect", so
          * we can gather them up by ORing in the bits at each level).
          */
+        if (!((descriptor & (1 << 10)) > 0) && param.haft) {
+            /*
+             * FEAT_HAFT needs to update table descriptor in memory.
+             *
+             * We need to store the update before going to the next level.
+             */
+            new_descriptor |= 1 << 10;
+            new_descriptor =
+                arm_casq_ptw(env, descriptor, new_descriptor, ptw, fi);
+            if (fi->type != ARMFault_None) {
+                goto do_fault;
+            }
+            if (new_descriptor != descriptor) {
+                descriptor = new_descriptor;
+                goto restart_atomic_update;
+            }
+        }
         tableattrs |= extract64(descriptor, 59, 5);
         level++;
         indexmask = indexmask_grainsize;
diff --git a/target/arm/tcg/cpu64.c b/target/arm/tcg/cpu64.c
index e46cdd31676..2d15e11a2f5 100644
--- a/target/arm/tcg/cpu64.c
+++ b/target/arm/tcg/cpu64.c
@@ -1327,7 +1327,7 @@ void aarch64_max_v8_tcg_initfn(Object *obj)
     SET_IDREG(isar, ID_AA64MMFR0, t);
 
     t = GET_IDREG(isar, ID_AA64MMFR1);
-    t = FIELD_DP64(t, ID_AA64MMFR1, HAFDBS, 2);   /* v8.0: FEAT_HAFDBS */
+    t = FIELD_DP64(t, ID_AA64MMFR1, HAFDBS, 3);   /* v8.7: FEAT_HAFT */
     t = FIELD_DP64(t, ID_AA64MMFR1, VMIDBITS, 2); /* v8.0: FEAT_VMID16 */
     t = FIELD_DP64(t, ID_AA64MMFR1, VH, 1);       /* v8.0: FEAT_VHE */
     t = FIELD_DP64(t, ID_AA64MMFR1, HPDS, 2);     /* v8.1: FEAT_HPDS2 */
-- 
2.43.0


