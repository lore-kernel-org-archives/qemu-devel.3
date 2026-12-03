Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88048606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Rhjr0mMp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lr-0001tU-Sn; Thu, 03 Dec 2026 06:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jc-000457-8c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:24 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000xg-Hz
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:18 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so84374165e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296328; x=1796901128; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q9/4Sl5Jb0/+DGPxtqW1LREJpjGxxtRwtJWs2HvVReo=;
 b=Rhjr0mMpkPKU2qCwv7c34VirYw5eMMvwPvFqUjSUooODWK9o3izHLylNiV3ClquR24
 O915mkGpIB014LI0m402f7W+HsC/qyI6XFISlhxtj5J9r5f37jNwJpIkXd32rMnCJcLr
 p152+xrrYStOdIDPCt5PTfOoz6kWP6Vb5lCMzXgUX/gILN30D5KHwIG0PMtNFes7B9s0
 v2js3pN5X1bij+0BvVU+dQ4tFdgCKd/W7KFP0hpY1euP+9ljO7KvCl1u3Cp+jqJY/Inr
 jY0zi8TV68oe98T0plcWNlx0dcPBGZT9YvJbhl9z3cSeLD645PvctsbuRsTTOm8zWqp4
 5Zfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296328; x=1796901128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q9/4Sl5Jb0/+DGPxtqW1LREJpjGxxtRwtJWs2HvVReo=;
 b=ycO9E7UFGhcyjNBpMLVaOqyWN4ZdKORf6H+BYlrE7yEM8JFqzJ5ANCitkJvcw2UAts
 GLWvev0AN6K6nYVvJg4kxnIMf2E8u0rxN5o4Dkt7hEf/c2nnV5rA8DlPRAYG01b/h+gD
 +j5ByS/JQXrzND/cgPJWpo0u3p2GINyihCeK3LFsJIdo7k15U+5YDiFtgZ2UC8baEnVp
 DbPP4hBxYN1iyhx8f5nANqLV4bs2owSFN94ymrrH9awYK+QEIBcDfbe/vN7Q47659u4Y
 vgq3u2731KGtgvRVQY54Uv2i8PCnaor/r2F95tgEouwW+APVPOAW9iiuzzbS9gHdG3kR
 BHsg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMAOz+mtyheXioPUCBQIcKC+smcLmPZaaqTndKjo3hSl426fcw0nugGwH+MJYVDyfFGcjMaLmxM7jo@nongnu.org
X-Gm-Message-State: APuU4Z9kFtCFMDg5y+hX7/h575oUNRY+C+bYRqVOXP0Vd9f2Qkcrt2cA
 smLkjwQRYSovZ0vYiDpU6AWoAm19As0UEVtYvrCCnDGRqy3x39OTuxaliZKNgQcieOieQhr2xxP
 2dOkC
X-Gm-Gg: AZFdTZdYWPY/JFVS+BBoFduq4ApLiflThQJBa/ARaOTjCI66nTELMg1MLoGb6TnkrmE
 n0Th03hNjsm61g0fokWUw0nexJL86xJdqi6tOhHR1et7sAHp+znQ9MQ09FtsWcEJYJ3An5A6jE1
 Za7Nzc4ZdcsZJ1O0BR/xSYku+jsFwW0AFlLsyjJvu79YiBg3j6rvGwE+Yb4ywW62LEozmTVquHf
 On5e7Hcdt7tH8hKvAlXmA8OuZaHrycXfWUw5G8zwQL+YdVPynI4uvrlRqfcxnVOtG+Tj5YGXUOH
 76X9T/v75T18XcHKGkQbaYvq/JwEASSknAFOk82QsbXfdWPJkfegdSVuNL5DNl5RvVLrLL/tmfy
 x7N03Y07lVZwgA+Nr/wxZ6vY14f5oPpntVY890y41YOQeXjX5IDiwK0qA6DDuX3MIqG3fMGV3/o
 WsuaRfOprlKhUCBT/uLhJs2OepPp25xFv7/uslR2ip0YS9RhOBHJRUk9lXikk7nPXmH3ZkKHboK
 lzZ7dNlFme3voOif20aJTS+rUd51LZTVmCrJ7zl7cJKUsJwkArJzy4L7oJaBRKGiC4/FGVzMefS
 BQrGNLDJ9TbLKLgOnunXtWjx5bjfM1PuOiwwiQHyjO6qtffgDAUzPsoasTxCtUZJ5mzrhd/RaSM
 P1ETCCq2I5+4cdLOqrMwqHv9d05A+JT6/Dg==
