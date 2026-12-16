Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA8606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=N1ggEnel
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSa-0007Zz-Ps; Wed, 16 Dec 2026 02:30:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSC-00076R-QT; Wed, 16 Dec 2026 02:29:37 -0500
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS6-00040R-8F; Wed, 16 Dec 2026 02:29:36 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=w/XGbmO5x23GETm5ZenDf/5kjlRHLUd+zKudRXCB1Fk=;
 b=N1ggEnelpk6e6KXQ7vh1pZOZJsgPrI7k6N2HM35Nc1xTPfJ/9YjIDtHtdA8+DysMCYhHuP6KC
 aDN5FqPZuA145FPlUp3cIaHjigyQfqdP3hj+kYV764bF0VweVSG7XrT/J8fq3bszBDG5FPJw44k
 CqHubSCtvqPBCV95y0bGgds=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jq59P0DwHz1K9Xc;
 Wed, 16 Dec 2026 15:27:53 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 4C8AB40586;
 Wed, 16 Dec 2026 15:29:25 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:24 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 25/31] hw/arm/mpam: Emulate MBWU bandwidth monitoring
Date: Wed, 16 Dec 2026 15:29:11 +0800
Message-ID: <20261216072917.1129052-26-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.225;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout10.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the monitor infrastructure: MSMON_CFG_MON_SEL selection, the
monitoring-config registers (FLT/CTL) and MSMON_MBWU(_L), driven by
QEMU_CLOCK_VIRTUAL so the counter tracks the configured bandwidth
control (MBW_MAX / PBM via the linked memory-side MSC).

MSMON_MBWU.VALUE is bits [30:0] (bit 31 is NRDY, never set here) and
MSMON_MBWU_L.VALUE is 44 bits when LWD == 0 and 63 bits when LWD == 1;
each overflow latches its own CTL bit (OFLOW_STATUS / OFLOW_STATUS_L)
at the next wrap boundary, so clearing the status does not re-latch
until the counter wraps again.  OFLOW_FRZ freezes the value, and the
OFLOW_INTR_L enable for the long view is defined here.
MPAMF_MSMON_IDR.HAS_OFLOW_SR is advertised and backed by the read-only
MSMON_OFLOW_SR summary.  The capture registers and CTL capture bits are
not implemented (HAS_CAPTURE == 0) and read/write as reserved
locations; HAS_RWBW is not advertised either, so MBWU_FLT only stores
PARTID and PMG.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 451 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 449 insertions(+), 2 deletions(-)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index bc08438fee..78f81120e0 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -8,6 +8,9 @@
 #include "qemu/osdep.h"
 #include "qapi/error.h"
 #include "qemu/log.h"
+#include "qemu/timer.h"
+#include "qemu/host-utils.h"
+#include "qemu/bitops.h"
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/registerfields.h"
@@ -108,6 +111,64 @@ REG32(MPAMF_MBWUMON_IDR, 0x0090)
     FIELD(MPAMF_MBWUMON_IDR, HAS_LONG, 30, 1)
     FIELD(MPAMF_MBWUMON_IDR, HAS_CAPTURE, 31, 1)
 
