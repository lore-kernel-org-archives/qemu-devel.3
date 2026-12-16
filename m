Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC73F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WPTWldMm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSU-0007OH-PI; Wed, 16 Dec 2026 02:29:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSD-00077T-9H; Wed, 16 Dec 2026 02:29:38 -0500
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS7-0004Du-UR; Wed, 16 Dec 2026 02:29:36 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=8qrl6qLN8HjdIykARo1GvC/UFcbsQoeFuwMd6O8eYT8=;
 b=WPTWldMmgDegqxGI3XytAyQrgwLR8sXoFgBTN7EnURwJdWL16QfBezRPd0ZAHxxKjWbg4WQl4
 KP3wrpJhY5j4rLtYVeFJ34K7sOEN9kb9mreztdVak404PT7/2Xfkeqx/OxA2VPTYM7y4XADqEyZ
 ZepAothtsJM1xd+vHCn6psY=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jq59J1GK4zmV9y;
 Wed, 16 Dec 2026 15:27:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 60DDB40586;
 Wed, 16 Dec 2026 15:29:27 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:26 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 29/31] hw/arm/mpam: Drive the error and overflow interrupt
 outputs
Date: Wed, 16 Dec 2026 15:29:15 +0800
Message-ID: <20261216072917.1129052-30-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.223;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout08.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Give the two sysbus irq outputs their IHI 0099 level semantics: the
error line is active while MPAMF_ESR.ERR_CODE is non-zero and
MPAMF_ECR.INTEN is set (8.2), deasserted by writing ERRCODE zero;
the overflow line is signalled while any MBWU monitor has latched
OFLOW_STATUS with OFLOW_INTR, or OFLOW_STATUS_L with OFLOW_INTR_L,
set (8.3), deasserted by the write-zero-to-clear of every overflowed
monitor.  Each wrap latches the corresponding status bit until
software clears it; device reset deasserts both lines.

The MBWU counters advance on register access.  A per-MSC virtual
timer also advances the enabled monitors on a 1 ms tick, so the
status latches and the overflow line asserts at the bandwidth-implied
time even if the guest never reads the counter.  The timer only runs
while at least one monitor is enabled, and the enable transition
refreshes t0 so the disabled interval is not charged.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 110 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 5ac96db47c..dca64ff526 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -312,6 +312,13 @@ REG32(MPAMCFG_MBW_PBM0, 0x2000)
 #define MPAM_CPBM_WORDS MPAM_PBM_WORDS(MPAM_CACHE_PART)
 #define MPAM_MBW_PBM_WORDS MPAM_PBM_WORDS(MPAM_MBW_PART)
 
+/*
+ * The MBWU counters advance lazily on register access.  Tick them from a
+ * virtual timer as well so the overflow interrupt is raised at the
+ * bandwidth-implied time even if the guest never reads the counters.
+ */
+#define MPAM_OFLOW_TICK_NS (NANOSECONDS_PER_SECOND / 1000)
+
 typedef struct MpamfPerNrwId {
     uint32_t cfg_cpbm[MPAM_CPBM_WORDS];
     uint32_t cfg_mbw_pbm[MPAM_MBW_PBM_WORDS];
@@ -420,6 +427,13 @@ typedef struct MPAMMSCState {
     /* Wired interrupt outputs: [0] error, [1] overflow (level) */
     qemu_irq err_irq;
     qemu_irq oflow_irq;
+
+    /*
+     * Periodically advances the lazy MBWU counters so overflow
+     * interrupts are raised even when the guest does not read them.
+     */
+    QEMUTimer *oflow_timer;
+    uint32_t num_mbwu_enabled;
 } MPAMMSCState;
 
 DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
@@ -451,6 +465,44 @@ static uint32_t mpam_get_nrw_id(MPAMMSCState *s)
     return mpam_partid_to_intpartid(s, mpamf, s->part_sel);
 }
 