X-Received: by 2002:a05:600c:190d:b0:4ba:2bfc:c8b5 with SMTP id
 5b1f17b1804b1-4bb888267aemr860027635e9.10.1796296327567; 
 Thu, 03 Dec 2026 03:12:07 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:06 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 45/77] hw/intc/arm_gicv5: IMplement IRS_VMT_CFGR
Date: Thu,  3 Dec 2026 11:10:46 +0000
Message-ID: <20261203111118.1380524-46-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x334.google.com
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

The ISR_VMT_CFGR register is similar to the IRS_IST_CFGR register:
the guest writes to it to specify some details of the VM table before
writing to ISR_VMT_BASER.

Implement this register, including capturing the config info in it
and the ISR_VMT_BASER register into a GICv5VMTConfig struct when the
VM table becomes valid (following the same pattern we have for
IRS_IST_BASER and IRS_IST_CFGR).

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5.h        | 10 ++++
 include/hw/intc/arm_gicv5_common.h |  1 +
 hw/intc/arm_gicv5.c                | 83 ++++++++++++++++++++++++++++--
 hw/intc/arm_gicv5_common.c         |  1 +
 hw/intc/trace-events               |  2 +-
 5 files changed, 93 insertions(+), 4 deletions(-)

diff --git a/include/hw/intc/arm_gicv5.h b/include/hw/intc/arm_gicv5.h
index d763a7939c7..785c7112fd9 100644
--- a/include/hw/intc/arm_gicv5.h
+++ b/include/hw/intc/arm_gicv5.h
@@ -30,6 +30,14 @@ typedef struct GICv5ISTConfig {
     GHashTable *lpi_cache;
 } GICv5ISTConfig;
 
+typedef struct GICv5VMTConfig {
+    hwaddr base; /* Base address */
+    MemTxAttrs txattrs; /* TX attrs to use for this table */
+    uint8_t vm_id_bits; /* number of VM ID bits for the domain */
+    bool structure; /* true if using 2-level table */
+    bool valid; /* true if this table is valid and usable */
+} GICv5VMTConfig;
+
 /*
  * This class is for TCG-specific state for the GICv5.
  */
@@ -38,6 +46,8 @@ struct GICv5 {
 
     /* This is the info from IRS_IST_BASER and IRS_IST_CFGR */
     GICv5ISTConfig phys_lpi_config[NUM_GICV5_DOMAINS];
+    /* This is the info from IRS_VMT_BASER and IRS_VMT_CFGR */
+    GICv5VMTConfig vmt_config[NUM_GICV5_DOMAINS];
 
     /* We cache the HPPI for each CPU for each domain here */
     GICv5PendingIrq *hppi[NUM_GICV5_DOMAINS];
diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index f134602d66e..fb88c39e8b4 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -90,6 +90,7 @@ struct GICv5Common {
     uint32_t irs_cr1[NUM_GICV5_DOMAINS];
     uint32_t irs_pe_selr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmt_baser[NUM_GICV5_DOMAINS];
+    uint32_t irs_vmt_cfgr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index c697e6300b9..bd83e5d191b 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1167,7 +1167,7 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         return;
     }
 
-    if (FIELD_EX64(cs->irs_vmt_baser[domain], IRS_VMT_BASER, VALID)) {
+    if (s->vmt_config[domain].valid) {
         /* If VALID is set, ADDR is RO and we can only update VALID */
         bool valid = FIELD_EX64(value, IRS_VMT_BASER, VALID);
 
@@ -1177,6 +1177,7 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         }
         cs->irs_vmt_baser[domain] = FIELD_DP64(cs->irs_vmt_baser[domain],
                                                IRS_VMT_BASER, VALID, valid);
+        s->vmt_config[domain].valid = false;
         trace_gicv5_vmt_invalid(domain_name[domain]);
         return;
     }
@@ -1184,8 +1185,60 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     cs->irs_vmt_baser[domain] = value;
 
     if (FIELD_EX64(cs->irs_vmt_baser[domain], IRS_VMT_BASER, VALID)) {
-        trace_gicv5_vmt_valid(domain_name[domain],
-                              cs->irs_vmt_baser[domain] & R_IRS_VMT_BASER_ADDR_MASK);
+        /*
+         * If the guest just set VALID then capture data into config
+         * struct and sanitize.
+         */
+        GICv5VMTConfig *cfg = &s->vmt_config[domain];
+        uint8_t vm_id_bits = FIELD_EX64(cs->irs_vmt_cfgr[domain],
+                                        IRS_VMT_CFGR, VM_ID_BITS);
+        int tableszbits;
+
+        vm_id_bits = MIN(vm_id_bits, QEMU_GICV5_VM_ID_BITS);
+
+        cfg->structure = FIELD_EX64(cs->irs_vmt_cfgr[domain],
+                                    IRS_VMT_CFGR, STRUCTURE);
+        cfg->vm_id_bits = vm_id_bits;
+        /*
+         * L2 VMTEs are always 32 bytes, and the L2 VM table is always 4KB,
+         * so 7 bits in a VM ID index the L2 table. As the L2 VMTE size
+         * and l2 index bits are constant, we don't need to precalculate
+         * them the way we do for GICv5ISTConfig.
+         */
+        cfg->base = cs->irs_vmt_baser[domain] & R_IRS_VMT_BASER_ADDR_MASK;
+        cfg->txattrs = irs_txattrs(cs, domain);
+
+        /*
+         * Enforce aligment of VM table, ignoring bits [N:0] of the address.
+         * When STRUCTURE = 0, N = VM_ID_BITS + 4
+         * When STRUCTURE = 1, N = VM_ID_BITS - 5
+         * For us, tableszbits = N + 1.
+         */
+        if (cfg->structure) {
+            /*
+             * L1 table indexed by (vm_id_bits - 7) bits, and each entry
+             * is 2^3 == 8 bytes.
+             */
+            tableszbits = vm_id_bits - 4;
+        } else {
+            /* table has 2^vm_id_bits entries of 2^5 == 32 bytes each */
+            tableszbits = vm_id_bits + 5;
+        }
+        /*
+         * tableszbits is <= 0 for the silly but valid config where
+         * STRUCTURE = 1 but VM_ID_BITS is so small that there is only
+         * one L1 table entry pointing to a single L2 table with all
+         * the VMTEs in it. In this case the R_IRS_VMT_BASER_ADDR_MASK
+         * already aligned cfg->base sufficiently.
+         */
+        if (tableszbits > 0) {
+            cfg->base &= ~MAKE_64BIT_MASK(0, tableszbits);
+        }
+
+        cfg->valid = true;
+
+        trace_gicv5_vmt_valid(domain_name[domain], cfg->base,
+                              cfg->vm_id_bits, cfg->structure);
     }
 }
 
