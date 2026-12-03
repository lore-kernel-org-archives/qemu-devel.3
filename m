Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC64606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h7IhGcvc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mM-0004gD-Fk; Thu, 03 Dec 2026 06:15:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jY-00040i-U2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:19 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000xN-C5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:16 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so8443509f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296325; x=1796901125; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5/NnifuPvwUCVwJAqyfIeIVrD43L/ueCSzg6pCwy0Pg=;
 b=h7IhGcvco61wxuCPHmpZhc2yb9HtLfo6QyiWMXkXkUsATDsTXJQ76gwKKxRSO8s4FE
 Ftnsxz9eQ01CxzMe6TonQVxtylQsJ/UOGhoKvNJf3qGBnN1ArDTdh8rsZsv4MrfsWIi2
 O9HbBwC5/XOgRNmtu1fjaKUUSywihnZKmRr8OBv2z2dSixMyZhq35p7kr4eAnc35d8E0
 vhrL9/7PV2wCSXYfG7AJsdlXRdI/aRsU4aZ/TuON3tMjWBWH1ER9hu3m5IZk5Q+XduUQ
 fjda0HgxgwOZCQRXQEke1Wn4WuV1z4AuECM8X6TT4H4Y9CQGXEfCJXjL2ZvLUSjHHPSo
 rY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296325; x=1796901125;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5/NnifuPvwUCVwJAqyfIeIVrD43L/ueCSzg6pCwy0Pg=;
 b=1ptvFCG1MjdphMqpdGactqS9AhaMe0cxxkDRhDQ8DVKQxdGB1nYkihpQmLi/40I+ko
 xSLkCsbEJrmql7sHl9mQC/ZhYr5vTMkoRNnzfFgRCU28rr25y1ngUpAJNd7FfYmHHkKJ
 Uv07KXTUDY2XX4GFFkkub3K3TYQ7osRcL24YMReG4TdoH7GI7spCsGQ1WXwU3TsOkoOy
 QEIsQzL+BI3TingK4RbIVN3A0VZlZ44RftdsewTRSEsXOFasPHaRZL1ak65c9/MG2O1J
 6aEVc4+7vuP7kQaZowjnVWx0ZoxnNxou9Ufa6M3BZuAHByRuEwnboXO9SPGfJ29pjHtj
 H59g==
X-Forwarded-Encrypted: i=1;
 AL+hErEb4xrJwdE2NrdOqonpZh3oLPIMfcR02UQXSlsQKLazv1bErcmM6WxTb5hP3W/cJkqvMKK4NXRJBACl@nongnu.org
X-Gm-Message-State: APuU4Z+hCK0aKR27IpHmad6CbFAMvAvSC2B9l1j/Y+LqXuJunYtXpLSZ
 sWfrHoD96fm2+q6gfLn2HCqLA6GSYKFUqlHSNiktjGwZHSy9qdPHmTtI89ougu6mj/Q=
X-Gm-Gg: AZFdTZfgsMZDLRVgFhzlVJaBpleDwD7LXG22m9zLMGfQUYtnR9+Ug371DsOb8elWJ+Z
 orT6NtuQPL+JKUCh/frV3N7nQoIERPTGiVpXw7T0z575yNQ7C3RwjXZGo/kaABTOQZsT0u95p1W
 F9cXnqzssbh0S2UjWzWT2Gf+eiVFP4xjsMiJpZCn/SztWamHHK3xhj8T8tzVi01NgyncBqEzfBv
 Apw2Xt4YyWdaEpqVVBQBnbtt1nvNzkJO3wMFWafKg5jjDT1iQfFS20uubqtGZmAYAp+JTiWcjIV
 JkE1u4TXdkA1pLFX13b72xu2o+4HCqhi4VBWAWk9ZNY2vDQemZJI1tDOX4zBQx+PRflcwFa3nd2
 ULvcPPFXAksQPWqx8EVa0qEi1n2mDMq64vAqsBfYWRtdQk2wRGxPFegkbyIQYN4by7qtlWteQC5
 7ItEnjqwVnHzThKYkK1NuYUzEQWNNYUCWwqlli6scR5OEG872WXCdmlfXWyMrTx65zDj77L3KSb
 7dj0PHK9TRHKtULXTUNyzLbw7NI3RBdzMBpMHrNLnUyCR0rh9lz3h9YN+t2JiPrbCm244uUjL5+
 mXZm6GtP+JBGsyZOJOPiXu37X238mU2jEsUqw2MVGadFWtyszaqKt8NDkQFyt5W98Ge/+BdLGc3
 /kz47ZOut+zytRlahKN8M9ZNPrBiy8EluxA==
X-Received: by 2002:a05:6000:41c9:b0:48d:fdd0:6ce8 with SMTP id
 ffacd0b85a97d-4abaab633bcmr82933195f8f.3.1796296325485; 
 Thu, 03 Dec 2026 03:12:05 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:04 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 43/77] hw/intc/arm_gicv5: Indicate virtualization in ID
 registers
Date: Thu,  3 Dec 2026 11:10:44 +0000
Message-ID: <20261203111118.1380524-44-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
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