+/*
+ * IHI 0099 8.2: the MPAM error interrupt is level-sensitive; it is active
+ * while MPAMF_ESR.ERRCODE is non-zero and MPAMF_ECR.INTEN is set, and is
+ * deactivated by software writing ERRCODE to zero.
+ */
+static void mpam_msc_update_err_irq(MPAMMSCState *s)
+{
+    bool int_en = FIELD_EX32(s->ecr, MPAMF_ECR, INTEN);
+    bool active = FIELD_EX64(s->esr, MPAMF_ESR, ERRCODE) != 0;
+
+    qemu_set_irq(s->err_irq, int_en && active);
+}
+
+/*
+ * IHI 0099 8.3: the overflow interrupt is signalled while any monitor has
+ * latched OFLOW_STATUS with OFLOW_INTR set; clearing OFLOW_STATUS of all
+ * overflowed monitors (W1C) deasserts it.
+ */
+static void mpam_msc_update_oflow_irq(MPAMMSCState *s)
+{
+    bool active = false;
+
+    for (int i = 0; i < s->num_ris && !active; i++) {
+        for (int m = 0; m < s->num_mbwu_mon; m++) {
+            MpamMbwuMon *mon = &s->mpamf[i].mbwu_mons[m];
+
+            if ((mon->oflow &&
+                 FIELD_EX32(mon->ctl, MSMON_CFG_MBWU_CTL, OFLOW_INTR)) ||
+                (mon->oflow_l &&
+                 FIELD_EX32(mon->ctl, MSMON_CFG_MBWU_CTL, OFLOW_INTR_L))) {
+                active = true;
+                break;
+            }
+        }
+    }
+    qemu_set_irq(s->oflow_irq, active);
+}
+
 static Mpamf *mpam_mon_ris(MPAMMSCState *s)
 {
     unsigned ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
@@ -605,6 +657,7 @@ static uint64_t mpam_mbwu_value(MPAMMSCState *s, Mpamf *mf, MpamMbwuMon *m)
                               MPAM_MBWU_VALUE_BITS);
         lwd_bits = mpam_mbwu_l_bits(mf);
         mpam_mbwu_latch_oflow(m, v, &m->next_oflow_l, &m->oflow_l, lwd_bits);
+        mpam_msc_update_oflow_irq(s);
     }
     m->base = v;
     m->t0 = now;
@@ -612,6 +665,25 @@ static uint64_t mpam_mbwu_value(MPAMMSCState *s, Mpamf *mf, MpamMbwuMon *m)
     return v;
 }
 
+static void mpam_msc_oflow_tick(void *opaque)
+{
+    MPAMMSCState *s = opaque;
+
+    for (int r = 0; r < s->num_ris; r++) {
+        Mpamf *mf = &s->mpamf[r];
+
+        for (int m = 0; m < s->num_mbwu_mon; m++) {
+            MpamMbwuMon *mon = &mf->mbwu_mons[m];
+
+            if (FIELD_EX32(mon->ctl, MSMON_CFG_MBWU_CTL, EN)) {
+                mpam_mbwu_value(s, mf, mon);
+            }
+        }
+    }
+    timer_mod(s->oflow_timer,
+              qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) + MPAM_OFLOW_TICK_NS);
+}
+
 static MpamCsuMon *mpam_csu_mon(MPAMMSCState *s, Mpamf *mf)
 {
     unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
@@ -1336,6 +1408,7 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
     case A_MSMON_CFG_MBWU_CTL:
     {
         MpamMbwuMon *m;
+        bool was_en, now_en;
 
         if (!mpam_has_mbwu_mon(mpamf)) {
             qemu_log_mask(LOG_UNIMP,
@@ -1343,15 +1416,29 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
             return;
         }
         m = mpam_sel_mbwu_mon(s);
+        was_en = FIELD_EX32(m->ctl, MSMON_CFG_MBWU_CTL, EN);
 
         m->ctl = FIELD_DP32(value & MSMON_CFG_MBWU_CTL_WRITE_MASK,
                             MSMON_CFG_MBWU_CTL, TYPE, MSMON_MBWU_TYPE);
+        now_en = FIELD_EX32(m->ctl, MSMON_CFG_MBWU_CTL, EN);
+        if (!was_en && now_en) {
+            /* Do not charge the interval while the monitor was disabled. */
+            m->t0 = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+            s->num_mbwu_enabled++;
+            timer_mod(s->oflow_timer, m->t0 + MPAM_OFLOW_TICK_NS);
+        } else if (was_en && !now_en) {
+            s->num_mbwu_enabled--;
+            if (!s->num_mbwu_enabled) {
+                timer_del(s->oflow_timer);
+            }
+        }
         if (!(value & R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_MASK)) {
             m->oflow = false;               /* write-zero-to-clear */
         }
         if (!(value & R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_L_MASK)) {
             m->oflow_l = false;             /* write-zero-to-clear */
         }
+        mpam_msc_update_oflow_irq(s);
         return;
     }
     case A_MSMON_MBWU:
@@ -1414,6 +1501,7 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
                           MPAMF_ECR_WRITE_MASK, value);
         }
         s->ecr = value & MPAMF_ECR_WRITE_MASK;
