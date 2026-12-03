Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4FB606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DNHMg8xj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lt-00028W-QQ; Thu, 03 Dec 2026 06:14:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jZ-00044u-UX
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:21 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000wQ-Id
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:17 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso6315152f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296328; x=1796901128; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VC65sxpwUzfB8vqvhxdSLQBKL9QUFbyAz/CwIQ8Rq+I=;
 b=DNHMg8xjh6XUXdNUdsAIKQzip7+oAQIoW3Aad9TI04UU6j5LLda2NmL18mULegu3ev
 8+A9AGTrWC4ayv0w7WYuiTLoocPNcM0FEgJ4HRznK4DV9oyaLGYGiuUoszLdHldYAhur
 OYgRhW0aNxHBWBE1+eN8geU9WqbKsB0gl7B8wKU8G966M4WcTVtTCg4KNQ7mdUj0F3uD
 TflsHsMK1WITRO0Wt2mJxDtPYFA8JDOz5eSU/CDL+xvkTGEnNMGTAvd/IuqZudTn7/WS
 LlidPkC7pS30FqqoHFHMZnlnDdVwp4EalNtPs6mjmNCY7VoWz+ynbkyDcu8trjNWX+gO
 IJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296328; x=1796901128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VC65sxpwUzfB8vqvhxdSLQBKL9QUFbyAz/CwIQ8Rq+I=;
 b=q7CymiB48Kp4Wlp3H5IE4yUgvz82N0aBaHetkPhY83EttJ3KkgXZnr1cYpvZ1Zh6n2
 Z+Db6dDwnZrq32XgO8/bCXJNhno3cH/hO8FYW9SJEXmq0Gjfcckkj8Tk7NNctdBLU+Ng
 xHQRrBcrcii+/c+k6conRQGbpUfFM5SKR58qlJPAl+EM1h5rb1grdo3BVijXe0lPEaZN
 SmWgydyrQPlaW6lgUX4se49v0pbOmHH0K6jxkqeD2oC7NpxGHFvK22PSKWbytoLlHLqI
 Nnk0VsI26aj2cWPeCQfzLwebr6g/7EmsHaHN1qbeyKQ6qTmas29PojujyTr4sK1QG2zJ
 ljpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFNJu2FDYcwyC/iT1+EO+OKFM5CZuavIYngNxvmduV6bZOeldq0aTb4RN/oPiNoFTvZOGSmOOMCHH67@nongnu.org
X-Gm-Message-State: APuU4Z9AVnwwF6hBfYshJTrXM/Bro3R2YnlC80ShcpAJIk9xqcnx9veM
 /Z4jKSffHy4EnKILfZcOcJBtP03WBXU2RXQAtoD6NIje3S26ZCIuSFTrY5Xr6SvEkac=
X-Gm-Gg: AZFdTZft9PgN/tO+SdwJ18+3J6u1RxksQ2rAWI791xPfZmTnkPwXwIhW4CeIZG/AOnW
 IFJ5l2J893bWi5ZydGrqldaMkLRKQTn4JQDowsuzQKtrgtzXGUd2jGefFM3FejdYlCPx2K1Uym/
 DSmSoxnGGEIOuuzGrUqk6bX08Y9I8gd/EcL5Zjm22tIUZ02QrDvOZZBNxLo4z46D6khSUJiwycQ
 f//Cf7stjWH0+KnuRbd2GyarsX7t7eECeAYnkMYY7yV5QQj8V41W1UTDlxRy8hWqlliGTuxx0KZ
 U4cH5faJ6QLTrFZvznEpZhXJ4Il7RzwhzUnGOZ68ciVYOU2XebD9mk3VC0UReqaXY6H+weZEW9q
 htMUPBaA+lN6KitCJxTVdAPJEagFdP7wRWpCeiguncaE6cmKGRA8uY+LG1bwgpjMJautZPhM5Gu
 CO0jqgDdKxW5maaiE8Ef4khgQgZPmBcuv7yDemDGmlcSE2N97MLEuvM9GNCiCSLZXQ+yce+1Bnw
 QjUGCRVPZPgWcq3P/aGHgWQxq+Pi0vaBRYsn3yjpzSyBHm285MV23XxPAy6X511FI0PGztG+1aT
 iXrgXDTfmgRSOBdYsvWNwSj9KU7VIIPd/dham5tpU1q0huVP6chiCdu9fsPxq5AShEfbZaE4VXV
 +vQf0Ya+CPHI2/t1JBv3m8LwNeFkraJsJqQ==
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4abb3956374mr84693385f8f.42.1796296328430; 
 Thu, 03 Dec 2026 03:12:08 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:07 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 46/77] hw/intc/arm_gicv5: Implement IRS_VMAP_L2_VMTR
