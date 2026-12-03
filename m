Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32405606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SSxNw+Vb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mG-0004Am-RR; Thu, 03 Dec 2026 06:15:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Ht-Kt
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4je-0001VO-Bv
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:32 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso78755775e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296339; x=1796901139; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hmW3ciL7Ub02qWH1KF3l2v9kLfIlUfv2w36IV3hk5Xg=;
 b=SSxNw+Vbl1t3VleHpk5tPFxfeCGlvuqm/KRN4tp+vrW4jT1hqjsP9VU4jBnoqUu6B+
 Gzve+3Ra5qgzko6wQVIUsGCIsqEQQNBHsHwRCCW8dK+/ViJZY3KjMLDTi+bnZfrP8zoc
 20gJnrqNBeb6k9FpXjDlY+n1MQomo/sRYrxd0EHDqF8sU6WD/f5di3G/BK25CWpm7YJH
 JvtZBwd4IXJ1TB8pyFlESMhePK68Veocrrz40ju3HvdVk4OiVSVckWohsN2TN2QAG86c
 wHJgPIpAGzeqQ/mQ7HXFD5wYWGMqv7GzX6dzAA5wTyHzFAk+AlUeDKqeyAlE8uYnBNu3
 2HpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296339; x=1796901139;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hmW3ciL7Ub02qWH1KF3l2v9kLfIlUfv2w36IV3hk5Xg=;
 b=IQI9UJYvCth38vBBqCDpNZbVLlVw49LRXVbzNdNhjy3Cy8F3+MOD5P3csIkMdCipxy
 ExoCIjPAvff0nSwSSCbAGzls0Hli1UCMruXKMbVgBZvEz3AFHvjK03f1fApJGaAkH6oj
 u8lzcwX8OQtIeNIzjs3SHkHJiD/h0PxfZJF8/RWw6KEeGUGnF6hcJfQa7JdSqvUDv/Ul
 K6Rd21xXdH0SLGOxW2AKbXLdgZbtwTJEDGZUcWDSgutbNtjoYz5aP9X3JdfSuAW7n+F3
 YcTxZN6uWQomunFRiAwEXjdTd+b7ZJOTr6zuj3VpPLsx6CfD2jwfuBRTSNr/So/TztZ8
 +QtA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZWKijsUnNNULX0J3Mzf0Np4s9YrpzR848NFwjycjsgy3iyoutPK3Zz09vRHpUJ1xP8QuEau3wZgsi@nongnu.org
X-Gm-Message-State: APuU4Z90Qb9RkLhwTLzTlAvTAUBrfhWEkCS9BqQ6h4Sux5oleNceMtwb
 dXMZF6L4AxsG1CnnOWAF0LscmX01A6ou0krsyTJLaHD7HGUVrMkE4MZAvnSZyxKOKQo=
X-Gm-Gg: AZFdTZc6oCQ9TPvEm17I/Zi51YLXtsFxseTKwmEF1UZTMac3cJqAk+MvlX3tdTKsWL7
 fsLHx2ihDnyZh/r2MBnTRLRcXns+MMSIF7ccuyC22YtwpZgLKk/GJs8n7Q5151SjcuDkQYTTBu0
 gxki/OI3rdRJ+6Ckn7qyoqJRwnkvWaE7S/Jx2X+JiftQoHkTCDV4yEreXv9ROU+AphnLgQiiFCG
 IQehPiHvHfeM63WmGAgfepFtjcRZaJK0uV6oXu7Lk3ePpKt3gXIRp2o2gHXLkY7XPQ5CmJwp/J+
 QDjI3pBa83wpgaohF89QGfBLSeM8+sYKn5O1IJB1W8e1bLs8JyN7svY43GzIFx/K7L746tl/UGY
 z6rdmlIQHuQKh7JnSrcSIrz49LV7uNU10Bqq0v1POFQnqw+j/jg70JQI7r/Ub/5t4e6DmZs576q
 WArfkY1GrpkOMDixsJEa9wHcA2FzQv3PQ/RLUIRptvPZTtHO468gHm7+MPfUBkW4YflG0T9WV5t
 ias0qR1EwYMSAYlNhZIjdn0Sx5uIlnhbmENSovvBWspjoxOciG4uyrfPRkiufyJDrDhDDL3akrk
 j7igrOjwAqSfpIyKmjj8uh0ChA8LsOp/tpnWRRr5fkBrINel+1yS01C9yqQx+8woOIt8K5MGUZ9
 41MhsiUdXWgj/NjKCX7H4drPwbkosfa0U7Q==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id
 5b1f17b1804b1-4bb88812b1cmr838919955e9.24.1796296338780; 
 Thu, 03 Dec 2026 03:12:18 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:18 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 57/77] hw/intc/arm_gicv5: Implement IRS_VPE_DBR