+        mpam_msc_update_err_irq(s);
         return;
     case A_MPAMF_ESR:
         /*
@@ -1427,6 +1515,7 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
             return;
         }
         s->esr = deposit64(s->esr, 0, 32, value & MPAMF_ESR_WRITE_MASK);
+        mpam_msc_update_err_irq(s);
         return;
     case A_MPAMF_ESR + 0x4:
         if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR) ||
@@ -1438,6 +1527,7 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         /* Bits [63:36] are reserved; [35:32] hold RIS. */
         s->esr = deposit64(s->esr, 32, 32,
                            value & (MPAMF_ESR_WRITE_MASK >> 32));
+        mpam_msc_update_err_irq(s);
         return;
     default:
         qemu_log_mask(LOG_UNIMP,
@@ -1478,6 +1568,7 @@ static void mpam_msc_state_init(MPAMMSCState *s)
     s->mon_sel = 0;
     s->ecr = 0;
     s->esr = 0;
+    s->num_mbwu_enabled = 0;
 
     for (int i = 0; i < s->num_ris; i++) {
         uint32_t cmax_wd, cassoc_wd, cmax_mask, cassoc_mask;
@@ -1546,6 +1637,15 @@ static void mpam_msc_reset(DeviceState *dev)
     MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
 
     mpam_msc_state_init(s);
+    if (s->oflow_timer) {
+        timer_del(s->oflow_timer);
+    }
+    /*
+     * Drive the level-held lines low: clearing the state alone does
+     * not lower an already asserted GPIO.
+     */
+    mpam_msc_update_err_irq(s);
+    mpam_msc_update_oflow_irq(s);
 }
 
 static void mpam_msc_realize(DeviceState *dev, Error **errp)
@@ -1599,6 +1699,7 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
         s->mpamf[i].csu_mons = g_new0(MpamCsuMon, s->num_csu_mon);
     }
 
+    s->oflow_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, mpam_msc_oflow_tick, s);
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
                           MPAM_SIZE);
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
@@ -1606,6 +1707,14 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
     sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->oflow_irq);
 }
 
+static void mpam_msc_unrealize(DeviceState *dev)
+{
+    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
+
+    timer_del(s->oflow_timer);
+    timer_free(s->oflow_timer);
+}
+
 /*
  * Fill in the identity registers every MSC implements: the PARTID and
  * RIS geometry, the ESR surface and the PARTID narrowing map.  The
@@ -1784,6 +1893,7 @@ static void mpam_msc_init(ObjectClass *klass, const void *data)
 
     device_class_set_props(dc, mpam_msc_props);
     dc->realize = mpam_msc_realize;
+    dc->unrealize = mpam_msc_unrealize;
     /* Board-internal sysbus devices; not creatable from the command line. */
     dc->user_creatable = false;
     device_class_set_legacy_reset(dc, mpam_msc_reset);
-- 
2.34.1