Date: Thu,  3 Dec 2026 11:10:47 +0000
Message-ID: <20261203111118.1380524-47-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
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

The IRS_VMAP_L2_VMTR register allows the guest to make a level 2 VM
table valid.  It's similar to what the IRS_MAP_L2_ISTR register does
for the IST, but it's 64 bits, and so it is R/W and has an M bit for
"actually do the operation" so that the guest can write it as two 32
bit halves.  Since we don't cache anything yet, all the "make valid"
operation needs to do is write to the VALID bit in the L1 table entry
in guest memory.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |   1 +
 include/hw/intc/arm_gicv5_regs.h   |   9 +++
 hw/intc/arm_gicv5.c                | 114 +++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |   1 +
 4 files changed, 125 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index fb88c39e8b4..19700c7d5e3 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -91,6 +91,7 @@ struct GICv5Common {
     uint32_t irs_pe_selr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmt_baser[NUM_GICV5_DOMAINS];
     uint32_t irs_vmt_cfgr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmap_l2_vmtr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index 997444a0195..3fe82330873 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -270,6 +270,15 @@ FIELD(L2_ISTE, HWU, 9, 2)
 FIELD(L2_ISTE, PRIORITY, 11, 5)
 FIELD(L2_ISTE, IAFFID, 16, 16)
 
+FIELD(L1_VMTE, VALID, 0, 1)
+FIELD(L1_VMTE, L2_ADDR, 12, 44)
+
+/*
+ * L2 VMTEs are always 32 bytes, and the L2 table is always 4KB,
+ * so the lower 7 bits in a VM ID index the L2 table.
+ */
+#define VMT_L2_IDX_BITS 7
+
 /*
  * Format used for gicv5_request_config() return value, which matches
  * the ICC_ICSR_EL1 bit layout.
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index bd83e5d191b..a5468b8d61e 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -482,6 +482,19 @@ static void put_l2_iste(GICv5Common *cs, const GICv5ISTConfig *cfg,
     write_l2_iste_mem(cs, cfg, h->l2_iste_addr, h->l2_iste);
 }
 
+static hwaddr l1_vmte_addr(GICv5Common *cs, const GICv5VMTConfig *cfg,
+                           uint32_t vmid)
+{
+    /*
+     * In a 2-level VMT configuration, return the address of the L1
+     * VMT entry for this VM ID.  The bottom VMT_L2_IDX_BITS of the
+     * ID value are the index into the L2 table, and the higher bits
+     * of the ID index the L1 table. The L1 table entries are 8 bytes.
+     */
+    uint32_t l1_index = vmid >> VMT_L2_IDX_BITS;
+    return cfg->base + (l1_index * 8);
+}
+
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual)
 {
@@ -1242,6 +1255,67 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 }
 
