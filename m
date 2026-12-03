Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D230A606A339
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lYngLm1p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lx-0002Yi-2H; Thu, 03 Dec 2026 06:14:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-00049r-Ci
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:31 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jW-00019d-7C
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:24 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13506277f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296333; x=1796901133; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J55VeDSYNJpQnlqeMmHvQI9Lcmoeu/ASAfEnFsjMHJo=;
 b=lYngLm1pUwZS2DUCTLBud5ZNDcby1FMWs4o6pwH/SDxT1UJFb72h124C/YgYiXajfs
 +pfcIdNJ8Cedjdl++aiYMh58VEXCaNngStQryh7R6BcMqhh9I0Jj7SCXM+UnaEbP4a7E
 9nZMuW3NtoHFudQpOrbW/wdHDKQ+YnUC+ghCKcxQxsqKMLzIKPw1C7HwLpnV1Aaq3m+u
 ngD4BW1bo5QjqbnOPBbVUqoJQVpa10rutBKd97A8ctK97hJOUq63/rEpGngYjEMquLoR
 4+tsPhankp2+/Ufi9TfCrs3a2vSMgsln3Zhtmux6//m2Qsds5D8rfYppEPgsdsvidl1R
 +EMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296333; x=1796901133;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J55VeDSYNJpQnlqeMmHvQI9Lcmoeu/ASAfEnFsjMHJo=;
 b=AfqRHEkysztyFdmWoCtkIU7pUfkmwCM4RGDMbXNitfkBLxqPr6b16QV0ttZv6ufU5H
 lZgQYqNXP0i+ASvfgm/t+GvDGQUqDoMfEPps+wgHQnrzacZ/iiTjVEYpymYv+Dd97bKK
 naKOCxo6cotBtGBCrQdCivvLsd7dMUuHqWcxpjjlm9ww/D8vHObgEQCOEQiAnhoyX54g
 qRTFzzs96gye1neRG/fe9a6SOv9Io5sgCan+WHjuwRJ6E6W/pPZBeBmWMKsm+Kp2rC5k
 RNn/Xm+hDltIpLU5HXBG4F7sbXFMF/A2NjMraPejrXPcEzqr/iasltULjs3eZkd5MENF
 Xpdw==
X-Forwarded-Encrypted: i=1;
 AL+hErErVYhuzm5ns2BkGT0w5rtqW2ZAmojPwyByJ8CMKFBmDsBYXDPjshcexw/k5J3Gl8WKcNqsBBrIJCyE@nongnu.org
X-Gm-Message-State: APuU4Z+cY26MiI+okV5qQ/po27jpf6Lqk6YWgGeE760Gfsf34YrdNXT9
 Ri0bjKNxkFsRTOP8J0aajyGoicH+qG+nEk9sNxM/eSqhiNvPd0dx22SLH76+dpAfoJE=
X-Gm-Gg: AZFdTZchfPKkDSbbt3j9cbnRTuQIeAnWoUZ2rfTcHk4cgYFlJ2g6krKVM3J4hcTT0wd
 yl9g8cJtNyi6rp2qCWZfhfxU9+X+WIfa/N5oR1D1ar+rPNB/un4riPgbXp3pJAgf6hQCfe33LTi
 GmxxkylXRYSmHhsOXkrC6Ahd1TWcfgofaySyNNIvCVEcWMfLyJRxsDOXnI/v3Zx9YKkApX6SVTj
 FxbwJmGwelmbPqYy055QqsWzISyZmj1C9Dc9UqOmpTWQNX/AoJxjl0dcv9IOTriWvijPzui6V/P
 W1crnU12dDGk1XMPOrWdcfJ2OzgG2absPykw6RhJbOdw57rbKc5v/56L+Zc2h1Iz7XijvVLF96Z
 QajH6SbTEUrKK7/e8ahUikhBiFSHYAoLxO3uRBBhBB3jq3QUfXiSGYHD5cbUGDIlZ7IlArACaeC
 TVj2GTDfM8dDi23TmMUQExpymlwc1/TEp1tjndqcNWr5hJhKLCng5143odNAqv5Q4M2X8oNV9bd
 FXRtznoojaeBmMScGvxpRskYWPIn5XA4xcmCFWjpoEkj0dPi+bn2XXm8CXBPzAnE8rTlvnxQvsm
 6hiH6N4EbXX5Bde5332cGAWFfY7SPhARZrO/uQBiG/YoVU07QFusDmCXWS3Ao+z4eYvScfGoGhs
 8hTXYcJo+A2iCd8nJUYJofQAM0Ppaax8o+w==
