Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F11606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lR7raaVO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mc-00064M-RX; Thu, 03 Dec 2026 06:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4k1-0004m1-3p
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jv-0002Kn-GS
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:44 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so130099855e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296358; x=1796901158; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oDe/1/+COSVOOFUbdkhO2Jg3C1XUcaaHyBrJUFC4YOY=;
 b=lR7raaVOViPIBwUecdA5yJhVOgZhDCk9VBfc6Isw/e1q7wQxlWYO6JZrXZaicURIhv
 WE6UCDFFBKKsfAesI7BPNMFkPCfZhIALRhemEbl+PRZtczvWbMbvDBUAceXht0myl4/P
 iN5q4/PHMI3noQX1KNSERPhhxp5lkG2HsF3PgFNhYjffAqr5gR9WOlFXlVNRbHeQ2Yk6
 tGxsjvPH5b/OR8VDt94ikG4s+FHkAhNSyLG9xKGzUx1abAilWErHkaNnohtF5zZ7wyum
 N0VI53O872PPnV9eopKRJ4riZvcjoWWjr750zVfQRRLpUNWaT7i9zUbsiOOYjoeSl+8f
 MkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296358; x=1796901158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oDe/1/+COSVOOFUbdkhO2Jg3C1XUcaaHyBrJUFC4YOY=;
 b=H4V1vfbJN0IRdnNLkihpMH2evZdgUjNK8WzjLhM/V1KEDRM+WouLbCQbdiaueRV3+Y
 87nGSb6eeSuSK3S9ga8Dl4OEJ4ZIZkujiwIzC3pbzfGQdI5I5Y/2JZFYyUXEOvFRzS3c
 yx8I/L0JG/WVvGioGJHFEELOMjpDZkmzVLIqUCW34/V6HrjI+7pNca//muDa3ze/wYdV
 NiDghRUscuafyhe93K0dJZ9XNDPa6jZ63kyRiKEUqp1nY09nDkR9UgN1dJ1F7rA1PNVz
 MhNbOfqCHQJP/wXtPsYbbYBufrFruGEYotrLAifeT1xTpLw6oqqnSbf7/Gtt/WY0zs10
 di5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGdag9X3nZdhIu2XY3oPdjJDbw6CifznaAxFLPNdHRjrKto0DAmIRiYW1NmYfTdk34orcibcvD08O4f@nongnu.org
X-Gm-Message-State: APuU4Z/yq/l64C6gG78AntdtB2phuy+pme5MXDUvjJAbux6nbl/W7QxJ
 bB9jcYl1+C6ECtGqzzy6EV2cc1ym4n0it0X9q2OgoRzp0eAwvyuuua/WXeCXS6Lnsj0=
X-Gm-Gg: AZFdTZehRGszCUxHn0kDMqxK74wz30uOG3GVDmhvzlC3kyimfjTRArgtj7GesLXr8PG
 XwCptVrNcjEL+JGr4+IQUDNvQpRAsdBvzWM+d1TLned4cO8GcL0YHvr0aF9Zaw/UEvrNQ6XTvPl
 njaeOsRRFixt8VOgyZnJLMwp/5z/hVCq/E0FlZo5rx6uMtEqxjNan9x8yhjc6z6AApCZIJSibns
 qYefinzL4IoTIt0YMukm/AMwyD+6fcKpAnjoj+il4F1zZOv6sYw7Nj0emyeOLSZeH/WSh9TpW7E
 fOTO17ApZLRcZopuCUx08kab7PgClaVgCYNficdPn/i9RywgOqTo/fqD0MYnAf2hY5i2NfZn8JR
 k3QJhqK/qfHvciopxLLpUhjfwSo1rtGy9kw+N7NGDi/eOaz3PJNb5g/KZSDbtEOHFTakfJD9Stp
 8wT4LfMMPlcdlZyVH3QV11iaVbnAqV8XX0Bxo6fcJhf/3eDEQ32VeVYN5OQmyEFwZ+WH1MjfHgX
 qXU5kmgCTFhw66zc9aIkEmGS/fd5+sNcDPQhjZ0x7+R8eO7wTRib2E25IkyC3XuG1MxEZeQ44W8
 C8VxQok2vS0+s+aGMEwk0N2WEezym3SOPTxiyePpGNiW2sZiMWVJGyA/oWcbLBSz/zMdyqANgKx
 1l4w0a5QWmaUwdk38V+X6h6d5O8Jf4zAfuQ==
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id
 5b1f17b1804b1-4bbc0b76e34mr291541815e9.2.1796296357752; 
 Thu, 03 Dec 2026 03:12:37 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:37 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 75/77] hw/intc/arm_gicv5: Implement reporting of Quiesced
 state