+static void irs_vmap_l2_vmtr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid = FIELD_EX64(value, IRS_VMAP_L2_VMTR, VM_ID);
+    bool m = FIELD_EX64(value, IRS_VMAP_L2_VMTR, M);
+    hwaddr l1_addr;
+    uint64_t l1_vmte;
+    MemTxResult res;
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid || !cfg->structure) {
+        /*
+         * The whole register is RAZ/WI if no virt, or if the VM
+         * table is invalid or not 2 level.
+         */
+        return;
+    }
+
+    /*
+     * Otherwise, write to the register. The M bit is WO/UNKNOWN,
+     * and we make sure it is 0, so that a 32-bit write to the low
+     * half of the register never appears to have the M bit set.
+     */
+    cs->irs_vmap_l2_vmtr[domain] = value & ~R_IRS_VMAP_L2_VMTR_M_MASK;
+
+    if (!m || vmid >= (1 << cfg->vm_id_bits)) {
+        /*
+         * If guest didn't actually ask to make the L2 table valid, or
+         * the ID is out of range, do nothing except the register update.
+         */
+        return;
+    }
+
+    /* Find the relevant L1 VMTE and set its VALID bit */
+    l1_addr = l1_vmte_addr(cs, cfg, vmid);
+
+    l1_vmte = address_space_ldq_le(&cs->dma_as, l1_addr, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
+    if (FIELD_EX64(l1_vmte, L1_VMTE, VALID) == 1) {
+        /* L2 VM table already valid is "no effect" */
+        return;
+    }
+
+    l1_vmte = FIELD_DP64(l1_vmte, L1_VMTE, VALID, 1);
+
+    address_space_stq_le(&cs->dma_as, l1_addr, l1_vmte, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
+    return;
+
+txfail:
+    /* Reportable with EC=0x0 if sw error reporting implemented */
+    qemu_log_mask(LOG_GUEST_ERROR, "L1 VMTE update failed for VMID 0x%x at "
+                  "physical address 0x" HWADDR_FMT_plx "\n", vmid, l1_addr);
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -1379,6 +1453,24 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_L2_VMTR:
+        if (gicv5_domain_has_virt(cs, domain) &&
+            s->vmt_config[domain].valid && s->vmt_config[domain].structure) {
+            *data = extract64(cs->irs_vmap_l2_vmtr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table or VM table not 2 level */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMAP_L2_VMTR + 4:
+        if (gicv5_domain_has_virt(cs, domain) &&
+            s->vmt_config[domain].valid && s->vmt_config[domain].structure) {
+            *data = extract64(cs->irs_vmap_l2_vmtr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table or VM table not 2 level */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -1501,6 +1593,16 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
             }
         }
         return true;
+    case A_IRS_VMAP_L2_VMTR:
+        irs_vmap_l2_vmtr_write(s, domain,
+                               deposit64(cs->irs_vmap_l2_vmtr[domain],
+                                         0, 32, data));
+        return true;
+    case A_IRS_VMAP_L2_VMTR + 4:
+        irs_vmap_l2_vmtr_write(s, domain,
+                               deposit64(cs->irs_vmap_l2_vmtr[domain],
+                                         32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -1592,6 +1694,15 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_L2_VMTR:
+        if (gicv5_domain_has_virt(cs, domain) &&
+            s->vmt_config[domain].valid && s->vmt_config[domain].structure) {
+            *data = cs->irs_vmap_l2_vmtr[domain];
+        } else {
+            /* RAZ/WI if no virt or no VM table or not 2-level */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -1607,6 +1718,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMT_BASER:
         irs_vmt_baser_write(s, domain, data);
         return true;
+    case A_IRS_VMAP_L2_VMTR:
+        irs_vmap_l2_vmtr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 6a9d727bb65..945257fef2c 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -108,6 +108,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
     if (cs->has_virt) {
         memset(cs->irs_vmt_baser, 0, sizeof(cs->irs_vmt_baser));
         memset(cs->irs_vmt_cfgr, 0, sizeof(cs->irs_vmt_cfgr));
+        memset(cs->irs_vmap_l2_vmtr, 0, sizeof(cs->irs_vmap_l2_vmtr));
     }
 }
 
-- 
2.43.0


