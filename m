Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02567606A33A
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dMyn1OVE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mW-0005a4-Ou; Thu, 03 Dec 2026 06:15:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Hp-I2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jf-0001aB-2A
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:32 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12365738f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296341; x=1796901141; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xcC14HSW3qg3d5lKcuXEsbMF/TtZOmX/CPDbGX0LfvE=;
 b=dMyn1OVEkNw7P/F3S6f3eBbx4PXFcZkKIO9SXyR1sHVh4KYuIp9stmgXX1JeCLf5G8
 QReqE5Y9sB/GHl5WX/Naco9g5GdLqy/bYUg1rvftv1BrIX2a0tPkwAnAYnJsESAD8j4X
 3EwI4lAq8U+XENaC1DS7JneE5JddTHJ4aVw0RHruzxQY/ITlVVxyrnETSsAmHy4fon+t
 vJgCHcBCnYtx1h0sanpzn4geoBEi30NpVJIA+AMWlrcFumbSLtVN26J0Qr1vybAXnxzy
 8w8qqHMHsK0lYQEeidBrlCryfBJDLj+GNmjxn1ruZNQ0YgOI+hLP9BPmiroHmfzku6im
 VgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296341; x=1796901141;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xcC14HSW3qg3d5lKcuXEsbMF/TtZOmX/CPDbGX0LfvE=;
 b=qo8+tTI0UsTk7aNdQfHBIWqrbD2ipXUcC4Tf6TbmKSSzptqe41OS+aBO8RgYeAqfJh
 3EBmesD+dfvUxe+fi86gm8gIX4OSmIryamZmkrqZztadsu6ijt14iTJ+nCTOb4JpiYqH
 x012u9LpukqTL+pDoJzXd/L/KRk36+uS6kc6C2iMmp07KnLLySMcoQ9X6NHmj/vbWm83
 uwdOTjPrcyCHhYyEclXAOrEzngbf61u9L9VfcQyxZ+kgUhRZuhWeQfYu9Ysm1eutfi4G
 JxqHtCCIHmnTJJhxYk9cWARrhFCYZjbQ0m+FLJnqu3GgyOMaUGQvJq09fDIDYfB40KBr
 b7/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFCbiUU+BlhooC/Ws187jTXw0rkUyi9+2g92vLeWdd9OskttJNyivFCXlmQjgz+Nd0CGUmlxZEWe4AP@nongnu.org
X-Gm-Message-State: APuU4Z+iXmmEB0EutWs+M2CiuJ+CPjYnu76q3ycMyK6D+NgMaBAcuz87
 VsN5QsuwWFDZQxKbMbDMM0Yt7lScCEgLtCV2yTC2mpM3VleD/7myi+vYkH/+K83LQOI=
X-Gm-Gg: AZFdTZdoFyYz93YYwJwAFrm38iEGEQ/P8NMcfpcZMH6UyLvmtx7FNw4p+6Fj4WOv25Z
 QZZlbopK5A2h1LWh0aVri0rL6REBppEYXI590aFlwG4zPbHFE8E+c3XZqS8wrIOSkUtV0aMk1Z9
 KDumzRWuvceMIWOESY9GkcI5NdXa2pjL8QTlmVlM5A7cofko7eVFXJ5Gd8OLk/JvB9U4j2Q3nPP
 QpczVq+WY4QDV1IrxNKly5S6I9fi6aYzzpPlCDkM8pjMuVe1wgPjSnkjeW+xeiawxqYwsbsUtTV
 oCtyirUuvuqa6Nvmb0M2PyQv+eqIyI1hrVjWvxsnfylUGHi8UNZKobXD+roZVpuuKHq3goEMAcF
 RfioSQCjZGBTBmPsHyurYHb9tWnVt0MKGKrFkHkjtdp2KHiqyZjGcf+Y7HoS0XU64AZCWBAg8X4
 7fSYnBKraujHrUdKgVyCqWrzeYP/r44QjLzTsw6YQvcRVU9XUmMKVDShm+aSnT9x7CVxiBTCe9Y
 aD19+rzXJpNrTIXhd+6hgI/4WOUo54UJw7DGkT4J9pKGY11UdyCxGl1pbybgnz7//lySLNJu0NP
 hQ1Oi4IqjbyqbNpoiCMGkByPMcMpm6FpqaR1uFT+/w55LkxOQlSf7sI/PZYzo5c8+hNkXKe7ynx
 qFJ/hD4a4YnPmSgn86dU0XoKi4mCDKGTgBw==
X-Received: by 2002:a05:6000:29d6:b0:493:28c4:331e with SMTP id
 ffacd0b85a97d-4abb31ae161mr54157159f8f.28.1796296340667; 
 Thu, 03 Dec 2026 03:12:20 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:20 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 59/77] hw/intc/arm_gicv5: Implement gicv5_set_resident()
Date: Thu,  3 Dec 2026 11:11:00 +0000
Message-ID: <20261203111118.1380524-60-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x433.google.com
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