When has_virt is true, report virtualization support in the IRS ID
registers.  This includes reporting various specifics of our
implementation.  We choose to implement the maximum possible sizes
for VM and VPE IDs.  We don't need to store any implementation state
in the IMPDEF guest memory VM descriptor and VPE descriptor
structures, so we indicate that we have no VM descriptors and that
the VPE descriptor is the smallest size the spec allows.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h | 25 +++++++++++++++++++
 hw/intc/arm_gicv5.c                | 40 +++++++++++++++++++++++-------
 2 files changed, 56 insertions(+), 9 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index d8f6f5d5db9..7b24cad211b 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -153,6 +153,31 @@ struct GICv5CommonClass {
 #define QEMU_GICV5_IAFFID_BITS 16
 /* Number of priority bits supported in the IRS */
 #define QEMU_GICV5_PRI_BITS 5
+/* Number of VM ID bits */
+#define QEMU_GICV5_VM_ID_BITS 16
+/* Number of VPE ID bits */
+#define QEMU_GICV5_VPE_ID_BITS 16
+
+/*
+ * The VPE descriptor is IMPDEF in size and contents; it stores
+ *  - the VPE's residency status and location
+ *  - VPE doorbell settings
+ *  - metadata tracking pending interrupts for the VPE
+ * In a real hardware implementation, the IRS will keep its per-VPE data
+ * in guest memory with a cache so it isn't actually doing full memory
+ * accesses all the time. For QEMU we will keep the per-VPE data in
+ * host-side data structures, which don't have any size limitations.
+ * The specification doesn't define any situations where the IRS
+ * must write its state back out to guest memory, except for the
+ * entirely IMPDEF and optional power-management suspend/resume.
+ * QEMU's IRS doesn't implement power-management, so we will never
+ * write out anything to the VPE descriptors in guest memory.
+ * We therefore define them to the smallest size the spec permits,
+ * which is 8 bytes.
+ * (We similarly do not use VM descriptors, but for those the spec
+ * permits an implementation to tell software it does not use them.)
+ */
+#define QEMU_GICV5_VPED_SZ 3
 
 /*
  * There are no TRMs currently published for hardware implementations
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 2b9a8ad8718..588616bd40c 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -75,6 +75,16 @@ static uint32_t gicv5_idreg(int regoffset)
     return gic_ids[regoffset];
 }
 
+static bool gicv5_domain_has_virt(GICv5Common *cs, GICv5Domain domain)
+{
+    /*
+     * Return true if this domain implements virtualization.
+     * EL3 never does; if any CPU connected to the IRS has EL2
+     * then all other domains must implement virtualization (R_KDSPG)
+     */
+    return cs->has_virt && domain != GICV5_ID_EL3;
+}
+
 static GICv5SPIState *spi_for_selr(GICv5Common *cs, GICv5Domain domain)
 {
     /*
@@ -1201,8 +1211,8 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             /* MEC field RES0 except for the Realm domain */
             v &= ~R_IRS_IDR0_MEC_MASK;
         }
-        if (domain == GICV5_ID_EL3) {
-            /* VIRT is RES0 for EL3 domain */
+        if (!gicv5_domain_has_virt(cs, domain)) {
+            /* VIRT is RES0 for this domain */
             v &= ~R_IRS_IDR0_VIRT_MASK;
             /* ...which means VIRT_ONE_N is also RES0 */
             v &= ~R_IRS_IDR0_VIRT_ONE_N_MASK;
@@ -1216,12 +1226,12 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
         *data = cs->irs_idr2;
         return true;
     case A_IRS_IDR3:
-        /* In EL3 IDR0.VIRT is 0 so this is RES0 */
-        *data = domain == GICV5_ID_EL3 ? 0 : cs->irs_idr3;
+        /* All fields are RES0 if domain doesn't have virt */
+        *data = gicv5_domain_has_virt(cs, domain) ? cs->irs_idr3 : 0;
         return true;
     case A_IRS_IDR4:
-        /* In EL3 IDR0.VIRT is 0 so this is RES0 */
-        *data = domain == GICV5_ID_EL3 ? 0 : cs->irs_idr4;
+        /* All fields are RES0 if domain doesn't have virt */
+        *data = gicv5_domain_has_virt(cs, domain) ? cs->irs_idr4 : 0;
         return true;
     case A_IRS_IDR5:
         *data = cs->irs_idr5;
@@ -1629,6 +1639,7 @@ static void gicv5_set_idregs(GICv5Common *cs)
      * for 56 bits of physical address space.
      */
     v = FIELD_DP32(v, IRS_IDR0, PA_RANGE, 7);
+    v = FIELD_DP32(v, IRS_IDR0, VIRT, cs->has_virt);
     v = FIELD_DP32(v, IRS_IDR0, IRSID, cs->irsid);
     cs->irs_idr0 = v;
 
@@ -1648,9 +1659,20 @@ static void gicv5_set_idregs(GICv5Common *cs)
     /* Our impl does not need IST metadata, so ISTMD and ISTMD_SZ are 0 */
     cs->irs_idr2 = v;
 
-    /* We don't implement virtualization yet, so these are zero */
-    cs->irs_idr3 = 0;
-    cs->irs_idr4 = 0;
+    v = 0;
+    if (cs->has_virt) {
+        /* Our impl doesn't need a VM descriptor, so VMD and VMD_SZ are zero. */
+        v = FIELD_DP32(v, IRS_IDR3, VM_ID_BITS, QEMU_GICV5_VM_ID_BITS);
+        v = FIELD_DP32(v, IRS_IDR3, VMT_LEVELS, 1);
+    }
+    cs->irs_idr3 = v;
+
+    v = 0;
+    if (cs->has_virt) {
+        v = FIELD_DP32(v, IRS_IDR4, VPED_SZ, QEMU_GICV5_VPED_SZ);
+        v = FIELD_DP32(v, IRS_IDR4, VPE_ID_BITS, QEMU_GICV5_VPE_ID_BITS - 1);
+    }
+    cs->irs_idr4 = v;
 
     /* These three have just one field each */
     cs->irs_idr5 = FIELD_DP32(0, IRS_IDR5, SPI_RANGE, cs->spi_range);
-- 
2.43.0