Date: Thu,  3 Dec 2026 11:10:58 +0000
Message-ID: <20261203111118.1380524-58-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32f.google.com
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

The IRS_VPE_DBR register provides access to the doorbell config of
the VPE selected with IRS_VPE_SELR.  The config is sampled into the
register when SELR is successfully written.  Writes to IRS_VPE_DBR
will update the config if the VPE selected by IRS_VPE_SELR is still
valid; if the VPE became invalid between the SELR write and the
CR0/DBR write then IRS_VPE_STATUSR.V is updated to report this.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |   1 +
 hw/intc/arm_gicv5.c                | 105 ++++++++++++++++++++++++++++-
 hw/intc/arm_gicv5_common.c         |   1 +
 hw/intc/trace-events               |   2 +
 4 files changed, 107 insertions(+), 2 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 5823a7f78a0..d82cc23d10c 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -98,6 +98,7 @@ struct GICv5Common {
     uint64_t irs_vmap_vper[NUM_GICV5_DOMAINS];
     uint64_t irs_vpe_selr[NUM_GICV5_DOMAINS];
     uint32_t irs_vpe_statusr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vpe_dbr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 9efa082cbca..7c5b8670333 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -29,7 +29,11 @@ typedef struct VMTE VMTE;
 typedef struct VPE {
     VMTE *vmte;
     hwaddr vped_addr;
-    bool valid;
+    uint32_t db_intid; /* doorbell interrupt ID */
+    uint8_t dbpm; /* doorbell priority mask */
+    bool valid; /* is the VPE valid? */
+    bool db_valid; /* are doorbell settings valid? */
+    bool db_req; /* is a doorbell requested? */
 } VPE;
 
 /* In the GICv5VMTConfig::vm_cache this is how we store VMTE info */
@@ -1251,6 +1255,8 @@ static void init_vpe_from_vpete(VPE *vpe, VMTE *vmte, uint64_t vpete)
     if (vpe->valid) {
         vpe->vped_addr = vpete & R_VPETE_VPED_ADDR_MASK;
         vpe->vped_addr &= ~MAKE_64BIT_MASK(0, QEMU_GICV5_VPED_SZ);
+        /* Doorbell settings always start invalid */
+        vpe->db_valid = false;
     }
 }
 
@@ -2007,7 +2013,20 @@ static void irs_vpe_selr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 
     vpe = vpe_from_selr(s, domain);
     if (vpe) {
-        /* We successfully selected a valid VPE */
+        /*
+         * We successfully selected a valid VPE. Sample the config
+         * into IRS_VPE_DBR.
+         */
+        uint64_t dbr = 0;
+
+        if (vpe->db_valid) {
+            dbr = FIELD_DP64(dbr, IRS_VPE_DBR, DBV, vpe->db_valid);
+            dbr = FIELD_DP64(dbr, IRS_VPE_DBR, DBPM, vpe->dbpm);
+            dbr = FIELD_DP64(dbr, IRS_VPE_DBR, REQ_DB, vpe->db_req);
+            dbr = FIELD_DP64(dbr, IRS_VPE_DBR, INTID, vpe->db_intid);
+        }
+        cs->irs_vpe_dbr[domain] = dbr;
+
         status |= R_IRS_VPE_STATUSR_V_MASK;
     }
 
@@ -2016,6 +2035,53 @@ static void irs_vpe_selr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     cs->irs_vpe_statusr[domain] = status;
 }
 
