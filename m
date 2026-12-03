Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D24606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O3+tLuuw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mi-0006JD-97; Thu, 03 Dec 2026 06:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4k1-0004lu-3O
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ju-0002KD-CT
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:44 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so12676135f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296357; x=1796901157; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VG59moPDc5JBc02qvDXKUexStO5X1h6Z1yp0nYc9lgM=;
 b=O3+tLuuwaDc6DodZtS5T6VFLkwcEJcZZrxtzvg6wVvkbf8VkBX/9hCWPla241Z+YtL
 F1R6NpRtRyheah2j9b03GbNZaxmAS2JVVg/7+lkZUlcY0oybquYvGdcCVGTRteMU7dov
 ENStB+6bInMDDKLxw+Sr3U37uQAYRTWklRd3XPlCrlZ1Lg99P2D9NRjMKOz3Fyz/E2AS
 uHqWvAXZU4DNKAwlBve5I/B3JOn5u8DbJ3+5X4jVQU2EgJ7BYnCtc3dR28DsFZQC1JYA
 tw5fJ0mBfCHLfk/d8lDponPA9m22xJJjJXsMA2arONtCjRRvcE8I0Nq651VR/+w3eHHo
 zrKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296357; x=1796901157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VG59moPDc5JBc02qvDXKUexStO5X1h6Z1yp0nYc9lgM=;
 b=TVNtA6Kk+6QLdIyg6XvPKouKAGagCsSw4dyUKmFUv3GHS6olpkHFjlLzxABNbCruTr
 VAzgYR6rm7Gf8Ei1AZ+I2y8qU+9BSsj1eqGqU61hXPPxi9DQ28hCPkxsskiG/cxLiyt6
 N+36xCCPUJGrPcVRnrz59MPzRu5KmkPNKU5o3UOTnyWdLogbDn69Tf+Y4n9dqbeIHT3A
 TIKhkawIeWY8hoMXDoDExLn0X3rX5NO9ewUVp/06wbgpAxaqqBXCMYb5eIOYFl+71AH8
 XgkzrPQczrYDgDmwI09oX727Byx1sAYosx8+jLxec+g0X2LcckFzYTIxPzpH15/g6JHj
 HJjA==
X-Forwarded-Encrypted: i=1;
 AL+hErHGN/Lf44ADGiTnH8BGlIQyUqBrHbrlSocnJ6PQkOlkk+E3M+WYPcTcNwx08nE0Y+1p29YvGYmbosRB@nongnu.org
X-Gm-Message-State: APuU4Z+lRiDAeDV6Yu0As5hHL3WrMI83Co+o34NGef/hhHdRmhP3sPsh
 oVNVLMzr5WQs88blwYSMj4buRIQjgh1yaYRrTRKWO3bqs3VXNCHHIwfew0ybmiG4z4g=
X-Gm-Gg: AZFdTZcH2XW0dl7pd7ooFN78yBoRBHrlPh/U5fedj4wFx37LTvhRHxFYBr6ypIn+wB7
 klhFKsLwvmfV+PXZ0G7AlZ+lNrXcRGzJfyY69mUDXJ3AfdPfRq55IOqD8o0ZyHiMvKWFCr1VA1R
 ACbsbNUbvUHO51CYHa2wFsaLtYip2UY4zI5NKrcOVDHzXNjJPlz0EWvXjvoRHbhbXsrT1LRi4fM
 vzYMv4omk7y7XzzY9B1y634Yg1uieJD0Ar1B1RX8MnUKgfBR25WLOH3elIkvVa121E2nwQ8zg/j
 TwtmkAEioLnu6kaJaPyRZ5VN00l5OyWx2nvhXG01xcOXlgjc+t84t8ES09gFtMctfKdMVCUx9z4
 0jbJuguWCkb7coa/LxdWu0FXPbkjmP3dH9AQAvY7c3UjLvjIHdXbqhfB4vL0YC0Q0cTFdDEZH3b
 FdFHf0S3rNdTuvI0XCga07pDCCYu8BO1kv/Kg6KiIX+rYp3TU5rz9jFHym3/NQK2Dq3QhY/6GMx
 qaRb5fXRtw4afBC2MJYbYALPE20AZb+nzw55FOzSB9LqSg/csn8Zsi3gvocuecOdxEUZUvOi23r
 zNboWaOzCq/GVR/JigvBK3+CjzYGFa5Q78lA5idwDRIfzZ05tyJmay3KScqjQow7yTZon+DVEQg
 rxYp4XgxaoQtNxCp8BOr/znIPvi9uWqGPrDm2Ub3WJ79LfLhc9knDxX4=
X-Received: by 2002:a5d:5d85:0:b0:4aa:e105:381a with SMTP id
 ffacd0b85a97d-4abb58ec01dmr85328718f8f.51.1796296356786; 
 Thu, 03 Dec 2026 03:12:36 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:35 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 74/77] hw/intc/arm_gicv5: Implement saving virtual
 interrupt state to guest memory
Date: Thu,  3 Dec 2026 11:11:15 +0000
Message-ID: <20261203111118.1380524-75-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

The IRS_SAVE_VMR register allows software to force the IRS to write
out any cached virtual interrupt state and configuration to the guest
memory data structures.  (A hypervisor will use this as part of
saving the configuration of a VM for migration.)

When software writes the S bit to 1, we need to write out cached
information in our hash tables for the vLPI and vSPI for the VM.  As
usual for QEMU, this operation is instantaneous from the guest's
point of view.

