Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89989606A33E
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BmEsS392
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mD-0003rP-Of; Thu, 03 Dec 2026 06:15:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jy-0004eU-E1
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:43 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4js-0002EL-9P
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:42 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso3330137f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296355; x=1796901155; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ab4vYFmFmzDyEBWSvYaf1+bvvP1BnYiitdr5suRte0U=;
 b=BmEsS392XpyLnBgrqIT2i7QfqtqZuVjO+QVUmogZ3D7pIetaA3QhadSNa7rF2/tA3P
 1X1YcQnfLTuEVzPzwolq8Uuv/aUlCXdnKuCUT6L4BZSiowhnLVEC9nGcPeRLlc9Lxnop
 A7j60XXkwMhw6BockhSSqh4x8W8vKqXl2xmirJLxpO1ypefkdjQcayFHvuIi2YLKzQ0L
 3UkIq4M9+SL76ZJTXiItQLm6FA+LIOncTWEBgyAW5ULQipaxV7fG+dUvyPMEbo+c9C3D
 MIWUstNMhq25I9REeVXgvYC+pl54hRAEUO82DLJmOv31lW73s7v2sXTosmg77IgzSNQ9
 dARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296355; x=1796901155;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ab4vYFmFmzDyEBWSvYaf1+bvvP1BnYiitdr5suRte0U=;
 b=y80ZbK/qn6mixhr6z9MrFPsZ4aKjMjDh43n56jhg8yqsyCi3PUE481GrgjcOpp/wBE
 Wo7ryHNh5pxId0UfQ7VGX6msecYlXFc3RN05P3nIrhtFBHkjG6OeX8FjWV5XGRiCeMgD
 AVtgva+spoyQabnp0pFIXRmC/s5W30+E/qnOMqtSkEPMCwrcJ587wJjGqkFoSVcwJguw
 toiCXS5nqfsoWG7PmllYTdLWDrh76Ftf5Hs4PDK5xqlsRfbJpYb5tyokWvsqeBP7Fgxm
 fLUDZzqaEjXWWh8WKuucrveTWQz4YEJp2X3pK0A9Dou/6rmUwUuo4g92Lf26eEUQhzAI
 rWzg==
X-Forwarded-Encrypted: i=1;
 AL+hErHgGmPEwsfXMsQ0V7MbeqIoFtYULp6uPdfgRnGE63703nr3JQIsgSTUY0FuR+ERDNW8v1nwRnM4gUtX@nongnu.org
X-Gm-Message-State: APuU4Z87SwwHNugU3c/ee9Z4G02B6TpFSLuORAeOHrwvk0MdvV27hI2z
 4PzsCPLP/Xh1CYwqJMWjnvBd6yPRAxSQ23+Q+Y9uTAk1AXenrVA2nV3E3Uq6bmmUrHE=
X-Gm-Gg: AZFdTZfI8FyatEuZIGwUvS4yaneww1e/pK4eXHi52bRSkKHmUSz4XQUmYlSXpR7GJSf
 GU0/ZgIaeFPoVfxLYTlSUTDfvT/6osJMjN4IDmxe5BVzTMTAYYhEKbPa4f/A8frxh/8y6PIHBkv
 iakxCfkP7/n9P3CZ0lgQ0ced5vVdTzz7MycijCYlTf8gu1VD2SOnYdQgqIdHjeDA2xT6zUb2os1
 JlVI2IqeUZd7C+3riLSfnGa9C4rkry6nseXTaR4Qr9pnjbgypUQMRIipJkhn2iQXDWIUhTwC4Qq
 JnqTE3JGhjgN8WbnHirFwfVgsxqo9O7eHfpLmIBs6P5/On6bYBFxiDLHG2Lm0Z4SJ67ERq2RL+M
 p1RY7jizQRSPxX1ajeX4NBEtOC96GeV/vypOVKzyzg78SW54cvsuQ88g/YEmdaoTLwe/MPEZoK7
 rUjSGk9WNpOaIisl8ZkIVXEZ/h8AIdHo5Qtpx6kRZ8crCqmxYl4xgvzqCX72TtuwvcR8/93xDnB
 rlJHQsLE4HfpZuCDH6RJzwWIttNUNu0RhIQ4w0mpxwMIlB98kxYxGCeee84QCJVGk84nU9n5SD+
 JRwCb4tdMqupl+6Puh1vAQYguZtknh9KK2esQC2ugH+XFLXI5MJntvDrwFIsxV9bYmmA0fEMGCX
 WJvfbhcuZAvJBRTjYtmSikbom33K3KLiRwg==
X-Received: by 2002:a5d:5c05:0:b0:4b7:760c:71ac with SMTP id
 ffacd0b85a97d-4b7760c729emr63019038f8f.24.1796296354846; 
 Thu, 03 Dec 2026 03:12:34 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:33 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 72/77] hw/intc/arm_gicv5: Implement ringing doorbells for
 VPEs
Date: Thu,  3 Dec 2026 11:11:13 +0000
Message-ID: <20261203111118.1380524-73-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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

For the GICv5, if the IRS has a potential virtual interrupt for a VPE
which is not currently resident on some CPU, then it might need to
"ring the doorbell" by triggering a physical LPI to tell the
hypervisor that it ought to schedule the VPE so it can handle the
virtual interrupt.

