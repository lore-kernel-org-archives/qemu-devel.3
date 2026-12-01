Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194D0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=njyE+YFK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBO0-0001A6-BY; Mon, 30 Nov 2026 19:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMQ-0000UP-Ux
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from ci-2006g-snip6-5.eps.apple.com ([2a01:b747:3005:201::44]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBML-0001IT-Ts
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:40 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 CBFB61800D68; Tue, 01 Dec 2026 00:04:32 +0000 (UTC)
X-ICL-RepId: 01a22eea-d95e-766b-9cf3-8286109bec07
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083475; x=1827619475;
 bh=p1SqSBrfwHXoZr+FmQ9X2GGzyENEnqpxkbo5CAKOHR8=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=njyE+YFKeaaPcYJmcFU4qtdER3nJ5QmB00fHEoM54iRjlFzgxQEKhzSjFlYG5tROf7RNxIWmpRrBKxBrY7CEH70C1znss9OHD/QTiKN6rEVpw7pBWdojDZbWfF/jY0wjMXbkFmUFwr1kZSsZ+Mb50AKiWat8rrOmrP5+n32+KfXMPVBI6mn8MWTSHe6zkTdM0fXLvU+SJ/RJuntjpqwCNPKvfL7CxkkO6+Y58mt4x3AhMfb8XXq31vO484fHA8syjLPhX6/cwkDcz/9TVHeeNsbsIXpUEorq4KS/jt9KzQ9JPLPIZlqLc1ipYoXdMdUxY5uMeS14+B+rWIEyD0/Muw==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 E2563180022F; Tue, 01 Dec 2026 00:04:30 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 01/11] target/arm: ptw: implement enhanced guarded page bit
Date: Tue,  1 Dec 2026 01:04:16 +0100
Message-ID: <20261201000426.84449-2-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX3Sf3kcAaaun6
 eMc/+QmFsT666ncZRhhPrjdihmvDD9RS8ib3ww4eIRSGIlPd+E0B8KDSbpTAJ3P/md8ZyT3C4Lm
 TvlD0sSKPjm+NTvVfl0ZWbckPcUtUE0=
X-Proofpoint-GUID: rJvTVwHV3BQFLkYPfZDjS30i68rNDngC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX9Y/MBY1UAo/r
 nb+rnNc7QFzXenCaPFL1UwzlzvTMmwZYCmtCx4aK9lxXbFr36zXbI6LxCpO4d79iF3NDWvFUnqt
 d36RdTYZzKkIlUYL96B0J32nS40Qyik4NAv39K0gms3relV0t6Z109DPAdh7NFrVCa1pf+yfin/
 lYnj3PvArkR1VceXcpuZeGewlqOVM0lT5cZa+0Ylt8YVjwR2ZWVW5MMza2IrPTht4m1k3MK0MLj
 UnbtJfAFEFUEhDGYuKxXWvjpi9LMCcwFD3iV97prOBkSRDJ6zEIQzjKihJSy91gV6NWt5SOVXUD
 FvXQvP/CnDefA4gd8yDx/likM3POmVFn2+jz9HrAbm5S1LUYwWMyCEEbCo9YAs=
