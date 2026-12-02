Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56005606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PUc9RGW2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfqL-0000iD-Bk; Wed, 02 Dec 2026 03:37:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYfqI-0000hP-Df
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:37:34 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYfqG-0004Px-EL
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:37:34 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so8102171f8f.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796200650; x=1796805450; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=23h9ynUb/e1zO6HosGEQjQQjdcdRKlWpTmBgkhg8KdM=;
 b=PUc9RGW2cfy6XgQnwQ3h4fSJ6vM3BY09VdBCUmNuIInpjwVK3ab7ig1AwStKPO37s5
 LbeqjEwqaCPBM5JrzQ1ydD5fSx/YhYy7UjcKJiGzGbGVcqL1QgcmUKoVHa/jJSus8zIc
 oXIqRdadzbl1JxiYuXlRKJQPPwpBESuiNTAUt8Eq+5SDL8VpSgc97WwkOS98bhJJFYMI
 ooM7ufDlzyVDBFB77y48wy2aVIW/nAIH7QFhm90d+Zbp7fLUdLLN/9azq2xWxd/g8fpm
 05eQJXRMHWHKVvyoBd3LmtXo/eeREUMahBhV3nKqzuvuFoymsjnl3g9TOBBSYlSbR4aq
 DEpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200650; x=1796805450;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=23h9ynUb/e1zO6HosGEQjQQjdcdRKlWpTmBgkhg8KdM=;
 b=smeiYLh8Mh93rbfO+QloHsCH6jY9pRjz4yiNS4IFcnvikygYjLeNu2L48vGGXiBaeC
 7xx1SlvxB6i6DGbfru3g0Fz5+rFDVJjVpjp6vYL9SPVlqZzSC/Z1tZw46Mm2W5Gh4Lqj
 C9EEgyDTgdPjBGf7PqUkHi8q0dsVw5BE8qbUB+uz/p2SjY31HUEerpEcRE24UidAKIqJ
 OxlyBI7YecHEpNQCP8Mejm2cmdzmSR+NwYkTqeNFNOg8Ub4/OGb5QM4lfCQBgjRbOfc3
 /p+zBsJPEhXRq3sJFEPoIiCGiSKCjmjsMHTv0Hqk9uN/HwN4Rs0tumjj3mR7EKo7fmeO
 PzWw==
X-Gm-Message-State: APuU4Z+K/E7kvv+OExKEVgr5aMy+ioYKjAW1Z0Bb6zZPnBpxHTdX4ixN
 TMsoa5WPOrpRQtpBIokZJed6Brx+Axz79SjrsaskfYYyNxgLCS/e2YKhNH4kaDmAqWQ=
X-Gm-Gg: AZFdTZd6bx8eT6DYA1Y/nyawotByghEguIpyuG3DK1a6dd7Foh0idiL1MH64y5e75hD
 JICD3BMuttoVVtTT4sc3ItMm3F1t2cor31JoXv5hsqkm5TSzRB6mI2pcyCYVYkJIQFBSusn5o2M
 RsUmu6WEXIjYuHM2UBWqurmVMWdor/XuwJsF6TVexIiXTYphhE0d0Mxws47OfCd7hoMuMZ6wyML
 qVRxdLu/HAio5r3mtnT1xtMAm9yQ+yfUteJAE6KSsFVWreHv9uCgfNh80zAJmAVAbhCEran4rlf
 mgzpuuBq6gg7hk83q42Uf5jlujpVS/bCLLyiqT9JPmVspjCHkflhBlkQ3SlD5tKVV3z0aqltv6K
 U+CfGjPv0entg/SOmMcGz5ak8UqgPtqLCiJcruMTEkyV4Dp2T93JUNOw50QworO2rNCYKCIbEes
 NpFS2f4vLc7DDdqucYy+73uBKgLH5ZRbKz7UgfC+kzw9jlcepKeHRWZxX7gjYkpxxNKJ7K0NKZE
 zd5SPMMXjJEWlecw9r5EjK2SWp1KvwK6OYra0X8ElLD9NgN79MKiBleTzeARM7rN/ZMG5bdZfGM
 Ge8ntJB7k7/Swj91EC/04ZN97dgNZVJg1cR8b9StbKtxa2W7KC8C4fW1RdMq4ZliM0mQxr3wCH5
 ZgsF9IuvbSJJU8MZ92+eOqd3JzZrgIWdg7H52G6k5hcoCeCeN23KIu/YZNghDdhX10LUhbEcubI
 3rvxv4/83aXvLj/uD/wdmKP0KRu37ffRt1LbP4NPJ3dcuKSUZlHHcAA0qMbUEH6dfMJF/RpeMcA
 ws90ws7Vcc=
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bb88812c92mr817908615e9.18.1796200650070; 
 Wed, 02 Dec 2026 00:37:30 -0800 (PST)
