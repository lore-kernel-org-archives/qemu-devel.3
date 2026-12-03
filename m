Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F97606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RfG4j7Kp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mi-0006L3-FK; Thu, 03 Dec 2026 06:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jx-0004ag-9f
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-0001tG-RA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:40 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7815756f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296349; x=1796901149; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rN3vk6JykwVcllPqb2dj5Z2YQoRjBlnzilEKM0dxglk=;
 b=RfG4j7Kpqpf2qWhgscomO92dMljjtirWPJzoxas1bUEB1Xg/51dARgLCLTdC/89vpj
 dP3TbyS/VQIHJA0ff+LNykZgCawnR87wtSAMzuxqCc48K9bLDiAnqIyANq4EdHR8P1hq
 Of27njd1rpkynX7vGp5NaxmwNWzFhjb5w5sg4E+FpbwTaSCCPMXcZVm3RPiuCRzTMFvB
 Nx44hSNpdre/Fy7ygo8lFv404My/kQwSy1rCu1Okz1xpTS1/I3AVXIj59OaQW1P3YFt4
 ASGsJnT7/sOitY8RWPDpedBeR9nur6QKykTg7uoiH2QgT8Xbyw6s3EEhtUBmEgK/spFb
 Ha4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296349; x=1796901149;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rN3vk6JykwVcllPqb2dj5Z2YQoRjBlnzilEKM0dxglk=;
 b=V3o4cN72AzIxKhhafEvbBaCm3e3RTcysxb+xBbJzKYHahY3UoBEKYAUdvGcRwAbL1E
 tILODypxzusyTPbztrNdLAKrSRV3x1oUo7QAnFgPNW7+8ccGrRNoknEQmIZLt0Sjv3Ck
 nOqBoBO8LCVwR0oR/45KQxrnO/m2FbtLLHMUB9rOTUb2UlsMP3xMLFufK/SOFVy1sZNk
 h4QVbY0Dtfp52RqYcEP/TnRC5tFdlsf5p1l5j631IYCa5TNPYBb5ZIwKbnlvQuKZPRIH
 vjHrxP0xpTJqysbthvBL6YjedRtyJl51KU8vGliCr+72GJ/ARdxylwKk7wsYT0L85mpx
 7big==
X-Forwarded-Encrypted: i=1;
 AL+hErGqt6F9Bigxd/08Sss6LbVfDHMgC7Q4UdcHUrMOnrFNs7sWP1gUCGjrnnlIaQeBDYe8JNDwSDBfgY0F@nongnu.org
X-Gm-Message-State: APuU4Z9ItXs0fDr+/isfnVuBCrXgIslibpzwk1ycgVPuHK8nGkavR7K/
 pfMHLYHztXZURWxHgLmMwt4/PLj6XWZXOKyikNqU5HrzpurZ0gM0St0UqQWjK1RH2a4=
X-Gm-Gg: AZFdTZePMdwyy9zKf+4feN/3JFMmxROKXn/hLwzJjL1FmT+2VhjkvlesHJ6JMD5+PMU
 zJAhV/kWOxIdN2mSkFRKV4zx1Nep4aREDRInD+CPt1hn8E6d9my1/+gIqDucxPogfKFYpGwUIU0
 5AjgcwOTNoR69NOUQFZ+eYJYyrMOZSykhImXqzEE34Xj1n7OV00iClvMAOWs0FNvzjkSAPLl9yi
 84PSOFs8JeijYSex6ZztmpDF+etJ+Z8XDhqi3Mibos4Ft0byH53w9E+EQOD4x734rRaJ7Sm1KGj
 bTBtvq2UC8QPMHMAwOxV4rxaeKPuGi8QJpyFPPqqOG32qopAok/Zhog4RaCD9IRCUkr5S1GoK8o
 +Cp+OvxG5d2l3yFMAZ0kF0a724jBNCx3TicQbtSDNNoBl+fkkqYiIlXCqx3F4USmamsNjaRsq31
 8L/T9w+i7CA4bmP1nABpi5a2+Stfr4ewM659PPeCxaHiawRRqOBunkCXWwaWGDHarZZqdlhPKlU
 +DASA2TYmILMifTaOJ+mhqC0T1eZCX2MOJ7TQl47g0TncLJ0OeM+eDPZfMfneOSOaSB6q2A0bDq
 iivYGzTP+7sQyBctxhA9wQ3jn0iAnOPVehKIgHSRuZqkoeJ0W5K8gYdPaOojqtIvM0H9abkmcwV
 IhlnZhPuwvZucQlZ7CvYdng0PE3JciwqgbC6oMoGKkXG0hmhVhLopuT0=
X-Received: by 2002:a5d:5f86:0:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4acf79a2aa2mr81721255f8f.8.1796296349558; 
 Thu, 03 Dec 2026 03:12:29 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:28 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 68/77] hw/intc/arm_gicv5: Implement irs_recalc_vhppi()
Date: Thu,  3 Dec 2026 11:11:09 +0000
Message-ID: <20261203111118.1380524-69-peter.maydell@linaro.org>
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

Recalculate the highest priority pending virtual interrupt for a
specified (VM, VPE) when we're called for interrupt state changes.
Because vSPIs and vLPIs are both stored in ISTs, we can reuse our
existing lpi_cache_get_hppi() function by making it take an extra
type argument for which kind of interrupt it is working on.