The conditions when we need to do this are defined in the spec by
R_CWZMW: the VPE must be non-resident, have valid doorbell settings
that request a doorbell, and the pending virtual interrupt must be
high enough priority to satisfy the doorbell priority mask.  We thus
need to reconsider whether to ring the doorbell when the vHPPI for
the VPE changes, when the VPE transitions between resident and
non-resident, and when the doorbell settings are changed.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c  | 62 ++++++++++++++++++++++++++++++++++++--------
 hw/intc/trace-events |  1 +
 2 files changed, 52 insertions(+), 11 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 078c90c765a..fdecf8b5157 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -566,6 +566,53 @@ static hwaddr l1_vmte_addr(GICv5Common *cs, const GICv5VMTConfig *cfg,
     return cfg->base + (l1_index * 8);
 }
 
+static void irs_maybe_ring_doorbell(GICv5 *s, VPE *vpe)
+{
+    /*
+     * Ring the doorbell for the VPE if required by the conditions
+     * defined in R_CWZMW: the VPE must be non-resident, and have
+     * valid doorbell settings that actually request a doorbell, and
+     * a doorbell priority mask that allows it.
+     */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5ISTConfig *cfg;
+    L2_ISTE_Handle h;
+    uint32_t *l2_iste_p;
+    uint32_t iaffid;
+
+    if (!vpe->valid || vpe->resident || !vpe->db_valid || !vpe->db_req) {
+        return;
+    }
+    if (vpe->vhppi.prio > vpe->dbpm) {
+        return;
+    }
+    trace_gicv5_irs_ring_doorbell(domain_name[vpe->vmte->domain],
+                                  vpe->vmte->vmid, vpe->db_intid);
+    /*
+     * Generate the doorbell event, and clear db_req so we only do it once.
+     * This is a SET_EDGE event for an LPI, so (R_HHKMN) it forces the
+     * LPI's handling mode to Edge ond its Pending state to Pending.
+     * If the LPI is unreachable (no LPI table, etc) then we would
+     * report it in IRS_SWERR_STATUSR if we implemented error reporting;
+     * the doorbell is marked as no-longer-requested regardless.
+     */
+    vpe->db_req = false;
+
+    cfg = &s->phys_lpi_config[vpe->vmte->domain];
+    if (!cfg) {
+        return;
+    }
+    l2_iste_p = get_l2_iste(cs, cfg, vpe->db_intid, &h);
+    if (!l2_iste_p) {
+        return;
+    }
+    *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, true);
+    *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, HM, GICV5_EDGE);
+    iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
+    put_l2_iste(cs, cfg, &h);
+    irs_recalc_hppi(s, vpe->vmte->domain, iaffid);
+}
+
 static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
 {
     /*
@@ -606,7 +653,7 @@ static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
         gicv5_forward_interrupt(cs->cpus[vpe->cpuidx], vmte->domain, true);
     }
 
-    /* TODO: we may need to generate a doorbell interrupt. */
+    irs_maybe_ring_doorbell(s, vpe);
 }
 
 static void irs_recalc_all_vhppi_for_vm(GICv5 *s, VMTE *vmte)
@@ -1422,11 +1469,7 @@ bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
 
         trace_gicv5_set_non_resident(domain_name[domain], cpuidx, db, dbpm);
 
-        /*
-         * TODO: when we implement VPE doorbells, we should check whether
-         * we should immediately generate a doorbell for a VPE that has
-         * just been made non-resident.
-         */
+        irs_maybe_ring_doorbell(s, vpe);
     }
 
     /*
@@ -2369,11 +2412,8 @@ static void irs_vpe_dbr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
                                                  IRS_VPE_SELR, VPE_ID),
                                       vpe->dbpm, vpe->db_intid, vpe->db_req);
 
-        /*
-         * TODO: when we implement VPE doorbells, check here whether
-         * this config change means we should now generate a VPE
-         * doorbell event for this VPE.
-         */
+        /* This config change might mean we now need to ring the doorbell */
+        irs_maybe_ring_doorbell(s, vpe);
     } else {
         trace_gicv5_irs_vpe_dbr_write_nv(domain_name[domain], vpe->vmte->vmid,
                                          FIELD_EX64(cs->irs_vpe_selr[domain],
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index c3142fbc08e..0f6fab89605 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -260,6 +260,7 @@ gicv5_irs_vpe_dbr_write(const char *domain, uint32_t vmid, uint32_t vpeid, uint8
 gicv5_irs_vpe_dbr_write_nv(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u IRS_VPE_DBR doorbell info no longer valid"
 gicv5_set_resident(const char *domain, uint32_t vmid, uint32_t vpeid, uint32_t cpuidx) "GICv5 IRS %s VM ID %u VPE %u set_resident phys CPU idx %u: now resident"
 gicv5_set_non_resident(const char *domain, uint32_t cpuidx, bool db, uint8_t dbpm) "GICv5 IRS %s set_resident phys CPU idx %u: now no resident VPE; db_req %d dbpm %u"
+gicv5_irs_ring_doorbell(const char *domain, uint32_t vmid, uint32_t db_intid) "GICv5 IRS %s VM ID %u: ringing doorbell LPI %u"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