Received: from satan.lan (athedsl-4431069.home.otenet.gr. [79.129.140.205])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm1007931165e9.6.2026.12.02.00.37.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:37:29 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Wed, 02 Dec 2026 10:37:27 +0200
Subject: [PATCH] target/arm: Implement FEAT_HAFT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM0QpAMBSA4VfRubbapjCvIungjOMCbSMl7264/
 Orvv8CTY/JQJRc4OtjzukSoNIF+wmUkwUM0aKlzpaUSljC0E9ogSmkM6mwwmBcQ+82R5fN71c1
 vv3cz9eEdwH0/WhM4om0AAAA=
X-Change-ID: 20261201-feat_haft-8099a23d9a67
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, richard.henderson@linaro.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6295;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=Erc1OtMUTWkKl5JbBUqhTIWQbBCFF/miDsfdpWD2sLE=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrD9jJCMr6Bq7EDwj90HEq5UGshWKndmUXYzF0f
 BBroVz8sbiJAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaw/YyRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdByiBAAmNu9R7hYXpoWx151nyT3sk7hUfc5R1I
 s35SDuWaKmh4CKXs4281NxxxYLookdHnXn30cdvS/DVhmbYWxDb2gjXnzRlrPoYwQ1i82Y6uE5U
 lyOJMpzAYii+TFJsUo6cbv+MToQQ/k/1Hj2tb8Vmdq8SaZgVj0E8EpoCBhBr2zIC1XuKAfyLNR1
 k5CSENg+5Gq/8ijVRrSNNeaDoxASv7gaEHulP0d+bKDP8GfugdS9WJUan/ZJ5ZK06r1VQDerCOp
 mSNF7WIaEkv1JbyW8xGbWOP5t93QtsYpaqAwyyY1zQEJYgl0mdayirATHIGfoeHP/00VYcfRbb/
 Rh2b5/2CyqFjAl7wTomjr5Ub6+8mLLylFJCfMn9HRu87V+wuOl3FtwZOh8m2lhEXu2afrz/c76J
 jnilDfzVeLCLL2MaZBBbom4iFXHSuKAoJkXvW4nHvKNFLEV9Y7uWQ0yLzI/4Ni8l+eFD5oNt9rc
 cMqHZV/VER/3PWpumIDmlGVfx0OlosVynXAduL8STT5cCjV5RX2O1WgytFgzBUesOyvUI4/rhF0
 e+DslD5Ad0Kvq+gAJnzRrAl19mqifKVYzMgXN2PJTCQM8l2BVYUrVIESvxxQrgcbg+efb/Ugjsl
 +/VQAeicG96/kNsPcMPK5D49EgYg5Hs++XYrhVZADEI+34PuEs4c=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x433.google.com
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
index f413b15eb7..37345c2943 100644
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
@@ -10144,6 +10144,10 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
         sh = extract32(tcr, 12, 2);
         ps = extract32(tcr, 16, 3);
         ha = extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, cpu);
+
+        /* TCR_EL3 or VTCR_EL2 */
+        haft = extract64(tcr, r_el == 3 ? 42 : 44, 1)
+               && cpu_isar_feature(aa64_haft, cpu) && ha;
         hd = extract32(tcr, 22, 1) && cpu_isar_feature(aa64_hdbs, cpu);
         ds = extract64(tcr, 32, 1);
         mtx = extract64(tcr, 33, 1) && cpu_isar_feature(aa64_mte_mtx, cpu);
@@ -10187,6 +10191,9 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
             && (r_el == 2 || (arm_hcrx_el2_eff(env) & HCRX_TCR2EN))) {
             pie = env->cp15.tcr2_el[r_el] & TCR2_PIE;
             aie = env->cp15.tcr2_el[r_el] & TCR2_AIE;
+            /* TCR2_EL1 / TCR2_EL2 */
+            haft = (env->cp15.tcr2_el[r_el] & TCR2_HAFT)
+                   && cpu_isar_feature(aa64_haft, cpu) && ha;
         }
     }
     hpd |= pie;
@@ -10266,6 +10273,7 @@ ARMVAParameters aa64_va_parameters(CPUARMState *env, uint64_t va,
         .tsz_oob = tsz_oob,
         .ds = ds,
         .ha = ha,
+        .haft = haft,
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
base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
change-id: 20261201-feat_haft-8099a23d9a67

Best regards,
--  
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>


