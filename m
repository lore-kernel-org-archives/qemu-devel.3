Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB18E606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TW64owr4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavG-0000n1-Jy; Mon, 07 Dec 2026 10:46:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000ev-To
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaur-00007t-JX
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:16 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c55435ba668so257202066b.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658371; x=1797263171; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=TW64owr4REZApbhU0pMx5s0wkl8OwLojhrhF1X0Ig8pWLIJoo6Z2hb9oHiZq2bxMJc
 JAGjdYUjdOhw+jTQuPZwKlOv3LvMTMRmQh81EHvTz8zAtrQUdiGvoxs7wQOsfZVxkRNm
 S8cWWFbQCx71swc7m0CjKFwHHepagO48OVfjSCvcCVBF91kjAW5V5yqRC4tVffEz/SFJ
 O7mRE8oDjrnTOVpiLPWmITPFJCAvuInKgkODahTX3iUR11Uew8JxLN1bSmgu4QDOOXWt
 Fugx/1liYAH/MIc+36Pe2vP/zYxMfjZWxRpl4M8JGedyErHBUac/o9w4GL79x0tAYGyk
 65zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658371; x=1797263171;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=gxP8onX0gmAdRmXU8HGb2h6JPclzHdAJUblfGd5ZLfThBeWK++28ga7xdLnLy38AI/
 j9G89Kdsv6XwZwVju7Pf8Zvl4rGoWtvLiY5hrkM4+aNqVG8AYfACw4pxeaR+Yuebu8/b
 eZ37HACRylHHSdE+a0sTxI7/aZM1fJViaEOfCLsgUqsUmhZV3PdCTQ0U2pMUSuOxVImC
 JxK/zi7dCVQLBIf8wKnFzCLuD8WaGDKZkoNucDNG/AltzohOQTJ2YuT2GWXvQ7qXFQx0
 trMCbWky4ePcblwuOFaWgcZWeKOQU66pfkGIbspLpKXk/Qr78FbwjKY4Wj0dVJhPIDgh
 w6Ew==
X-Gm-Message-State: APuU4Z+U/PTQCoePO+RtB4DtC4oDqBl/zovE5W1mWD6H5zt7KB7s2h9J
 WZS1lBTYGufurYJeqdOy6l9b9Y4yJJKrk2Hr57or4rlwnt3X9UKX+Yng0WH7C4412De5I/hVaPX
 r0Z6RMzY=
X-Gm-Gg: AZFdTZcWRb6ciA19SwELJTV5Ht+WDN1lNgmnjy81aCqqUNBNQlAnMXDo0W9WRyy/Z5w
 8q8ANkXGjXPtSk3p2oxDNdCEBs6dc4LT+TFEarDTmmGTkomiWSJxim0SSAK8Ew1FO/EiDM2Rwye
 hPt/rxHQXRVCdBIkXPnFrRqr3u7veXkO2LbSQ56HfCz6CcQbAGMHgluwQP5/oMLPkkAWc57lotq
 +ewuwxnG0JYYxCio0XOK6PIEuxaGMDWUrm4QY2KenaSWBXh2LwxAtU0rPT/xijprdCRRhjG0Jso
 lhfLY+r+3iZPBRdtqsrJYQieRMNum28gnPO+96fj/rNsJMBEsgaEj9AXnVLc7022Wp+HOERb3vq
 w9KHaSFY68tSwcUOLp5JTFN/p5maYszjVeJ7NB0T3hkwJu+OOuQOrmQzlU1sUyqF176LeqAYXGZ
 ZEtZXvj7UQ5QaQygHgwH7+w2XyBy1pvxQDoAitkibv7+j/Ja4qk+yOwfYSjPsl2365dFmRsRDLr
 lg5YZSqJGkP3rap5NDYc+7p16/KT7LDHn3SIOVicNkgq2JVuLACt0OkGlIqM8bTZ7oj5R6LeDw4
 nkeNB6T6RypyKr46+Zik42Aj/2IjP0pUL9u11Uc9eOgg7LTvrxsLQ+o3ll3nOhdF5aJozcM6Y32
 f9LSIpBn2ntqf9HtCLXz2uaKQ+gGyZkpK7HUY2IWw/bFo
X-Received: by 2002:a17:907:9346:b0:c50:5996:5b89 with SMTP id
 a640c23a62f3a-c52624d26bfmr616968066b.23.1796658370586; 
 Mon, 07 Dec 2026 07:46:10 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:10 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 01/10] target/arm: ptw: implement enhanced guarded page bit
Date: Mon,  7 Dec 2026 16:45:58 +0100
Message-ID: <20261207154607.18329-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE exposes an enhanced guarded page bit
through FEAT_S1PIE.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 include/hw/core/cpu.h     |  4 ++++
 target/arm/cpu-features.h |  5 +++++
 target/arm/ptw.c          | 35 ++++++++++++++++++++++++++---------
 3 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 5d1b624e6c..f95552e67b 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -271,11 +271,15 @@ struct CPUTLBEntryFull {
          * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
          * For shareability and guarded, as in the SH and GP fields respectively
          * of the VMSAv8-64 PTEs.
+         *
+         * Enhanced Guarded Page is defined only for FEAT_S1PIE indirect
+         * permissions.
          */
         struct {
             uint8_t pte_attrs;
             uint8_t shareability;
             bool guarded;
+            bool enhanced_guarded;
         } arm;
     } extra;
 };
diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index b0edec2837..c6b8afbdf5 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -1201,6 +1201,11 @@ static inline bool isar_feature_aa64_bti(const ARMISARegisters *id)
     return FIELD_EX64_IDREG(id, ID_AA64PFR1, BT) != 0;
 }
 
+static inline bool isar_feature_aa64_btie(const ARMISARegisters *id)
+{
+    return FIELD_EX64_IDREG(id, ID_AA64PFR1, BT) >= 2;
+}
+
 static inline bool isar_feature_aa64_mte_insn_reg(const ARMISARegisters *id)
 {
     return FIELD_EX64_IDREG(id, ID_AA64PFR1, MTE) != 0;
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff938..551f5ce530 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -1625,7 +1625,10 @@ static int get_S1prot(CPUARMState *env, ARMMMUIdx mmu_idx, bool is_aa64,
 #define PAGE_GCS      (1 << 3)
 #define PAGE_WXN      (1 << 4)
 #define PAGE_OVERLAY  (1 << 5)
-QEMU_BUILD_BUG_ON(PAGE_RWX & (PAGE_GCS | PAGE_WXN | PAGE_OVERLAY));
+/* PAGE_BTIE is passed through to get_phys_addr_lpae */
+#define PAGE_BTIE     (1 << 6)
+
+QEMU_BUILD_BUG_ON(PAGE_RWX & (PAGE_GCS | PAGE_WXN | PAGE_OVERLAY | PAGE_BTIE));
 
 static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
                                ARMMMUIdx mmu_idx, int pi_index, int po_index,
@@ -1636,14 +1639,14 @@ static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
         /* 1 */ PAGE_OVERLAY | PAGE_READ,
         /* 2 */ PAGE_OVERLAY | PAGE_EXEC,
         /* 3 */ PAGE_OVERLAY | PAGE_READ | PAGE_EXEC,
-        /* 4 */ PAGE_OVERLAY,  /* reserved */
+        /* 4 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC | PAGE_BTIE,
         /* 5 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE,
         /* 6 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC | PAGE_WXN,
         /* 7 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC,
         /* 8 */ PAGE_READ,
         /* 9 */ PAGE_READ | PAGE_GCS,
         /* A */ PAGE_READ | PAGE_EXEC,
-        /* B */ 0,             /* reserved */
+        /* B */ PAGE_READ | PAGE_EXEC | PAGE_BTIE,
         /* C */ PAGE_READ | PAGE_WRITE,
         /* D */ 0,             /* reserved */
         /* E */ PAGE_READ | PAGE_WRITE | PAGE_EXEC,
@@ -1722,7 +1725,12 @@ static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
         perm &= ~PAGE_EXEC;
     }
 
-    return perm & PAGE_RWX;
+    /* Treated as no access when FEAT_BTIE is not implemented */
+    if (!cpu_isar_feature(aa64_btie, env_archcpu(env)) && (perm & PAGE_BTIE)) {
+        perm = 0;
+    }
+
+    return perm & (PAGE_RWX | PAGE_BTIE);
 }
 
 static ARMVAParameters aa32_va_parameters(CPUARMState *env, uint32_t va,
@@ -2380,6 +2388,12 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
             g_assert_not_reached();
         }
 
+        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
+        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
+            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
+            result->f.extra.arm.enhanced_guarded = false;
+        }
+
         if (param.pie) {
             int pi = extract64(attrs, 6, 1)
                    | (extract64(attrs, 51, 1) << 1)
@@ -2391,6 +2405,10 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
              */
             prot = get_S1prot_indirect(env, ptw, mmu_idx, pi, po,
                                        result->f.attrs.space, out_space);
+            if (result->f.extra.arm.guarded && (prot & PAGE_BTIE)) {
+                result->f.extra.arm.enhanced_guarded = 1;
+            }
+            prot &= PAGE_RWX;
         } else if (regime_is_gcs(mmu_idx)) {
             /*
              * While one must use indirect permissions to successfully
@@ -2435,10 +2453,6 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         result->cacheattrs.is_s2_format = false;
         result->cacheattrs.attrs = extract64(mair, attrindx * 8, 8);
 
-        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
-        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
-            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
-        }
         device = S1_attrs_are_device(result->cacheattrs.attrs);
     }
 
@@ -3715,7 +3729,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     hwaddr ipa;
     int s1_prot, s1_lgpgsz;
     ARMSecuritySpace in_space = ptw->in_space;
-    bool ret, ipa_secure, s1_guarded;
+    bool ret, ipa_secure, s1_guarded, s1_enhanced_guarded;
     ARMCacheAttrs cacheattrs1;
     ARMSecuritySpace ipa_space;
     uint64_t hcr;
@@ -3744,6 +3758,8 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     s1_prot = result->f.prot;
     s1_lgpgsz = result->f.lg_page_size;
     s1_guarded = result->f.extra.arm.guarded;
+    s1_enhanced_guarded = result->f.extra.arm.enhanced_guarded;
+
     cacheattrs1 = result->cacheattrs;
     memset(result, 0, sizeof(*result));
 
@@ -3797,6 +3813,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
 
     /* No BTI GP information in stage 2, we just use the S1 value */
     result->f.extra.arm.guarded = s1_guarded;
+    result->f.extra.arm.enhanced_guarded = s1_enhanced_guarded;
 
     /*
      * Check if IPA translates to secure or non-secure PA space.
-- 
2.54.0 (Apple Git-157)