X-Received: by 2002:a05:6000:18ad:b0:4cc:2387:f571 with SMTP id
 ffacd0b85a97d-4cc2387f646mr10586328f8f.36.1796296332761; 
 Thu, 03 Dec 2026 03:12:12 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:12 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 51/77] hw/intc/arm_gicv5: Implement IRS_VMAP_VISTR
Date: Thu,  3 Dec 2026 11:10:52 +0000
Message-ID: <20261203111118.1380524-52-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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

A VM in the VM table does not have to specify the LPI and
SPI ISTs up-front. Instead, it can leave the VMTE LPI_IST_VALID
or SPI_IST_VALID bits 0, and set up the IST later using
IRS_VMAP_VISTR. The sequence here is:
 * software writes to the L2 VM table entry to set the
   configuration fields associated with the IST
 * software writes to IRS_VMAP_VISTR
 * the IRS reads the info from the L2 VM table entry,
   sets up the IST, and writes to the VALID bit in the
   L2 VM table entry

Software can also use IRS_VMAP_VISTR to change an IST from
valid to invalid.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |   1 +
 hw/intc/arm_gicv5.c                | 154 +++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |   1 +
 hw/intc/trace-events               |   1 +
 4 files changed, 157 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 5707111b98a..19e13693de9 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -93,6 +93,7 @@ struct GICv5Common {
     uint32_t irs_vmt_cfgr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_l2_vmtr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_vmr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmap_vistr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 2eb85d0e504..37114b30620 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1432,6 +1432,29 @@ static void irs_clean_vm_cache(GICv5Common *cs, GICv5VMTConfig *cfg)
     g_hash_table_foreach_remove(cfg->vm_cache, irs_clean_vm_cache_entry, &ud);
 }
 
+static void invalidate_vlpi_ist_config(GICv5Common *cs, GICv5Domain domain,
+                                       VMTE *vmte)
+{
+    /*
+     * Make the VLPI IST invalid. The caller must also update the
+     * VALID bit in the L2 VMTE in guest memory.
+     * We must write any cached VLPI IST info back to guest memory,
+     */
+    irs_clean_lpi_cache(cs, &vmte->lpi_ist);
+    vmte->lpi_ist.valid = false;
+}
+
+static void invalidate_vspi_ist_config(GICv5Common *cs, GICv5Domain domain,
+                                       VMTE *vmte)
+{
+    /*
+     * Make the VSPI IST invalid. The caller must also update the
+     * VALID bit in the L2 VMTE in guest memory.
+     */
+    irs_clean_lpi_cache(cs, &vmte->spi_ist);
+    vmte->spi_ist.valid = false;
+}
+
 static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 {
     GICv5Common *cs = ARM_GICV5_COMMON(s);
@@ -1667,6 +1690,101 @@ txfail:
                   "physical address 0x" HWADDR_FMT_plx "\n", vmid, l1_addr);
 }
 