When the GICv5 CPU interface wants to make a VPE resident, it calls
gicv5_set_resident(). Currently that is a do-nothing placeholder;
implement the required behaviour of tracking on the IRS side that
the VPE is resident on this CPU, and remembering the information
about the doorbell interrupt.

For each CPU, we keep a note of the current VPE that is resident (if
any), so we have an easy way to get to that information given the CPU
index in functions like gicv5_set_priority().  Since the only way to
make a VPE invalid is to make the entire VM invalid, we only need to
set this info in gicv5_set_resident() and then clear it when a VM
becomes invalid or the whole VM table is made invalid.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5.h |   5 ++
 hw/intc/arm_gicv5.c         | 115 +++++++++++++++++++++++++++++++++++-
 hw/intc/trace-events        |   2 +
 3 files changed, 120 insertions(+), 2 deletions(-)

diff --git a/include/hw/intc/arm_gicv5.h b/include/hw/intc/arm_gicv5.h
index 28417317376..ac85cad3eb5 100644
--- a/include/hw/intc/arm_gicv5.h
+++ b/include/hw/intc/arm_gicv5.h
@@ -40,6 +40,8 @@ typedef struct GICv5VMTConfig {
     GHashTable *vm_cache;
 } GICv5VMTConfig;
 
+typedef struct VPE VPE;
+
 /*
  * This class is for TCG-specific state for the GICv5.
  */
@@ -53,6 +55,9 @@ struct GICv5 {
 
     /* We cache the HPPI for each CPU for each domain here */
     GICv5PendingIrq *hppi[NUM_GICV5_DOMAINS];
+
+    /* Array: for each CPU, either NULL or ptr to the resident VPE */
+    VPE **res_vpe;
 };
 
 struct GICv5Class {
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index dcada1b68f5..b1ce04fe414 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -29,11 +29,13 @@ typedef struct VMTE VMTE;
 typedef struct VPE {
     VMTE *vmte;
     hwaddr vped_addr;
+    uint32_t cpuidx; /* CPU we're currently resident on */
     uint32_t db_intid; /* doorbell interrupt ID */
     uint8_t dbpm; /* doorbell priority mask */
     bool valid; /* is the VPE valid? */
     bool db_valid; /* are doorbell settings valid? */
     bool db_req; /* is a doorbell requested? */
+    bool resident; /* is VPE resident on some CPU? */
 } VPE;
 
 /* In the GICv5VMTConfig::vm_cache this is how we store VMTE info */
@@ -1176,8 +1178,89 @@ bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
                         uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
                         uint32_t cpuidx)
 {
-    /* Until we implement virtualization, SetResident always fails */
-    return true;
+    VMTE *vmte;
+    VPE *vpe;
+    GICv5 *s = ARM_GICV5(cs);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+
+    assert(cpuidx < cs->num_cpus);
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
+        return true;
+    }
+
+    /*
+     * R_PYWKM: if resident VPE is for wrong domain, then ignore
+     * attempts to set a resident VPE. Allow an attempt to clear the
+     * resident VPE, but treat DB as zero.
+     */
+    if (s->res_vpe[cpuidx] &&
+        s->res_vpe[cpuidx]->vmte->domain != domain) {
+        if (valid) {
+            return true;
+        }
+        db = 0;
+    }
+
+    if (valid) {
+        /* Trying to make a VPE resident */
+
+        vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+        vpe = vpe_for_vpeid(vmte, vpeid);
+        if (!vpe) {
+            return true;
+        }
+
+        if (vpe->resident) {
+            /*
+             * Trying to make a VPE resident when it's already
+             * resident somewhere else is CONSTRAINED UNPREDICTABLE
+             * per R_JJKJV. We choose to fail the request.
+             */
+            return true;
+        }
+
+        vpe->resident = true;
+        vpe->cpuidx = cpuidx;
+
+        s->res_vpe[cpuidx] = vpe;
+        trace_gicv5_set_resident(domain_name[domain], vmid, vpeid, cpuidx);
+    } else {
+        vpe = s->res_vpe[cpuidx];
+        if (!vpe) {
+            /* Making non-resident when already no VPE resident */
+            return true;
+        }
+
+        vmte = vpe->vmte;
+
+        vpe->resident = false;
+        vpe->cpuidx = UINT32_MAX;
+        vpe->db_req = db;
+        if (db) {
+            vpe->dbpm = dbpm;
+        }
+        s->res_vpe[cpuidx] = NULL;
+
+        trace_gicv5_set_non_resident(domain_name[domain], cpuidx, db, dbpm);
+
+        /*
+         * TODO: when we implement VPE doorbells, we should check whether
+         * we should immediately generate a doorbell for a VPE that has
+         * just been made non-resident.
+         */
+    }
+
+    /*
+     * Tell the cpuif that the vHPPI for its resident VPE has changed;
+     * it will then call gicv5_get_hppi() which will return either
+     * IRQ_NONE if this is make-non-resident or the vHPPI for the
+     * now-resident VPE if this is make-resident.
+     */
+    gicv5_forward_interrupt(cs->cpus[cpuidx], vmte->domain, true);
+
+    /* SetResident succeeded */
+    return false;
 }
 
 static bool read_first_vmte_word(GICv5Common *cs, GICv5VMTConfig *cfg,
@@ -1560,6 +1643,8 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
             return;
         }
         irs_clean_vm_cache(cs, &s->vmt_config[domain]);
