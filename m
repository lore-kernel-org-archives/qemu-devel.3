Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C43606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zl8K9g3s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kq-0007qK-CM; Thu, 03 Dec 2026 06:13:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jW-0003zd-DQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:14 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jS-0000vu-Td
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:13 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so2316731f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296329; x=1796901129; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y5lj74VAjSIIEghKpDXJhcyctflBcXiEXn7VssbFDIY=;
 b=Zl8K9g3scZqLhgwX3WWYKdnxaugLqvCyXYbpiDXZK6gJzyx52dqb7jkD+xOK1YS/zu
 0Lbcqm53KhovD7dlLVk31AOiNVsM3xpC5u6hv7/lUrpUA6GW4QYQEwnyv0CWUfR+tR0O
 zoY2NUo/bEbwj99wjvV7YMBKWnpm6AHj6KUkZBhbKHe18EpB0y+touscAqlYH7fIBRb2
 t5TyGVYjv8PkZMhFxrcM3Gz1q/qVeR5D9u0kksNi8y5avQwVWzWneNiQIsL6r4OC4IG+
 B3w64Brcf0g8k+mEZl9iz5b0clZ/fqNXqMPrZa2wna4gW+dyAnqwG/BSrYjbqM1laJYy
 5Mhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296329; x=1796901129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y5lj74VAjSIIEghKpDXJhcyctflBcXiEXn7VssbFDIY=;
 b=oJnHQIBqlLCjt9XhLScyFBmToX0WrqyIs4vj5Ooi1zjwA3OH/t/zU+XLazq4QAvWBX
 k+4NJ/uwzAMayM8tKSHHjYHJzpQ98tRybC2gwDHrAJr5tyyJdTKLR5PqQ72fYhM2vV9U
 OnjzfjgOO4MN1fPAuza+OKfdUd9u+ailJx/FLQLw4RyJrKOq8PdNKwRFq9Tbg9fTPVog
 zZVJ9bhqZhxp+5ntkOVXZMgqZDi6XROrCU1fTbEI5hs8mOBXHhyO/sKttdkhyFegWXKQ
 PXbDTgIh3AToSeGi+3RAw/lmITCQiFOvhLIXK2bxTSA70AhSY/SE2f5al+vSSKb/xqvZ
 NN/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEqDa/bM8gBvCQBtufOVaZkWXxGe9qQdBsqoZWM3+SoYj6p/SnpKmJr5mhupTPbrlw6ukey1zhcOs2L@nongnu.org
X-Gm-Message-State: APuU4Z/+n6O9QrNJ9fuuJcAW4lrj/nwVKq0RnAyD5O/nf5DGXbvrvGEB
 IVLJZ/eMlSo9tIMw/vehsYqsp14gac2ttt5p15Yb0X55r0/MbT0C8tywQjigk+B8De8=
X-Gm-Gg: AZFdTZduNtRn374R7EjmRSCm64IzBoECIwedTXQQ6x0rRfhCToEixuRrtPYqQdbm4yD
 8Bky78LQdUiM+FCuLLoVQ9zKCr2rI5MbEuw3GotTtlSmruSnYgduTxWn0YeYNJ64Df+n17pOaMf
 Jj4kUL3iaHeLD2xJ84kSE6KXwKHobLhX4WUhN7KR8TYKr9hhNDK05vS+VVLeewrzJTwMtmPQLn7
 Ll7QbwAOIgZe2HlmW/DnpQCapaIoBkC7qt7NpS6nldskppcHmiVDJz03U3pRKx59OAUFuQ/rH6O
 dVptCJf7oA6Kh7xuXInH5y7phiDFvt0VvAPYK9suf5emxR6WlNR8pIW3yVkLxPUjThaaXTGQaYg
 zJm31tEv0fCcEsXMLpnXp9GImYFcGrYyO7MUDQms228UqkYYv79MfCnZ8VCOnTGifbhsWRrFtmS
 koshd6kGchMj4k+7Ht/jbTB/gkeMNapZgNCpnImQFGCFEw9TGE9pTEazHQ2WW9dneQrXdZ76Xkg
 m/V9UanCmEum0KY6r7+JPBVmFwUAVKx/l7++WEEZ51hJXAKNKLEA0eWxuALtWTZuwnsB+ffjNM+
 bhuv06rDmUuX20Vr4Q5koPiiS9Mjnnt7okMXjRaS+81DxWwyALi98xJiRUaEBBYPWh28ohqtOe5
 rDQQqWvW8xcH9XA9jf7Ay54m2hzaFU1rBLQ==