+REG32(MSMON_CFG_MON_SEL, 0x0800)
+    FIELD(MSMON_CFG_MON_SEL, MON_SEL, 0, 16)
+    FIELD(MSMON_CFG_MON_SEL, RIS, 24, 4)
+
+REG32(MSMON_CFG_MBWU_FLT, 0x0820)
+    FIELD(MSMON_CFG_MBWU_FLT, PARTID, 0, 16)
+    FIELD(MSMON_CFG_MBWU_FLT, PMG, 16, 8)
+    FIELD(MSMON_CFG_MBWU_FLT, RWBW, 30, 2)
+
+REG32(MSMON_CFG_MBWU_CTL, 0x0828)
+    FIELD(MSMON_CFG_MBWU_CTL, TYPE, 0, 8)
+    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_INTR_L, 14, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_STATUS_L, 15, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, MATCH_PARTID, 16, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, MATCH_PMG, 17, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, SCLEN, 19, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, SUBTYPE, 20, 3)
+    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_FRZ, 24, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_INTR, 25, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_STATUS, 26, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, CAPT_RESET, 27, 1)
+    FIELD(MSMON_CFG_MBWU_CTL, CAPT_EVNT, 28, 3)
+    FIELD(MSMON_CFG_MBWU_CTL, EN, 31, 1)
+
+/* MSMON_CFG_MBWU_CTL.TYPE: read-only monitor type code. */
+#define MSMON_MBWU_TYPE 0x42
+
+#define MSMON_CFG_MBWU_CTL_WRITE_MASK ( \
+    R_MSMON_CFG_MBWU_CTL_MATCH_PARTID_MASK | \
+    R_MSMON_CFG_MBWU_CTL_MATCH_PMG_MASK | \
+    R_MSMON_CFG_MBWU_CTL_SCLEN_MASK | \
+    R_MSMON_CFG_MBWU_CTL_OFLOW_FRZ_MASK | \
+    R_MSMON_CFG_MBWU_CTL_OFLOW_INTR_MASK | \
+    R_MSMON_CFG_MBWU_CTL_OFLOW_INTR_L_MASK | \
+    R_MSMON_CFG_MBWU_CTL_EN_MASK)
+
+REG32(MSMON_MBWU, 0x0860)           /* 31-bit counter, bit31 NRDY */
+REG32(MSMON_MBWU_L, 0x0880)         /* 44-bit (LWD 0) or 63-bit VALUE */
+
+/*
+ * MSMON_MBWU.VALUE is bits [30:0]; bit 31 is NRDY.  MSMON_MBWU_L.VALUE
+ * is 44 bits when MPAMF_MBWUMON_IDR.LWD == 0 and 63 bits when LWD == 1.
+ */
+#define MPAM_MBWU_VALUE_BITS 31
+#define MPAM_MBWU_L_BITS_LWD0 44
+#define MPAM_MBWU_L_BITS_LWD1 63
+#define MPAM_MBWU_REG_BITS 32
+REG32(MSMON_MBWU_CAPTURE, 0x0868)
+REG32(MSMON_MBWU_L_CAPTURE, 0x0890)
+REG32(MSMON_CAPT_EVNT, 0x0808)
+REG32(MSMON_OFLOW_SR, 0x08f0)
+    FIELD(MSMON_OFLOW_SR, RIS_PND, 0, 16)
+    FIELD(MSMON_OFLOW_SR, MBWU_OFLOW_PND, 30, 1)
+    FIELD(MSMON_OFLOW_SR, CSU_OFLOW_PND, 31, 1)
+
+REG32(MSMON_CFG_CSU_FLT, 0x0810)
+REG32(MSMON_CFG_CSU_CTL, 0x0818)
+
 REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
 REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
 REG32(MPAMF_ERR_MSI_ADDR_H, 0x00e4)
@@ -229,6 +290,24 @@ typedef struct MpamfPerNrwId {
     uint32_t cfg_mbw_prop;
 } MpamfPerNrwId;
 