Date: Thu,  3 Dec 2026 11:11:16 +0000
Message-ID: <20261203111118.1380524-76-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32c.google.com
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

Implement the IRS_SAVE_VM_STATUSR register and its reporting of
Quiescent state.  For QEMU, save-vm operations are instantaneous from
the point of view of the guest, and so the IDLE bit is (as usual for
these status registers) always 1.  The other bit in the register is
Q, which reports whether the VM is still in the Quiesced state
following some previous write of 1 to IRS_SAVE_VMR.S.

As I_DSRQY notes, the set of conditions when Q is UNKNOWN give us
the latitude to implement it as "always returns the current state,
and the guest doesn't need to trigger an update by writing
IRS_SAVE_VMR.{S,Q} to {0,1}".

A VM is Quiesced (D_MGVXX) if:
 * no VPEs in the VM are resident
 * there is no change in the Pending state of any virtual interrupt
 * there is no change to the number of valid VPEs in the VM
 * the VM does not become invalid

We can therefore track Quiesced state via a flag in our VMTE struct,
which is set to 'true' on an IRS_SAVE_VM_STATUSR S=1 write, and then
flipped to false for changes in Pending state, number of VPEs, and so
on.  IRS_SAVE_VM_STATUSR.Q returns that flag value, or 0 if the
VM selected by IRS_SAVE_VMR.VM_ID isn't valid.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c  | 77 ++++++++++++++++++++++++++++++++++++++++++--
 hw/intc/trace-events |  1 +
 2 files changed, 75 insertions(+), 3 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 0347f38e4c7..b04e6d4981d 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -50,6 +50,7 @@ struct VMTE {
     uint32_t vmid;
     uint8_t vpe_id_bits;
     GICv5Domain domain;
+    bool quiesced;
     /* We don't cache the VMD_ADDR as we don't use VMDs */
     /* We don't cache VALID: the existence of this struct implies VALID=1 */
 };
@@ -908,6 +909,8 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
         if (!set_pending_for_ist(cs, cfg, id, pending, &iaffid)) {
             return;
         }
+        /* changing Pending state breaks Quiesced */
+        vmte->quiesced = false;
         irs_recalc_vhppi(s, vmte, iaffid);
         return;
     }
@@ -1165,7 +1168,8 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
 static bool activate_for_ist(GICv5Common *cs,
                              const GICv5ISTConfig *cfg,
                              uint32_t id,
-                             uint32_t *iaffid)
+                             uint32_t *iaffid,
+                             bool *changed_pending)
 {
     L2_ISTE_Handle h;
     uint32_t *l2_iste_p;
@@ -1179,6 +1183,9 @@ static bool activate_for_ist(GICv5Common *cs,
     *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ACTIVE, true);
     if (FIELD_EX32(*l2_iste_p, L2_ISTE, HM) == GICV5_EDGE) {
         *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, false);
+        if (changed_pending) {
+            *changed_pending = true;
+        }
     }
     *iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
     put_l2_iste(cs, cfg, &h);