X-Proofpoint-ORIG-GUID: rJvTVwHV3BQFLkYPfZDjS30i68rNDngC
X-Authority-Info-Out: v=2.4 cv=ZeqIpcVA c=1 sm=1 tr=0 ts=6b0e0f11
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=D0kUTowvKtqSzddxsic5:22 a=KKAkSRfTAAAA:8
 a=lDSMUOOWocq5onOPllMA:9 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABldi5bEjmrc3I9yFSBnx5CsMo2C/k4luuJ7B2eajzyt9kFYa8xOVL17k+xnuyma
 oDyqaBYj2+xlzUp+2Gbh6Mmr51HXU8q4zr61aisdYIC0tARGbtWy0LiI4As8RIs31GtXTK
 2RvON1s80/t9WxgMZDOYWbRii2SG6qm5iDoiAwpYv6DrGatLfjiicrZN9pb34QsQtV0U02
 bZeuA5LsfQek3X9lCoOBRaqjLe7LE3YTl4KDIVmwJEfjtlTmVKRqOh/5SZeK1QafGnvJxV
 GcpvCPsN8ZP8PMsaGL+zwjHKCIaBRRk3KXUAXoAKc8nwt2sGJJmNU/EfT7KvQEGhWeYOov
 Zp/1vTJhVxRRhz9AUrIoCtvVRdndaib1ZhmazU3Iz6OG11QfsQF3yXCnjjMZoX6Yj2DZDh
 tdeH9dEs/izF/F9f0Mlobs97mCN5NxPkGn2tZM9Xe8npgKZS64liarYkgZV18hOjNu+3LF
 sPpfZSbStcJlW3eoz49RpjjSIlwKAdHyetcsOKJgvtIyAbaiQI/EQZjcng3ZZt5UkF7qD4
 GV9Me2YmlqMDdJSTBcKWURAYesRV60SAcAXQlWAGSoe/s7mWl5Ixkvuj08soEAvDJy1K+M
 GAtRodIYDZ62hpIrY/cdRe6u629J8Ns1vLgkBppEFuofNZOAeFS7Wg1sUtXchQXbjG7eQ5
 6fLuLjnNtmZkunBaOGd3vCPf6UVzk90cy2UYe1AHiR25fWgJiCgsZMfT2l97iStvj9hCo7
 B2Y9g0BmWo/OFobnwD6ag5RQYlc2lP+I/+i0gCC+qx9U/HgAOr5KubR1Fyk3+VRtMVBbZ2
 +g==
Received-SPF: pass client-ip=2a01:b747:3005:201::44;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

FEAT_BTIE exposes an enhanced guarded page bit
through FEAT_S1PIE.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 include/hw/core/cpu.h     |  4 ++++
 target/arm/cpu-features.h |  5 +++++
 target/arm/ptw.c          | 34 +++++++++++++++++++++++++---------
 3 files changed, 34 insertions(+), 9 deletions(-)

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
index e36d2ff938..651935db99 100644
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
@@ -2380,6 +2388,11 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
             g_assert_not_reached();
         }
 
+        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
+        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
+            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
+        }
+
         if (param.pie) {
             int pi = extract64(attrs, 6, 1)
                    | (extract64(attrs, 51, 1) << 1)
@@ -2391,6 +2404,10 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
              */
             prot = get_S1prot_indirect(env, ptw, mmu_idx, pi, po,
                                        result->f.attrs.space, out_space);
+            if (result->f.extra.arm.guarded && prot & PAGE_BTIE) {
+                result->f.extra.arm.enhanced_guarded = 1;
+            }
+            prot &= PAGE_RWX;
         } else if (regime_is_gcs(mmu_idx)) {
             /*
              * While one must use indirect permissions to successfully
@@ -2435,10 +2452,6 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         result->cacheattrs.is_s2_format = false;
         result->cacheattrs.attrs = extract64(mair, attrindx * 8, 8);
 
-        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
-        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
-            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
-        }
         device = S1_attrs_are_device(result->cacheattrs.attrs);
     }
 
@@ -3715,7 +3728,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     hwaddr ipa;
     int s1_prot, s1_lgpgsz;
     ARMSecuritySpace in_space = ptw->in_space;
-    bool ret, ipa_secure, s1_guarded;
+    bool ret, ipa_secure, s1_guarded, s1_enhanced_guarded;
     ARMCacheAttrs cacheattrs1;
     ARMSecuritySpace ipa_space;
     uint64_t hcr;
@@ -3744,6 +3757,8 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     s1_prot = result->f.prot;
     s1_lgpgsz = result->f.lg_page_size;
     s1_guarded = result->f.extra.arm.guarded;
+    s1_enhanced_guarded = result->f.extra.arm.enhanced_guarded;
+
     cacheattrs1 = result->cacheattrs;
     memset(result, 0, sizeof(*result));
 
@@ -3797,6 +3812,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
 
     /* No BTI GP information in stage 2, we just use the S1 value */
     result->f.extra.arm.guarded = s1_guarded;
+    result->f.extra.arm.enhanced_guarded = s1_enhanced_guarded;
 
     /*
      * Check if IPA translates to secure or non-secure PA space.
-- 
2.54.0 (Apple Git-157)