+/* State of one MBWU monitor instance (see mpam_mbwu_value()). */
+typedef struct MpamMbwuMon {
+    uint32_t flt;
+    uint32_t ctl;
+    uint64_t base;
+    int64_t t0;
+    uint64_t next_oflow;     /* next 31-bit wrap boundary, in bytes */
+    uint64_t next_oflow_l;   /* next long-view wrap boundary, or 0 */
+    bool oflow;      /* 32-bit MSMON_MBWU overflow -> CTL.OFLOW_STATUS */
+    bool oflow_l;    /* MSMON_MBWU_L overflow -> CTL.OFLOW_STATUS_L */
+    /*
+     * OFLOW_FRZ latched the count.  IHI 0099 9.7: a write to the count
+     * register unfreezes it.  One count backs both MSMON_MBWU and
+     * MSMON_MBWU_L here, so a write to either resumes it.
+     */
+    bool frozen;
+} MpamMbwuMon;
+
 typedef struct Mpamf {
     uint64_t idr;
     uint32_t iidr;
@@ -250,6 +329,8 @@ typedef struct Mpamf {
     uint32_t *cfg_intpartid;
 
     MpamfPerNrwId *per_nrw_id;
+
+    MpamMbwuMon *mbwu_mons;
 } Mpamf;
 
 typedef struct MPAMMSCState {
@@ -260,10 +341,13 @@ typedef struct MPAMMSCState {
     uint8_t ris;
     uint16_t part_sel; /* Technically per ris, but in same reg */
     bool internal_part_sel;
+    uint32_t mon_sel;
     struct MemoryRegion mr;
     uint32_t num_partid;
     uint32_t num_int_partid;
     uint8_t num_ris;
+    uint32_t num_mbwu_mon;
+    uint64_t bw_nominal_bps;
 
     /*
      * Wired-interrupt GSIVs the board assigned (INTID = SPI + 32).  Zero
@@ -283,6 +367,8 @@ typedef struct MPAMMSCState {
     qemu_irq oflow_irq;
 } MPAMMSCState;
 
+DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
+
 /*
  * Resolve a request PARTID onto the internal PARTID that holds its
  * configuration.  Without narrowing, both are the same.
@@ -310,6 +396,167 @@ static uint32_t mpam_get_nrw_id(MPAMMSCState *s)
     return mpam_partid_to_intpartid(s, mpamf, s->part_sel);
 }
 
+static Mpamf *mpam_mon_ris(MPAMMSCState *s)
+{
+    unsigned ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
+
+    if (ris >= s->num_ris) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "MPAM: MON_SEL RIS %d out of range (num-ris %d)\n",
+                      ris, s->num_ris);
+        ris = 0;
+    }
+    return &s->mpamf[ris];
+}
+
+static MpamMbwuMon *mpam_mbwu_mon(MPAMMSCState *s, Mpamf *mf)
+{
+    unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
+
+    if (mon >= s->num_mbwu_mon) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "MPAM: MON_SEL %d out of range (num-mbwu-mon %d)\n",
+                      mon, s->num_mbwu_mon);
+        mon = 0;
+    }
+    return &mf->mbwu_mons[mon];
+}
+
+/* Return the MBWU monitor selected by MSMON_CFG_MON_SEL. */
+static MpamMbwuMon *mpam_sel_mbwu_mon(MPAMMSCState *s)
+{
+    return mpam_mbwu_mon(s, mpam_mon_ris(s));
+}
+
+static unsigned mpam_mbwu_l_bits(Mpamf *mf)
+{
+    return FIELD_EX32(mf->mbwumon_idr, MPAMF_MBWUMON_IDR, LWD) ?
+           MPAM_MBWU_L_BITS_LWD1 : MPAM_MBWU_L_BITS_LWD0;
+}
+
+/* Return the next wrap boundary above v, or UINT64_MAX if none fits. */
+static uint64_t mpam_mbwu_next_wrap(uint64_t v, unsigned bits)
+{
+    uint64_t next;
+
+    if (bits >= MPAM_MBWU_L_BITS_LWD1) {
+        /*
+         * After 2^63 the next boundary is 2^64, which uint64_t cannot
+         * represent; saturate so the status is not re-latched.
+         */
+        return UINT64_MAX;
+    }
+    next = (v >> bits) + 1;
+    if (next > (UINT64_MAX >> bits)) {
+        return UINT64_MAX;
+    }
+    return next << bits;
+}
+
+/*
+ * Fraction of full bandwidth for one PARTID.  Only features the MSC
+ * advertises are used: PBM grants bandwidth, MBW_MAX caps it when
+ * HARDLIM is set, and the more restrictive wins.  With neither
+ * implemented the PARTID gets full bandwidth.
+ */
+static void mpam_mbw_fraction(Mpamf *mf, MpamfPerNrwId *cfg,
+                              uint64_t *num, uint64_t *den)
+{
+    uint32_t max = cfg->cfg_mbw_max & R_MPAMCFG_MBW_MAX_MAX_MASK;
+
+    *num = *den = UINT16_MAX;
+
+    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM)) {
+        *num = ctpop32(cfg->cfg_mbw_pbm[0] & MAKE_64BIT_MASK(0, MPAM_MBW_PART));
+        *den = MPAM_MBW_PART;
+    }
+
+    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX) &&
+        FIELD_EX32(cfg->cfg_mbw_max, MPAMCFG_MBW_MAX, HARDLIM) &&
+        max * *den < *num * UINT16_MAX) {
+        *num = max;
+        *den = UINT16_MAX;
+    }
+}
+
+/* Latch OFLOW at the next wrap boundary; clearing it waits for the next. */
+static void mpam_mbwu_latch_oflow(MpamMbwuMon *m, uint64_t v,
+                                  uint64_t *next, bool *oflow, unsigned bits)
+{
+    if (!*next) {
+        *next = BIT_ULL(bits);
+    }
+    if (*next != UINT64_MAX && v >= *next) {
+        *oflow = true;
+        *next = mpam_mbwu_next_wrap(v, bits);
+        if (FIELD_EX32(m->ctl, MSMON_CFG_MBWU_CTL, OFLOW_FRZ)) {
+            m->frozen = true;
+        }
+    }
+}
+
+/*
+ * Lazily advance the monitor's counter on register access, which keeps
+ * it deterministic under TCG.  While enabled it accumulates the nominal
+ * bandwidth scaled by the MBW_MAX fraction of the PARTID the filter
+ * selects, so monitor readings track the configured bandwidth control.
+ */
+static uint64_t mpam_mbwu_value(MPAMMSCState *s, Mpamf *mf, MpamMbwuMon *m)
+{
+    uint64_t v = m->base;
+    unsigned lwd_bits;
+    int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+    int64_t delta = now - m->t0;
+
+    if (FIELD_EX32(m->ctl, MSMON_CFG_MBWU_CTL, EN) && delta > 0) {
+        uint64_t rate_mbs;
+
+        if (m->frozen) {
+            /* OFLOW_FRZ froze the count; a write unfreezes it. */
+            m->t0 = now;
+            return m->base;
+        }
+        /*
+         * Scale the configured bandwidth by the partition fraction.
+         * Use decimal MB/s: muldiv64() takes a 32-bit multiplier and
+         * the nominal bandwidth in bytes/s (10 GB/s by default) does
+         * not fit.  Factoring 10^9 as 10^6 * 10^3, the /1000 below
+         * turns ns * MB/s into bytes.
+         */
+        rate_mbs = s->bw_nominal_bps / 1000000;
+
+        if (FIELD_EX32(m->ctl, MSMON_CFG_MBWU_CTL, MATCH_PARTID)) {
+            uint32_t partid = FIELD_EX32(m->flt, MSMON_CFG_MBWU_FLT, PARTID);
+            MPAMMSCState *cs = s;
+            Mpamf *cmf = mf;
+            MpamfPerNrwId *cfg;
+            uint64_t frac_num, frac_den;
+            uint32_t nrw;
+
+            nrw = mpam_partid_to_intpartid(cs, cmf, partid);
+            cfg = &cmf->per_nrw_id[nrw];
+
+            mpam_mbw_fraction(mf, cfg, &frac_num, &frac_den);
+            rate_mbs = muldiv64(rate_mbs, frac_num, frac_den);
+        }
+
+        /* rate_mbs is MB/s and delta is ns: ns * MB/s / 1000 = bytes. */
+        v += muldiv64(delta, rate_mbs, 1000);
+        /*
+         * VALUE is bits [30:0]; the long view is 44 or 63 bits per LWD.
+         * Each latches its own OFLOW_STATUS at the next wrap boundary.
+         */
+        mpam_mbwu_latch_oflow(m, v, &m->next_oflow, &m->oflow,
+                              MPAM_MBWU_VALUE_BITS);
+        lwd_bits = mpam_mbwu_l_bits(mf);
+        mpam_mbwu_latch_oflow(m, v, &m->next_oflow_l, &m->oflow_l, lwd_bits);
+    }
+    m->base = v;
+    m->t0 = now;
+
+    return v;
+}
+
 typedef struct MPAMMSCMemState {
     MPAMMSCState parent;
 } MPAMMSCMemState;