@@ -1195,10 +1202,15 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
 
     if (virtual) {
         const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+        bool changed_pending = false;
 
-        if (!activate_for_ist(cs, cfg, id, &iaffid)) {
+        if (!activate_for_ist(cs, cfg, id, &iaffid, &changed_pending)) {
             return;
         }
+        /* Changing Pending breaks Quiesced state */
+        if (changed_pending) {
+            s->res_vpe[cpuidx]->vmte->quiesced = false;
+        }
         irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
@@ -1208,7 +1220,7 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
 
-        if (!activate_for_ist(cs, cfg, id, &iaffid)) {
+        if (!activate_for_ist(cs, cfg, id, &iaffid, NULL)) {
             return;
         }
         break;
@@ -1478,6 +1490,10 @@ bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
         vpe->cpuidx = cpuidx;
 
         s->res_vpe[cpuidx] = vpe;
+
+        /* Making a VPE resident breaks Quiesced state */
+        vmte->quiesced = false;
+
         trace_gicv5_set_resident(domain_name[domain], vmid, vpeid, cpuidx);
     } else {
         vpe = s->res_vpe[cpuidx];
@@ -2317,6 +2333,9 @@ static void irs_vmap_vper_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     init_vpe_from_vpete(&vmte->vpet[vpeid], vmte, vpete);
     trace_gicv5_irs_vmap_vper_write(domain_name[domain], vmte->vmid, vpeid);
 
+    /* Adding a VPE to the VM breaks it being Quiesced */
+    vmte->quiesced = false;
+
     irs_recalc_vhppi(s, vmte, vpeid);
 
     return;
@@ -2514,11 +2533,55 @@ static void irs_save_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 
     trace_gicv5_irs_save_vmr_write(domain_name[domain], vmid);
+    /*
+     * Writing S = 1 is the start of a check for if the VM stays
+     * Quiesced. If some VPE is currently resident than the VM is not
+     * Quiesced. Other state changes later may also flip it to
+     * not-Quiesced.
+     */
+    vmte->quiesced = true;
+    for (uint32_t i = 0; i < (1 << vmte->vpe_id_bits); i++) {
+        VPE *vpe = &vmte->vpet[i];
+
+        if (vpe->valid && vpe->resident) {
+            vmte->quiesced = false;
+            break;
+        }
+    }
 
     irs_sync_ist_to_memory(cs, &vmte->lpi_ist);
     irs_sync_ist_to_memory(cs, &vmte->spi_ist);
 }
 
+static uint64_t irs_save_vm_statusr_read(GICv5 *s, GICv5Domain domain)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid;
+    VMTE *vmte;
+    /* IDLE always set; Q set only if VM is Quiesced */
+    uint64_t value = R_IRS_SAVE_VM_STATUSR_IDLE_MASK;
+
+    vmid = FIELD_EX64(cs->irs_save_vmr[domain], IRS_SAVE_VMR, VM_ID);
+
+    if (!cfg->valid || vmid >= (1 << cfg->vm_id_bits)) {
+        return value;
+    }
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    if (!vmte) {
+        return value;
+    }
+
+    trace_gicv5_irs_save_vm_statusr_read(domain_name[domain],
+                                         vmid, vmte->quiesced);
+
+    if (vmte->quiesced) {
+        value |= R_IRS_SAVE_VM_STATUSR_Q_MASK;
+    }
+    return value;
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2802,6 +2865,14 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_SAVE_VM_STATUSR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = irs_save_vm_statusr_read(s, domain);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         *data = 0;
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index e2bf5131d2b..c60daf70bd2 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -262,6 +262,7 @@ gicv5_set_resident(const char *domain, uint32_t vmid, uint32_t vpeid, uint32_t c
 gicv5_set_non_resident(const char *domain, uint32_t cpuidx, bool db, uint8_t dbpm) "GICv5 IRS %s set_resident phys CPU idx %u: now no resident VPE; db_req %d dbpm %u"
 gicv5_irs_ring_doorbell(const char *domain, uint32_t vmid, uint32_t db_intid) "GICv5 IRS %s VM ID %u: ringing doorbell LPI %u"
 gicv5_irs_save_vmr_write(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u saving IST data to memory"
+gicv5_irs_save_vm_statusr_read(const char *domain, uint32_t vmid, bool quiesced) "GICv5 IRS %s VM ID %u reporting quiesced %d"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