+        /* No VPE is now resident on any CPU */
+        memset(s->res_vpe, 0, sizeof(*s->res_vpe) * cs->num_cpus);
         cs->irs_vmt_baser[domain] = FIELD_DP64(cs->irs_vmt_baser[domain],
                                                IRS_VMT_BASER, VALID, valid);
         s->vmt_config[domain].valid = false;
@@ -1712,6 +1797,20 @@ txfail:
                   "physical address 0x" HWADDR_FMT_plx "\n", vmid, l1_addr);
 }
 
+static void remove_res_vpe_by_vmid(GICv5 *s, uint32_t vmid)
+{
+    /* Remove all res_vpe cached information for VPEs for this VMID */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+
+    for (int i = 0; i < cs->num_cpus; i++) {
+        VPE *vpe = s->res_vpe[i];
+
+        if (vpe && vpe->vmte->vmid == vmid) {
+            s->res_vpe[i] = NULL;
+        }
+    }
+}
+
 static void irs_vmap_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 {
     GICv5Common *cs = ARM_GICV5_COMMON(s);
@@ -1761,6 +1860,7 @@ static void irs_vmap_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 
     if (u) {
+        remove_res_vpe_by_vmid(s, vmid);
         g_hash_table_remove(cfg->vm_cache, GINT_TO_POINTER(vmid));
     } else {
         if (!read_other_vmte_words(cs, cfg, l2_addr, l2_vmte)) {
@@ -2858,6 +2958,7 @@ static void gicv5_set_spi(void *opaque, int irq, int level)
 static void gicv5_reset_hold(Object *obj, ResetType type)
 {
     GICv5 *s = ARM_GICV5(obj);
+    GICv5Common *cs = ARM_GICV5_COMMON(obj);
     GICv5Class *c = ARM_GICV5_GET_CLASS(s);
 
     if (c->parent_phases.hold) {
@@ -2884,6 +2985,11 @@ static void gicv5_reset_hold(Object *obj, ResetType type)
             g_hash_table_remove_all(s->vmt_config[i].vm_cache);
         }
     }
+
+    if (s->res_vpe) {
+        /* No VPE is now resident on any CPU */
+        memset(s->res_vpe, 0, sizeof(*s->res_vpe) * cs->num_cpus);
+    }
 }
 
 static void gicv5_set_idregs(GICv5Common *cs)
@@ -2988,6 +3094,10 @@ static void gicv5_realize(DeviceState *dev, Error **errp)
             s->hppi[i] = g_new0(GICv5PendingIrq, cs->num_cpus);
         }
     }
+
+    if (cs->has_virt) {
+        s->res_vpe = g_new0(VPE *, cs->num_cpus);
+    }
 }
 
 static void gicv5_init(Object *obj)
@@ -3012,6 +3122,7 @@ static void gicv5_finalize(Object *obj)
 
         g_free(s->hppi[i]);
     }
+    g_free(s->res_vpe);
 }
 
 static void gicv5_class_init(ObjectClass *oc, const void *data)
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 97a141c9d0d..b7435a47b94 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -256,6 +256,8 @@ gicv5_irs_vmap_vper_write(const char *domain, uint32_t vmid, uint32_t vpeid) "GI
 gicv5_irs_vpe_selr_write(const char *domain, uint64_t selr, uint32_t status) "GICv5 IRS %s IRS_VPE_SELR written 0x%" PRIx64 " IRS_VPE_STATUSR now 0x%x"
 gicv5_irs_vpe_dbr_write(const char *domain, uint32_t vmid, uint32_t vpeid, uint8_t dbpm, uint32_t db_intid, bool db_req) "GICv5 IRS %s VM ID %u VPE %u IRS_VPE_DBR doorbell now valid: prio mask %u intid %u requested %d"
 gicv5_irs_vpe_dbr_write_nv(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u IRS_VPE_DBR doorbell info no longer valid"
+gicv5_set_resident(const char *domain, uint32_t vmid, uint32_t vpeid, uint32_t cpuidx) "GICv5 IRS %s VM ID %u VPE %u set_resident phys CPU idx %u: now resident"
+gicv5_set_non_resident(const char *domain, uint32_t cpuidx, bool db, uint8_t dbpm) "GICv5 IRS %s set_resident phys CPU idx %u: now no resident VPE; db_req %d dbpm %u"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