@@ -321,8 +568,6 @@ typedef struct MPAMMSCCacheState {
     uint16_t cpu;
 } MPAMMSCCacheState;
 
-DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
-
 /*
  * IHI 0099 9.4: a width-reported fraction field occupies the most
  * significant 'wd' bits of its 16-bit field; the remaining low bits are
@@ -431,6 +676,96 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return 0;
         }
         return mpamf->mbwumon_idr;
+    case A_MSMON_CFG_MON_SEL:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MSMON)) {
+            return 0;
+        }
+        return s->mon_sel;
+    case A_MSMON_CFG_MBWU_FLT:
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBWU_FLT with no MBWU monitor\n");
+            return 0;
+        }
+        return mpam_sel_mbwu_mon(s)->flt;
+    case A_MSMON_CFG_MBWU_CTL:
+    {
+        MpamMbwuMon *m;
+        uint32_t ctl;
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBWU_CTL with no MBWU monitor\n");
+            return 0;
+        }
+        m = mpam_sel_mbwu_mon(s);
+        ctl = m->ctl;
+
+        if (m->oflow) {
+            ctl |= R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_MASK;
+        }
+        if (m->oflow_l) {
+            ctl |= R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_L_MASK;
+        }
+        return ctl;
+    }
+    case A_MSMON_MBWU ... (A_MSMON_MBWU + 3):
+    {
+        unsigned shift = (offset - A_MSMON_MBWU) * 8;
+        uint64_t v;
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            return 0;
+        }
+        v = mpam_mbwu_value(s, mpam_mon_ris(s), mpam_sel_mbwu_mon(s));
+
+        return extract64(v, shift, MPAM_MBWU_VALUE_BITS - shift);
+    }
+    case A_MSMON_MBWU_L ... (A_MSMON_MBWU_L + 7):
+    {
+        uint64_t v;
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            return 0;
+        }
+        v = mpam_mbwu_value(s, mpam_mon_ris(s), mpam_sel_mbwu_mon(s));
+
+        /*
+         * VALUE is 44 bits when LWD == 0 (bits [43:0], bit 63 NRDY)
+         * and 63 bits when LWD == 1 (bits [62:0]).
+         */
+        if (offset == A_MSMON_MBWU_L + 4) {
+            unsigned bits = mpam_mbwu_l_bits(mpamf);
+
+            return extract64(v, MPAM_MBWU_REG_BITS, bits - MPAM_MBWU_REG_BITS);
+        }
+        return extract64(v, 0, MPAM_MBWU_REG_BITS);
+    }
+    case A_MSMON_OFLOW_SR:
+    {
+        uint32_t sr = 0;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MSMON) ||
+            !FIELD_EX32(mpamf->msmon_idr, MPAMF_MSMON_IDR, HAS_OFLOW_SR)) {
+            return 0;
+        }
+        for (int r = 0; r < s->num_ris; r++) {
+            for (int m = 0; m < s->num_mbwu_mon; m++) {
+                MpamMbwuMon *mon = &s->mpamf[r].mbwu_mons[m];
+
+                /* PND covers both OFLOW_STATUS and OFLOW_STATUS_L. */
+                if (mon->oflow || mon->oflow_l) {
+                    sr |= BIT(r);  /* RIS_PND<r> */
+                    sr |= R_MSMON_OFLOW_SR_MBWU_OFLOW_PND_MASK;
+                }
+            }
+        }
+        /*
+         * CSU occupancy is a snapshot bounded by the cache capacity,
+         * so CSU_OFLOW_PND can never be set in this model.
+         */
+        return sr;
+    }
     case A_MPAMF_ERR_MSI_MPAM:
     case A_MPAMF_ERR_MSI_ADDR_L:
     case A_MPAMF_ERR_MSI_ADDR_H:
@@ -785,6 +1120,74 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
             value & mask;
         return;
     }
+    case A_MSMON_CFG_MON_SEL:
+        /*
+         * RIS is RES0 unless both the extended IDR and resource
+         * instance selection are implemented.
+         */
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, EXT) ||
+            !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_RIS)) {
+            value &= ~R_MSMON_CFG_MON_SEL_RIS_MASK;
+        }
+        s->mon_sel = value & (R_MSMON_CFG_MON_SEL_MON_SEL_MASK |
+                              R_MSMON_CFG_MON_SEL_RIS_MASK);
+        return;
+    case A_MSMON_CFG_MBWU_FLT:
+    {
+        /*
+         * Only PARTID and a PMG up to PMG_MAX are writable;
+         * HAS_RWBW is not advertised.
+         */
+        mpam_sel_mbwu_mon(s)->flt = value & (R_MSMON_CFG_MBWU_FLT_PARTID_MASK |
+                                             R_MSMON_CFG_MBWU_FLT_PMG_MASK);
+        return;
+    }
+    case A_MSMON_CFG_MBWU_CTL:
+    {
+        MpamMbwuMon *m;
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBWU_CTL with no MBWU monitor\n");
+            return;
+        }
+        m = mpam_sel_mbwu_mon(s);
+
+        m->ctl = FIELD_DP32(value & MSMON_CFG_MBWU_CTL_WRITE_MASK,
+                            MSMON_CFG_MBWU_CTL, TYPE, MSMON_MBWU_TYPE);
+        if (!(value & R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_MASK)) {
+            m->oflow = false;               /* write-zero-to-clear */
+        }
+        if (!(value & R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_L_MASK)) {
+            m->oflow_l = false;             /* write-zero-to-clear */
+        }
+        return;
+    }
+    case A_MSMON_MBWU:
+    case A_MSMON_MBWU_L:
+    {
+        MpamMbwuMon *m;
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            return;
+        }
+        m = mpam_sel_mbwu_mon(s);
+
+        /* IHI 0099 9.7: a write to the count register unfreezes it. */
+        m->frozen = false;
+        m->base = 0;
+        m->next_oflow = BIT_ULL(MPAM_MBWU_VALUE_BITS);
+        m->next_oflow_l = 0;
+        m->t0 = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+        return;
+    }
+    case A_MSMON_CAPT_EVNT:
+    case A_MSMON_CFG_CSU_FLT:
+    case A_MSMON_CFG_CSU_CTL:
+        qemu_log_mask(LOG_UNIMP,
+                      "MPAM: cache-usage monitoring not implemented (write %lx)\n",
+                      offset);
+        return;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
@@ -821,6 +1224,7 @@ static void mpam_msc_state_init(MPAMMSCState *s)
     s->ris = 0;
     s->part_sel = 0;
     s->internal_part_sel = false;
