Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EA5606BE56
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WI9NCzO9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2uA-0006hH-JI; Thu, 03 Dec 2026 04:15:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2u8-0006gm-FN
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:15:04 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2u5-0000ap-VC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:15:04 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so12594762f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796289300; x=1796894100; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XdUx+ENqkpau6vNf2SThzNAuXMHsYeSxzt2Glc4rbKc=;
 b=WI9NCzO9cVsaDIJB04GRUTn1xfmG2pb0eeXbPl4qot2CpDM4TjRg3BgI6saP5i9ejS
 XkzqqBx1YSgP3cIBKP4Ky/4Jy8TZU7V86CNA7IDyZFCcD0yQydEeaPOdSE2jZ0P6fiis
 2ACZuDRiqyHmHrfMSpCBBhD9M9FoMPQNgtyRSXLf1uzP2dTFDIkH4T9Prs87KxLrHtww
 oRVsRkQ096gBnx+G2PHSmX0zh4c6jq7HW20rG0EkUVRceNCB5cNAIBxHxaROmKvy+Tcd
 5FRSxhTLB/ZhXbxX0du5XYgLBDFMTqoYle0jBKKhZawvwT0qVtX+JbeBh9emc7GFCwkH
 +dKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289300; x=1796894100;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XdUx+ENqkpau6vNf2SThzNAuXMHsYeSxzt2Glc4rbKc=;
 b=W985IvHQrs6/8AFIfbyz/8FyHDgougxLDFz7MmKsKqtXi8NWOeGqR0QAYtLa5oxbIF
 bu0mfulIW7/ntEkFnE2wPosfoY40llYMw3UtezZ1WW4D5/PUlzZOnXqly4qjcieIgLzP
 NoRnitj6G/n4dI2MmAU/DAHaDGdeIc9pg0yJhwyOTnCYNrked3J7GFAb0MSx5pSp3xgi
 nEL/asE9h7GuLqngGSucgCY91WyS6lhvckdsbuT2x75rTVn0kP2ZG+NWrbD+VUIQ4vnh
 P55Hp0YD1Ab7zGd085opus3cvYMhbbyVOyCcw4JZXzezd+f4OZZfLAO8StiTRVHS75R4
 zIgg==
X-Gm-Message-State: APuU4Z+PQCL8jmZuKV5NO05829EHsIimF12/OCfLeltDNAS7Y1LoFLod
 jDgcW0rrQtWcwvUh3kwFC1vgmFH6DjscmDGrfm0htds+X2gjX+YOE7naEhxjSZre9fs=
X-Gm-Gg: AZFdTZfJGoNupnlXLuRIPPYaM43o07d1sDcaijwDQBzvrF0cCqaVwrYo27YU40lOux/
 /bpXwyURzmrx/nIQJwQO7Zt8NAhD9OUPUA/t19VQvvjV09I9QQZ/NzuH4wzPAeHEm+r3NinqvO8
 vrSyaEwrN1rmewQXpy1XOJP/QD/8+P+xfZFeeSeXZDZ4iUbS/2/AHQ+wTG4y9yi3v5ztJOZ1tJQ
 ilByKQKJd+nPupDJ4lxU2bjgiqVWTbhUJ2dGJrn/XCj5SfaW4z/fIbDJ1t6jGNwpq8CqoYPjI93
 9UvtKt+6LbFNd7SXwJg2XfCkAi5P2ytrtfGhQT91tzVEg3duV1hdPlFKpigrNuEtxkD6akIixor
 UMkCAk4HuRAwc8Pfj9wGMVy2YFdXeHibE3vDXGLIP42k+l2y3D+MdIzjlp3PYrfDg5SkOinP/hh
 KKWyncpWMULJAbYXZHuL9F247A8S3o5dbfyAZz7SHodKH9bl/NYVoKvq0PKQ9ac0V7XN0ydgX+o
 e13RUyzDfIBDDWMGgyQxd5ZyUOHleVHIbEvjQyedxZcokPSuJ4nEQCgWHciHJDCtq8OE7NacOkL
 4Bc8tuneaU62tMEgG+kDmnWoRm1g+IeWNwSwMiQL4Wj56lZl7Y9VUXKzUcdp07VCUd1rvRF1F0W
 +OIfjl/KlSP4Zc7sADpZrq2JIAaSO+kJZndiDeHb/daDQ3KMSZG4nl1b3Mc88nUQ+F/FVjpg8f2
 USQoXmLHH/rN/oV13Wde8f4xmPu8lBS6kzz7+tNoKB1Fkak622K2Od1U+RlVQY3w==