IRS_SAVE_VMR also has functionality for software to check that the
state of the VM didn't change during the save procedure.  Because we
will have only one IRS, we take advantage of I_DSRQY's suggestion
that we make writing {0,1} to {S,Q} be a no-op.  This means handling
of the reporting of the Quiesced state can be done entirely in the
implementation of IRS_SAVE_VM_STATUSR, which will be done in the
following commit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |   1 +
 hw/intc/arm_gicv5.c                | 104 +++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |   1 +
 hw/intc/trace-events               |   1 +
 4 files changed, 107 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index d82cc23d10c..7bd6f557058 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -99,6 +99,7 @@ struct GICv5Common {
     uint64_t irs_vpe_selr[NUM_GICV5_DOMAINS];
     uint32_t irs_vpe_statusr[NUM_GICV5_DOMAINS];
     uint64_t irs_vpe_dbr[NUM_GICV5_DOMAINS];
+    uint64_t irs_save_vmr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index af08601342e..0347f38e4c7 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -2450,6 +2450,75 @@ static void irs_vpe_dbr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 }
 
+/* Data we need to pass to sync_l2_iste() */
+typedef struct SyncL2ISTEUserData {
+    GICv5Common *cs;
+    GICv5ISTConfig *cfg;
+} SyncL2ISTEUserData;
+
+static void sync_l2_iste(gpointer key, gpointer value, gpointer user_data)
+{
+    uint32_t id = GPOINTER_TO_INT(key);
+    uint32_t l2_iste = GPOINTER_TO_INT(value);
+    SyncL2ISTEUserData *ud = user_data;
+    hwaddr l2_iste_addr;
+
+    if (get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr)) {
+        write_l2_iste_mem(ud->cs, ud->cfg, l2_iste_addr, l2_iste);
+    }
+}
+
+static void irs_sync_ist_to_memory(GICv5Common *cs, GICv5ISTConfig *cfg)
+{
+    /*
+     * Push any information in the IST hash table out to guest memory
+     * (but don't drop the hash table entries).  Writeback errors are
+     * ignored. Compare put_l2_iste()'s code for writing out data whon
+     * it removes L2_ISTE entries from the hash table.
+     */
+    SyncL2ISTEUserData ud;
+
+    if (!cfg->valid) {
+        return;
+    }
+
+    ud.cs = cs;
+    ud.cfg = cfg;
+
+    g_hash_table_foreach(cfg->lpi_cache, sync_l2_iste, &ud);
+}
+
+static void irs_save_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid;
+    VMTE *vmte;
+
+    cs->irs_save_vmr[domain] = value;
+
+    if (!FIELD_EX64(cs->irs_save_vmr[domain], IRS_SAVE_VMR, S)) {
+        return;
+    }
+
+    /* Write out vLPI and vSPI config to guest memory */
+    vmid = FIELD_EX64(cs->irs_save_vmr[domain], IRS_SAVE_VMR, VM_ID);
+
+    if (!cfg->valid || vmid >= (1 << cfg->vm_id_bits)) {
+        return;
+    }
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    if (!vmte) {
+        return;
+    }
+
+    trace_gicv5_irs_save_vmr_write(domain_name[domain], vmid);
+
+    irs_sync_ist_to_memory(cs, &vmte->lpi_ist);
+    irs_sync_ist_to_memory(cs, &vmte->spi_ist);
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2717,6 +2786,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_SAVE_VMR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_save_vmr[domain], 0, 32);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_SAVE_VMR + 4:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_save_vmr[domain], 32, 32);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         *data = 0;
@@ -2914,6 +2999,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vpe_dbr_write(s, domain,
                           deposit64(cs->irs_vpe_dbr[domain], 32, 32, data));
         return true;
+    case A_IRS_SAVE_VMR:
+        irs_save_vmr_write(s, domain,
+                           deposit64(cs->irs_save_vmr[domain], 0, 32, data));
+        return true;
+    case A_IRS_SAVE_VMR + 4:
+        irs_save_vmr_write(s, domain,
+                           deposit64(cs->irs_save_vmr[domain], 32, 32, data));
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         return true;
@@ -3073,6 +3166,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_SAVE_VMR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_save_vmr[domain];
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -3109,6 +3210,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VPE_DBR:
         irs_vpe_dbr_write(s, domain, data);
         return true;
+    case A_IRS_SAVE_VMR:
+        irs_save_vmr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 50365c4dfe6..6627c16a949 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -116,6 +116,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmap_vper, 0, sizeof(cs->irs_vmap_vper));
         memset(cs->irs_vpe_selr, 0, sizeof(cs->irs_vpe_selr));
         memset(cs->irs_vpe_dbr, 0, sizeof(cs->irs_vpe_dbr));
+        memset(cs->irs_save_vmr, 0, sizeof(cs->irs_save_vmr));
 
         for (int i = 0; i < NUM_GICV5_DOMAINS; i++) {
             cs->irs_vpe_statusr[i] = R_IRS_VPE_STATUSR_IDLE_MASK;
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 0f6fab89605..e2bf5131d2b 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -261,6 +261,7 @@ gicv5_irs_vpe_dbr_write_nv(const char *domain, uint32_t vmid, uint32_t vpeid) "G
 gicv5_set_resident(const char *domain, uint32_t vmid, uint32_t vpeid, uint32_t cpuidx) "GICv5 IRS %s VM ID %u VPE %u set_resident phys CPU idx %u: now resident"
 gicv5_set_non_resident(const char *domain, uint32_t cpuidx, bool db, uint8_t dbpm) "GICv5 IRS %s set_resident phys CPU idx %u: now no resident VPE; db_req %d dbpm %u"
 gicv5_irs_ring_doorbell(const char *domain, uint32_t vmid, uint32_t db_intid) "GICv5 IRS %s VM ID %u: ringing doorbell LPI %u"
+gicv5_irs_save_vmr_write(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u saving IST data to memory"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