+static void irs_vpe_dbr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    VPE *vpe;
+
+    /* RES0 if we don't have virt */
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return;
+    }
+
+    cs->irs_vpe_dbr[domain] = value;
+
+    if (!FIELD_EX64(cs->irs_vpe_statusr[domain], IRS_VPE_STATUSR, V)) {
+        /* No valid VPE selected via SELR */
+        return;
+    }
+
+    vpe = vpe_from_selr(s, domain);
+    if (!vpe) {
+        /* VPE became invalid since SELR was last written */
+        cs->irs_vpe_statusr[domain] &= ~R_IRS_VPE_STATUSR_V_MASK;
+        return;
+    }
+
+    vpe->db_valid = FIELD_EX64(value, IRS_VPE_DBR, DBV);
+    if (vpe->db_valid) {
+        vpe->dbpm = FIELD_EX64(value, IRS_VPE_DBR, DBPM);
+        vpe->db_intid = FIELD_EX64(value, IRS_VPE_DBR, INTID);
+        vpe->db_req = FIELD_EX64(value, IRS_VPE_DBR, REQ_DB);
+
+        trace_gicv5_irs_vpe_dbr_write(domain_name[domain], vpe->vmte->vmid,
+                                      FIELD_EX64(cs->irs_vpe_selr[domain],
+                                                 IRS_VPE_SELR, VPE_ID),
+                                      vpe->dbpm, vpe->db_intid, vpe->db_req);
+
+        /*
+         * TODO: when we implement VPE doorbells, check here whether
+         * this config change means we should now generate a VPE
+         * doorbell event for this VPE.
+         */
+    } else {
+        trace_gicv5_irs_vpe_dbr_write_nv(domain_name[domain], vpe->vmte->vmid,
+                                         FIELD_EX64(cs->irs_vpe_selr[domain],
+                                                    IRS_VPE_SELR, VPE_ID));
+    }
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2251,6 +2317,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_DBR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vpe_dbr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VPE_DBR + 4:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vpe_dbr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
     case A_IRS_VPE_STATUSR:
         if (gicv5_domain_has_virt(cs, domain)) {
             *data = cs->irs_vpe_statusr[domain];
@@ -2434,6 +2516,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vpe_selr_write(s, domain,
                            deposit64(cs->irs_vpe_selr[domain], 32, 32, data));
         return true;
+    case A_IRS_VPE_DBR:
+        irs_vpe_dbr_write(s, domain,
+                          deposit64(cs->irs_vpe_dbr[domain], 0, 32, data));
+        return true;
+    case A_IRS_VPE_DBR + 4:
+        irs_vpe_dbr_write(s, domain,
+                          deposit64(cs->irs_vpe_dbr[domain], 32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -2574,6 +2664,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_DBR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_vpe_dbr[domain];
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -2607,6 +2705,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VPE_SELR:
         irs_vpe_selr_write(s, domain, data);
         return true;
+    case A_IRS_VPE_DBR:
+        irs_vpe_dbr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 553598e3178..50365c4dfe6 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -115,6 +115,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmap_l2_vistr, 0, sizeof(cs->irs_vmap_l2_vistr));
         memset(cs->irs_vmap_vper, 0, sizeof(cs->irs_vmap_vper));
         memset(cs->irs_vpe_selr, 0, sizeof(cs->irs_vpe_selr));
+        memset(cs->irs_vpe_dbr, 0, sizeof(cs->irs_vpe_dbr));
 
         for (int i = 0; i < NUM_GICV5_DOMAINS; i++) {
             cs->irs_vpe_statusr[i] = R_IRS_VPE_STATUSR_IDLE_MASK;
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 36c952d3c2f..97a141c9d0d 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -254,6 +254,8 @@ gicv5_irs_vmap_vistr_write(const char *domain, uint32_t vmid, const char *type,
 gicv5_initialize_vpet(const char *domain, uint32_t vmid, uint32_t vpeid, bool valid) "GICv5 IRS %s VM ID %u VPE %u starts as valid %d"
 gicv5_irs_vmap_vper_write(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u now made valid"
 gicv5_irs_vpe_selr_write(const char *domain, uint64_t selr, uint32_t status) "GICv5 IRS %s IRS_VPE_SELR written 0x%" PRIx64 " IRS_VPE_STATUSR now 0x%x"
+gicv5_irs_vpe_dbr_write(const char *domain, uint32_t vmid, uint32_t vpeid, uint8_t dbpm, uint32_t db_intid, bool db_req) "GICv5 IRS %s VM ID %u VPE %u IRS_VPE_DBR doorbell now valid: prio mask %u intid %u requested %d"
+gicv5_irs_vpe_dbr_write_nv(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u IRS_VPE_DBR doorbell info no longer valid"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