+static void irs_vmap_vistr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid = FIELD_EX64(value, IRS_VMAP_VISTR, VM_ID);
+    bool m = FIELD_EX64(value,  IRS_VMAP_VISTR, M);
+    /* U = 0 for "make invalid", 1 for "make valid" */
+    bool valid = !FIELD_EX64(value,  IRS_VMAP_VISTR, U);
+    GICv5IntType type = FIELD_EX64(value, IRS_VMAP_VISTR, TYPE);
+    uint64_t l2_vmte[L2_VMTE_WORDS];
+    MemTxResult res;
+    VMTE *vmte;
+    bool was_valid;
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
+        /* Whole register RAZ/WI if no virt or no VM table */
+        return;
+    }
+
+    /* M bit is WO/UNKNOWN; write the other fields */
+    cs->irs_vmap_vistr[domain] = value & ~R_IRS_VMAP_VISTR_M_MASK;
+
+    /*
+     * M = 0 and bad VMID must be ignored; invalid TYPE is
+     * UNPREDICTABLE, and we choose to ignore
+     */
+    if (!m || vmid >= (1 << cfg->vm_id_bits) ||
+        (type != GICV5_LPI && type != GICV5_SPI)) {
+        return;
+    }
+
+    trace_gicv5_irs_vmap_vistr_write(domain_name[domain], vmid,
+                                     inttype_name(type),
+                                     valid ? "valid" : "invalid");
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    if (!vmte) {
+        /* VM is not valid */
+        return;
+    }
+
+    was_valid = type == GICV5_LPI ? vmte->lpi_ist.valid : vmte->spi_ist.valid;
+    /* Ignore request to make IST valid/invalid when it already is so */
+    if (valid == was_valid) {
+        return;
+    }
+
+    if (!read_first_vmte_word(cs, cfg, vmte->vmte_addr, l2_vmte) ||
+        !read_other_vmte_words(cs, cfg, vmte->vmte_addr, l2_vmte)) {
+        goto txfail;
+    }
+
+    switch (type) {
+    case GICV5_LPI:
+        l2_vmte[2] = FIELD_DP64(l2_vmte[2], L2_VMTE_2, LPI_IST_VALID, valid);
+        address_space_stq_le(&cs->dma_as,
+                             vmte->vmte_addr + sizeof(uint64_t) * 2,
+                             l2_vmte[2], cfg->txattrs, &res);
+        if (res != MEMTX_OK) {
+            goto txfail;
+        }
+
+        if (valid) {
+            initialize_vlpi_ist_config(cs, domain, vmte, l2_vmte);
+        } else {
+            invalidate_vlpi_ist_config(cs, domain, vmte);
+        }
+        break;
+    case GICV5_SPI:
+        l2_vmte[3] = FIELD_DP64(l2_vmte[3], L2_VMTE_3, SPI_IST_VALID, valid);
+        address_space_stq_le(&cs->dma_as,
+                             vmte->vmte_addr + sizeof(uint64_t) * 3,
+                             l2_vmte[3], cfg->txattrs, &res);
+        if (res != MEMTX_OK) {
+            goto txfail;
+        }
+
+        if (valid) {
+            initialize_vspi_ist_config(cs, domain, vmte, l2_vmte);
+        } else {
+            invalidate_vspi_ist_config(cs, domain, vmte);
+        }
+        break;
+    default:
+        g_assert_not_reached();
+    }
+    return;
+
+txfail:
+    /* Reportable with EC=0x0 if sw error reporting implemented */
+    qemu_log_mask(LOG_GUEST_ERROR, "L2 VMTE update failed for VMID 0x%x at "
+                  "physical address 0x" HWADDR_FMT_plx "\n",
+                  vmid, vmte->vmte_addr);
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -1838,6 +1956,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VISTR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vistr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMAP_VISTR + 4:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vistr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -1978,6 +2112,15 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vmap_vmr_write(s, domain,
                            deposit64(cs->irs_vmap_vmr[domain], 32, 32, data));
         return true;
+    case A_IRS_VMAP_VISTR:
+        irs_vmap_vistr_write(s, domain,
+                             deposit64(cs->irs_vmap_vistr[domain], 0, 32, data));
+        return true;
+    case A_IRS_VMAP_VISTR + 4:
+        irs_vmap_vistr_write(s, domain,
+                             deposit64(cs->irs_vmap_vistr[domain],
+                                       32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -2086,6 +2229,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VISTR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = cs->irs_vmap_vistr[domain];
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -2107,6 +2258,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMAP_VMR:
         irs_vmap_vmr_write(s, domain, data);
         return true;
+    case A_IRS_VMAP_VISTR:
+        irs_vmap_vistr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 19338ad5b9c..181171e000b 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -110,6 +110,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmt_cfgr, 0, sizeof(cs->irs_vmt_cfgr));
         memset(cs->irs_vmap_l2_vmtr, 0, sizeof(cs->irs_vmap_l2_vmtr));
         memset(cs->irs_vmap_vmr, 0, sizeof(cs->irs_vmap_vmr));
+        memset(cs->irs_vmap_vistr, 0, sizeof(cs->irs_vmap_vistr));
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 623953b8ddf..e8b4a5108e5 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -250,6 +250,7 @@ gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool stru
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
 gicv5_cache_vmte(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u valid and cached"
+gicv5_irs_vmap_vistr_write(const char *domain, uint32_t vmid, const char *type, const char *what) "GICv5 IRS %s VM ID %u %s IST now %s"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