@@ -1319,6 +1372,13 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMT_CFGR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_vmt_cfgr[domain];
+        } else {
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -1429,6 +1489,18 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vmt_baser_write(s, domain,
                             deposit64(cs->irs_vmt_baser[domain], 32, 32, data));
         return true;
+    case A_IRS_VMT_CFGR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            if (s->vmt_config[domain].valid) {
+                qemu_log_mask(LOG_GUEST_ERROR,
+                              "guest tried to write IRS_VMT_CFGR for %s "
+                              "config frame while IRS_VMT_BASER.VALID set\n",
+                              domain_name[domain]);
+            } else {
+                cs->irs_vmt_cfgr[domain] = data;
+            }
+        }
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -1695,6 +1767,11 @@ static void gicv5_reset_hold(Object *obj, ResetType type)
             g_hash_table_remove_all(s->phys_lpi_config[i].lpi_cache);
         }
     }
+
+    /* IRS_VMT_BASER and IRS_VMT_CFGR reset to 0, clear cached info */
+    for (int i = 0; i < NUM_GICV5_DOMAINS; i++) {
+        s->vmt_config[i].valid = false;
+    }
 }
 
 static void gicv5_set_idregs(GICv5Common *cs)
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 89669493b83..6a9d727bb65 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -107,6 +107,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
 
     if (cs->has_virt) {
         memset(cs->irs_vmt_baser, 0, sizeof(cs->irs_vmt_baser));
+        memset(cs->irs_vmt_cfgr, 0, sizeof(cs->irs_vmt_cfgr));
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index fd832455a77..3267b3c240c 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -246,7 +246,7 @@ gicv5_deactivate(const char *domain, const char *type, bool virtual, uint32_t id
 gicv5_spi_state(uint32_t spi_id, bool level, bool pending, bool active) "GICv5 IRS SPI ID %u now level %d pending %d active %d"
 gicv5_irs_recalc_hppi_fail(const char *domain, uint32_t iaffid, const char *reason) "GICv5 IRS %s IAFFID %u: no HPPI: %s"
 gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s IAFFID %u: new HPPI ID 0x%x prio %u"
-gicv5_vmt_valid(const char *domain, uint64_t base) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64
+gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool structure) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64 " vm_id_bits %u 2-level %d"
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 
 # arm_gicv5_common.c
-- 
2.43.0