X-Received: by 2002:a05:600c:37c6:b0:4bb:ddc1:b729 with SMTP id
 5b1f17b1804b1-4bbddc1b739mr46863355e9.16.1796289300012; 
 Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from satan.lan (athedsl-4431069.home.otenet.gr. [79.129.140.205])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0066414sm56982925e9.10.2026.12.03.01.14.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:14:59 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Thu, 03 Dec 2026 11:14:48 +0200
Subject: [PATCH v2] target/arm: Implement FEAT_HAFT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/02NQQrCMBAAv1L2bCQboSae/IcUWZttuyJNSWJRS
 v9uWxE8DgwzEySOwglOxQSRR0kS+gXMroC6o75lJX5hMNqUaDSqhilfO2qysto5MgfvqDzC4g+
 RG3ltrUv15fS83bnOa2A1Okk5xPc2G3H1fl3z1x1RoWJPlpCctlieH9JTDPsQW6jmef4AgB9Im
 rUAAAA=
X-Change-ID: 20261201-feat_haft-8099a23d9a67
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7180;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=LIOTce9NHYDA3d8d5/PZR0smccT5lEFFzVG9eDAi5gQ=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrETMTR48GEIbxYMsXwVbGwGn3H9p28PAWxzfTA
 z0emKafJcWJAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaxEzExsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdC5phAAhcyf/sfuANY/rnBTAdZDnMoHeYeBD01
 67xRe10pi+mbBzPa0nqgOl/26FmpCA0Et6kbSwnHVCZwr3kqtbSXhIbodVV2lL9g0i3BZyk10Ra
 ptReyQDSPallhTjeM3QD8S4+h8wF9DJp5dMbZLWLFFcCI7WAT0xh1xU5Kg9tzvRyFiLmelaDjpM
 yQXwsdAjI7kiwBvLK88DC3Qb+2YsO7sMx95lGTUbcf9XKRFFhTFMmg1+IuPWvjF+L1pO2siiT17
 2TekZZq+3gsV8VZ/s1VTIy4X0ixpaqc5VaQCnCFqM33ETfqcpn29R0AboztH6LHBiMRiCdEU4Ud
 mp4eeExVOuJ2EYbxBAQXAoWjMRqBOrrI9oa7BCGUz/GQ2bH/VpVE63rAMY3lsFuUNEEssRKBtvY
 z6XZIOcMWxcoXUd1qyqWCIV3QMY5bDDI+pwUj/SpsrR+ALnK1Tti3sVxu6DQfc4547hGcqIsimT
 8pB7jJnbBCkI1VXJc58Dw6WXK7XxJMtpPg6RdqtKpr8sxSV3iUkO8c2AOr+70ZLONrIE5ww/60l
 QHDMoB4AbuJkFYmQoEIe9S+QIwD3NHu0FZW0w9an/vlHrQ/9pL5FKAnEee2wcgIVeBFGWc2DKpj
 REN9iuy+Dtx82Z7Lg1wOO1ICLkdjW4QV8m+Am8vG3MNX3N5OJzmk=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x432.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We already have hardware access flag management[0] so it's just a matter of
get_phys_addr_lpae() setting the access flag bit in the table descriptor
if necessary.

[0]: added with FEAT_HAFDBS support in
  <20221024051851.3074715-1-richard.henderson@linaro.org>

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
Changes in v2:
- Correct TCR2_EL2 case (thanks rth for pointing it out)
- Link to v1: https://lore.kernel.org/qemu-devel/20261202-feat_haft-v1-1-eda8a1a90816@linaro.org

To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-arm@nongnu.org
---
 docs/system/arm/emulation.rst |  1 +
 target/arm/cpu-features.h     |  5 +++++
 target/arm/helper.c           | 10 +++++++++-
 target/arm/internals.h        |  2 ++
 target/arm/ptw.c              | 17 +++++++++++++++++
 target/arm/tcg/cpu64.c        |  2 +-
 6 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/docs/system/arm/emulation.rst b/docs/system/arm/emulation.rst
index d1467ef4bf..828fd08c0f 100644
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
index b0edec2837..164cf1aa16 100644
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
diff --git a/target/arm/helper.c b/target/arm/helper.c
index f413b15eb7..cf6143ff7c 100644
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
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da..0b7966737b 100644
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
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff938..d6ccc86113 100644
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
index e46cdd3167..2d15e11a2f 100644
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

---
base-commit: fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e
change-id: 20261201-feat_haft-8099a23d9a67

Best regards,
--  
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>


