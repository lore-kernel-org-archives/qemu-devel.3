Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967A5606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F1caLTOp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJR-0002cK-9g; Tue, 01 Dec 2026 17:27:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJE-0002Zm-A8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:48 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJ9-0001pp-DN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:45 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso8423449f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164002; x=1796768802; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=F1caLTOp7SAN4D/ziB3C3dE+5xW9RRiopdD6ZXeAvuJVPZQSqo/CeeLUrTo6MnEmHk
 V3+y5tCuBnW6DaEL92HS1G6eQ/kj9+9ml4nASiotWpygJUUk8Dulx4/fGTXeXGEfgnvr
 RvxnGjwue+HwVs1cXz4iIun9gxV2q4Ghx7ss5j9Vgfv2xcnLmoF4ZMw7g4Lbxj1fSXRn
 urCbVLjpTDwyHgj0Gj6FAvTCUVmoqQ0ixDtLltxabaDRMgz1geeTPmIw2D8E/QwHcKOh
 pJyfnOeUXw5iuulzQNVQrkU2GqX4SmbcQ7paSsyuo7AINyKZB73kkKJGNFz/jZu5AOsl
 ZVcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164002; x=1796768802;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=M+By9fYs/74Fv7MweOplmMJzXcJIVO1DUggUlZ8HDJ+DdrJ8fHaYSKhODxnAAH9Nxx
 li5DxYWTltiYUqu4QB486EtBj45MciqCDuByb6+uCcPlKquOxDALoG1B3Gm6i/C1+ML9
 +alQpPiTZOQdyJTJFJjf9NzDpQNbb6ahOreVcGYu2GTJ2Ui5mxldf8xEQN7xQF1BAOIS
 E6Ql/FQxSB6CW9b7Av6/jtwMGApm5jaIOUpiWb3wJGHa2oLoWNvIp0IXFse+6DkqQH4E
 w5QpTnV01o+smK/q0HQCvb4CX3iY4TAFYanRKyQdwSKmmly/XoOdU14r1xvKn3kfybnV
 0heg==
X-Gm-Message-State: APuU4Z8Ulv2pd3a2+C7HYYyGsXVZj1764q2lGm8yPTuiq6Y8QyxgFGa5
 xhQE7ck8x2RkR3H6zphtRGfEXiMPc75HehQ2W07BJCc31d4RqmJUd/HqF5ycPMhioQHkE9caz9q
 J0IsgtYE=
X-Gm-Gg: AZFdTZf55r+PfQyb8QNYAcORak7aLQZ6vQ2DHu+kAc4cPAL+L77lSprnUwTpdIoPxOt
 uImfeet5zPceURS4i33NlX1oSBxU5EHqLL3P3InHWWAhk0MnodvHCOn+WOK86FVMqAYDIzQ3dJt
 V3VKmAakd5GXTH8GnG8v4+PZ3lgvRtpu3TvL9XxkmJnqsuyZKRrV5U4CNrIlXo6xeamUqRKroLH
 FZWjNl1EOIU+3tDjs69hfsmyGWcpHMvFlrdzGzXwSluMKh63b8ftOcg7lqV8/SR/MUPoh0gAJ95
 dBsz6CMU8R31vpydhiFEBrvDumGW2GDG3b3U8UFlYN1jDVfPbPRoOuUA96DvULVXxGs4ZIUsTxT
 VPrSOGIvbrdSXTxmqn1swjJ4PDoD012d5xDvUOcwTco65GRQ+fIIS6kzaaV+i9rkcWx1HcDXca3
 bhGv8PQL9uXOSrv9RZxQyRcYL3+eRi90HOEmyl0tJk17qdc9JvMu+aBhnJHQl7pxmYYoNjQ9dia
 NxXrSn9svxIcZVq+/SIZD51yLTOW6hB3yJdaVTVlcL6Mn3d/2UkOuMXz9k7MMPVg4tepApRfY+q
 jrMxofAM9AHsnILW0CWn/luVvLdHs7RkUo4q0HNvGMvPKF/aI4BEkqViMe0iA8kxf+KSdGt5N/I
 R34gmKt4Z8oHYoxbVy7gxtkAB3/ox4mtF6SA63JhdHcFr
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id
 ffacd0b85a97d-4abafd02fa0mr80625389f8f.7.1796164001565; 
 Tue, 01 Dec 2026 14:26:41 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:41 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 01/11] target/arm: ptw: implement enhanced guarded page bit
Date: Tue,  1 Dec 2026 23:25:33 +0100
Message-ID: <20261201222543.49402-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42c.google.com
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