+    s->mon_sel = 0;
 
     for (int i = 0; i < s->num_ris; i++) {
         Mpamf *mpamf = &s->mpamf[i];
@@ -828,6 +1232,21 @@ static void mpam_msc_state_init(MPAMMSCState *s)
 
         memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
         memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
+        memset(mpamf->mbwu_mons, 0, sizeof(MpamMbwuMon) * s->num_mbwu_mon);
+        /*
+         * t0 is a virtual-clock timestamp; zero is a valid value (the
+         * clock starts at zero), so initialise it explicitly rather than
+         * treating zero as "unset" on the first read.
+         */
+        for (int m = 0; m < s->num_mbwu_mon; m++) {
+            /* TYPE is read-only and reports 0x42 for MBWU monitors. */
+            mpamf->mbwu_mons[m].ctl =
+                FIELD_DP32(0, MSMON_CFG_MBWU_CTL, TYPE, MSMON_MBWU_TYPE);
+            mpamf->mbwu_mons[m].next_oflow = BIT_ULL(MPAM_MBWU_VALUE_BITS);
+            /* 0: derive the long-view boundary from LWD on first use. */
+            mpamf->mbwu_mons[m].next_oflow_l = 0;
+            mpamf->mbwu_mons[m].t0 = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+        }
         /*
          * Until software programs the map, wrap each request PARTID onto an
          * internal PARTID so the narrowing indirection is always in range.
@@ -889,10 +1308,24 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "num-int-partid must be <= 65536");
         return;
     }
+
+    /*
+     * A memory-side MSC always advertises an MBWU monitor, and both
+     * subtypes allocate the array, so it must not be empty.
+     */
+    /*
+     * NUM_MON (MPAMF_MBWUMON_IDR) is a 16-bit count of monitor
+     * instances, so UINT16_MAX is the largest value it can encode.
+     */
+    if (s->num_mbwu_mon < 1 || s->num_mbwu_mon > UINT16_MAX) {
+        error_setg(errp, "num-mbwu-mon must be in the range 1..%d", UINT16_MAX);
+        return;
+    }
     s->mpamf = g_new0(Mpamf, s->num_ris);
     for (int i = 0; i < s->num_ris; i++) {
         s->mpamf[i].per_nrw_id = g_new0(MpamfPerNrwId, s->num_int_partid);
         s->mpamf[i].cfg_intpartid = g_new0(uint32_t, s->num_partid);
+        s->mpamf[i].mbwu_mons = g_new0(MpamMbwuMon, s->num_mbwu_mon);
     }
 
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
@@ -929,6 +1362,17 @@ static void mpamf_init_common(MPAMMSCState *s, bool has_extd_esr)
                                 has_extd_esr);
         mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW,
                                 s->num_int_partid < s->num_partid);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_MSMON, 1);