The logic for generating a doorbell interrupt if necessary for
a non-resident VPE will be added in a later commit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c  | 43 ++++++++++++++++++++++++++++++++++++++++---
 hw/intc/trace-events |  2 ++
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index f75c9ce0f8f..7efc9969f7b 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -29,6 +29,7 @@ typedef struct VMTE VMTE;
 typedef struct VPE {
     VMTE *vmte;
     hwaddr vped_addr;
+    GICv5PendingIrq vhppi; /* vHPPI candidate, if any */
     uint32_t cpuidx; /* CPU we're currently resident on */
     uint32_t db_intid; /* doorbell interrupt ID */
     uint8_t dbpm; /* doorbell priority mask */
@@ -193,6 +194,7 @@ static MemTxAttrs irs_txattrs(GICv5Common *cs, GICv5Domain domain)
 typedef struct GetHPPIUserData {
     GICv5PendingIrq *best;
     uint32_t iaffid;
+    GICv5IntType type;
 } GetHPPIUserData;
 
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
@@ -209,7 +211,7 @@ static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
     prio = FIELD_EX32(l2_iste, L2_ISTE, PRIORITY);
     iaffid = FIELD_EX32(l2_iste, L2_ISTE, IAFFID);
     if (iaffid == ud->iaffid && prio < ud->best->prio) {
-        id = FIELD_DP32(id, INTID, TYPE, GICV5_LPI);
+        id = FIELD_DP32(id, INTID, TYPE, ud->type);
         ud->best->intid = id;
         ud->best->prio = prio;
     }
@@ -258,6 +260,7 @@ static void irs_recalc_hppi(GICv5 *s, GICv5Domain domain, uint32_t iaffid)
 
         ud.best = &best;
         ud.iaffid = iaffid;
+        ud.type = GICV5_LPI;
         g_hash_table_foreach(s->phys_lpi_config[domain].lpi_cache,
                              lpi_cache_get_hppi, &ud);
     }
@@ -566,9 +569,42 @@ static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
     /*
      * Recalculate the highest priority pending virtual interrupt for
      * the specified VM and vCPU.
-     *
-     * TODO: we will implement this in a future commit.
      */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5PendingIrq best = GICV5_PENDING_IRQ_NONE;
+    GetHPPIUserData ud;
+    VPE *vpe = vpe_for_vpeid(vmte, iaffid);
+
+    if (!vpe) {
+        trace_gicv5_irs_recalc_vhppi_fail(domain_name[vmte->domain],
+                                          vmte->vmid, iaffid,
+                                          "IAFFID doesn't match valid VPEID");
+        return;
+    }
+
+    ud.best = &best;
+    ud.iaffid = iaffid;
+    if (vmte->lpi_ist.valid) {
+        ud.type = GICV5_LPI;
+        g_hash_table_foreach(vmte->lpi_ist.lpi_cache, lpi_cache_get_hppi, &ud);
+    }
+    if (vmte->spi_ist.valid) {
+        ud.type = GICV5_SPI;
+        g_hash_table_foreach(vmte->spi_ist.lpi_cache, lpi_cache_get_hppi, &ud);
+    }
+
+    trace_gicv5_irs_recalc_vhppi(domain_name[vmte->domain], vmte->vmid,
+                                 iaffid, best.intid, best.prio);
+
+    vpe->vhppi = best;
+
+    if (FIELD_EX32(cs->irs_cr0[vmte->domain], IRS_CR0, IRSEN) &&
+        vpe->vhppi.prio != PRIO_IDLE && vpe->resident) {
+        /* R_VBPZM: tell the PE about this vHPPI */
+        gicv5_forward_interrupt(cs->cpus[vpe->cpuidx], vmte->domain, true);
+    }
+
+    /* TODO: we may need to generate a doorbell interrupt. */
 }
 
 static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
@@ -1467,6 +1503,7 @@ static void init_vpe_from_vpete(VPE *vpe, VMTE *vmte, uint64_t vpete)
         vpe->vped_addr &= ~MAKE_64BIT_MASK(0, QEMU_GICV5_VPED_SZ);
         /* Doorbell settings always start invalid */
         vpe->db_valid = false;
+        vpe->vhppi = GICV5_PENDING_IRQ_NONE;
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index b7435a47b94..c3142fbc08e 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -246,6 +246,8 @@ gicv5_deactivate(const char *domain, const char *type, bool virtual, uint32_t id
 gicv5_spi_state(uint32_t spi_id, bool level, bool pending, bool active) "GICv5 IRS SPI ID %u now level %d pending %d active %d"
 gicv5_irs_recalc_hppi_fail(const char *domain, uint32_t iaffid, const char *reason) "GICv5 IRS %s IAFFID %u: no HPPI: %s"
 gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s IAFFID %u: new HPPI ID 0x%x prio %u"
+gicv5_irs_recalc_vhppi_fail(const char *domain, uint32_t vmid, uint32_t iaffid, const char *reason) "GICv5 IRS %s VMID %u IAFFID %u: no HPPI: %s"
+gicv5_irs_recalc_vhppi(const char *domain, uint32_t vmid, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s VMID %u IAFFID %u: new HPPI ID 0x%x prio %u"
 gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool structure) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64 " vm_id_bits %u 2-level %d"
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
-- 
2.43.0