X-Received: by 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id
 ffacd0b85a97d-4abb27268e7mr60168505f8f.26.1796296329306; 
 Thu, 03 Dec 2026 03:12:09 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:08 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 47/77] hw/intc/arm_gicv5: Implement IRS_VMAP_VMR
Date: Thu,  3 Dec 2026 11:10:48 +0000
Message-ID: <20261203111118.1380524-48-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x431.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IRS_VMAP_VMR register lets the guest mark a VM as valid.  This is
a 64-bit register similar in operation to IRS_VMAP_L2_VMTR.

We are eventually going to want to cache the information in a VM
table entry, but for the moment implement the "make valid" operation
as simply writing 1 to the VALID bit in the L2 VMTE.

Note that unlike many of the other address fields in GICv5 data
structures, we don't need to clear any of the low bits in
L1_VMTE.L2_ADDR beyond masking with R_L1_VMTE_L2_ADDR_MASK.  This is
because a level 2 VMT is always 4KB and so the alignment is fixed;
the mask clears the low 12 bits, enforcing 4KB alignment.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |  1 +
 include/hw/intc/arm_gicv5_regs.h   | 21 +++++++
 hw/intc/arm_gicv5.c                | 94 ++++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |  1 +
 hw/intc/trace-events               |  1 +
 5 files changed, 118 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 19700c7d5e3..5707111b98a 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -92,6 +92,7 @@ struct GICv5Common {
     uint64_t irs_vmt_baser[NUM_GICV5_DOMAINS];
     uint32_t irs_vmt_cfgr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_l2_vmtr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmap_vmr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index 3fe82330873..764117d5d1b 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -273,6 +273,27 @@ FIELD(L2_ISTE, IAFFID, 16, 16)
 FIELD(L1_VMTE, VALID, 0, 1)
 FIELD(L1_VMTE, L2_ADDR, 12, 44)
 
+/* The L2 VMTE is 32 bytes, four 64-bit words */
+FIELD(L2_VMTE_0, VALID, 0, 1)
+FIELD(L2_VMTE_0, VMD_ADDR, 3, 53)
+
+FIELD(L2_VMTE_1, VPET_ADDR, 3, 53)
+FIELD(L2_VMTE_1, VPE_ID_BITS, 59, 5)
+
+FIELD(L2_VMTE_2, LPI_IST_VALID, 0, 1)
+FIELD(L2_VMTE_2, LPI_IST_L2SZ, 1, 2)
+FIELD(L2_VMTE_2, LPI_IST_ADDR, 6, 50)
+FIELD(L2_VMTE_2, LPI_ISTSZ, 56, 2)
+FIELD(L2_VMTE_2, LPI_IST_STRUCTURE, 58, 1)
+FIELD(L2_VMTE_2, LPI_ID_BITS, 59, 5)
+
+FIELD(L2_VMTE_3, SPI_IST_VALID, 0, 1)
+FIELD(L2_VMTE_3, SPI_IST_L2SZ, 1, 2)
+FIELD(L2_VMTE_3, SPI_IST_ADDR, 6, 50)
+FIELD(L2_VMTE_3, SPI_ISTSZ, 56, 2)
+FIELD(L2_VMTE_3, SPI_IST_STRUCTURE, 58, 1)
+FIELD(L2_VMTE_3, SPI_ID_BITS, 59, 5)
+
 /*
  * L2 VMTEs are always 32 bytes, and the L2 table is always 4KB,
  * so the lower 7 bits in a VM ID index the L2 table.
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index a5468b8d61e..410b7b45251 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1308,6 +1308,65 @@ static void irs_vmap_l2_vmtr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         goto txfail;
     }
 
+    trace_gicv5_vmap_l2_vmtr(domain_name[domain], vmid);
+
+    return;
+
+txfail:
+    /* Reportable with EC=0x0 if sw error reporting implemented */
+    qemu_log_mask(LOG_GUEST_ERROR, "L1 VMTE update failed for VMID 0x%x at "
+                  "physical address 0x" HWADDR_FMT_plx "\n", vmid, l1_addr);
+}
+
+static void irs_vmap_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid = FIELD_EX64(value, IRS_VMAP_VMR, VM_ID);
+    bool m = FIELD_EX64(value,  IRS_VMAP_VMR, M);
+    bool u = FIELD_EX64(value,  IRS_VMAP_VMR, U);
+    hwaddr l1_addr, l2_addr;
+    uint64_t l1_vmte, l2_vmte_0;
+    MemTxResult res;
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
+        /* Whole register RAZ/WI if no virt or no VM table */
+        return;
+    }
+
+    /* M bit is WO/UNKNOWN; write the other fields */
+    cs->irs_vmap_vmr[domain] = value & ~R_IRS_VMAP_VMR_M_MASK;
+
+    if (!m || vmid >= (1 << cfg->vm_id_bits)) {
+        return;
+    }
+
+    /* Find the L1 VMTE */
+    l1_addr = l1_vmte_addr(cs, cfg, vmid);
+    l1_vmte = address_space_ldq_le(&cs->dma_as, l1_addr, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
+    if (FIELD_EX64(l1_vmte, L1_VMTE, VALID) == 0) {
+        /* No effect if L2 VM table is not valid */
+        return;
+    }
+
+    l2_addr = l1_vmte & R_L1_VMTE_L2_ADDR_MASK;
+
+    l2_vmte_0 = address_space_ldq_le(&cs->dma_as, l2_addr, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
+    l2_vmte_0 = FIELD_DP64(l2_vmte_0, L2_VMTE_0, VALID, !u);
+
+    address_space_stq_le(&cs->dma_as, l2_addr, l2_vmte_0, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
     return;
 
 txfail:
@@ -1471,6 +1530,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VMR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vmr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMAP_VMR + 4:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vmr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -1603,6 +1678,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
                                deposit64(cs->irs_vmap_l2_vmtr[domain],
                                          32, 32, data));
         return true;
+    case A_IRS_VMAP_VMR:
+        irs_vmap_vmr_write(s, domain,
+                           deposit64(cs->irs_vmap_vmr[domain], 0, 32, data));
+        return true;
+    case A_IRS_VMAP_VMR + 4:
+        irs_vmap_vmr_write(s, domain,
+                           deposit64(cs->irs_vmap_vmr[domain], 32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -1703,6 +1786,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VMR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = cs->irs_vmap_vmr[domain];
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -1721,6 +1812,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMAP_L2_VMTR:
         irs_vmap_l2_vmtr_write(s, domain, data);
         return true;
+    case A_IRS_VMAP_VMR:
+        irs_vmap_vmr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 945257fef2c..19338ad5b9c 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -109,6 +109,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmt_baser, 0, sizeof(cs->irs_vmt_baser));
         memset(cs->irs_vmt_cfgr, 0, sizeof(cs->irs_vmt_cfgr));
         memset(cs->irs_vmap_l2_vmtr, 0, sizeof(cs->irs_vmap_l2_vmtr));
+        memset(cs->irs_vmap_vmr, 0, sizeof(cs->irs_vmap_vmr));
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 3267b3c240c..439739088d0 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -248,6 +248,7 @@ gicv5_irs_recalc_hppi_fail(const char *domain, uint32_t iaffid, const char *reas
 gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s IAFFID %u: new HPPI ID 0x%x prio %u"
 gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool structure) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64 " vm_id_bits %u 2-level %d"
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
+gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