+
+        mpamf->msmon_idr = FIELD_DP32(mpamf->msmon_idr,
+                                      MPAMF_MSMON_IDR, MSMON_MBWU, 1);
+        mpamf->msmon_idr = FIELD_DP32(mpamf->msmon_idr,
+                                      MPAMF_MSMON_IDR, HAS_OFLOW_SR, 1);
+        mpamf->mbwumon_idr = FIELD_DP32(mpamf->mbwumon_idr,
+                                        MPAMF_MBWUMON_IDR, NUM_MON,
+                                        s->num_mbwu_mon);
+        mpamf->mbwumon_idr = FIELD_DP32(mpamf->mbwumon_idr,
+                                        MPAMF_MBWUMON_IDR, HAS_LONG, 1);
 
         mpamf->iidr = FIELD_DP32(mpamf->iidr, MPAMF_IIDR, IMPLEMENTER,
                                  MPAM_IIDR_IMPLEMENTER);
@@ -1029,6 +1473,9 @@ static const Property mpam_msc_props[] = {
     DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
     DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
     DEFINE_PROP_UINT32("num-int-partid", MPAMMSCState, num_int_partid, 0),
+    DEFINE_PROP_UINT32("num-mbwu-mon", MPAMMSCState, num_mbwu_mon, 8),
+    DEFINE_PROP_UINT64("bw-nominal-bps", MPAMMSCState, bw_nominal_bps,
+                       10000000000ULL),  /* 10 GB/s default bandwidth */
     DEFINE_PROP_UINT32("err-gsiv", MPAMMSCState, err_gsiv, 0),
     DEFINE_PROP_UINT32("oflow-gsiv", MPAMMSCState, oflow_gsiv, 0),
     DEFINE_PROP_UINT16("node", MPAMMSCState, node, UINT16_MAX),
-- 
2.34.1


