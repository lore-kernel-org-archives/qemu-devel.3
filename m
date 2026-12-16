Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07055606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V0nfiDCZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjST-0007M7-Mv; Wed, 16 Dec 2026 02:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSB-00075s-Mu; Wed, 16 Dec 2026 02:29:36 -0500
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS5-00046N-EP; Wed, 16 Dec 2026 02:29:35 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=1fLaisbB5zIhWkiLIp1m1yTwN5sr9t/C/YEhE9SMsNk=;
 b=V0nfiDCZpRXJdVPnjWcVNqJ0l8wx+whnoFBKyZwnkTublDajS7C0Qrj2N4HHK97BRB+ocNrWT
 hMByaaLXUk2847+loaTc9jzaIe//3rHRaMXDHrZ/LXmDLTxNehLD+PTC8p3K+xMk5SbAIdaFz+G
 0sXKqh1IKlwNV9nJiTkiVAY=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jq59J5MCdz12Lcp;
 Wed, 16 Dec 2026 15:27:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 4D40B40577;
 Wed, 16 Dec 2026 15:29:26 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:25 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 27/31] hw/arm/mpam: Emulate CSU cache-usage monitoring
Date: Wed, 16 Dec 2026 15:29:13 +0800
Message-ID: <20261216072917.1129052-28-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.220;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout05.his.huawei.com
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

Model cache storage usage as a snapshot: the cache MSC's capacity
(sized per cache level from the board topology) scaled by the CPBM
portion fraction of the filtered PARTID, so occupancy readings track
the configured CBM.  MSMON_CSU is reported read-only (CSU_RO) with
VALUE in bits [30:0]; the capture registers and CTL capture bits are
not implemented (HAS_CAPTURE == 0).

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 157 +++++++++++++++++++++++++++++++++++++++++++++++++-
 hw/arm/virt.c |  15 +++++
 2 files changed, 169 insertions(+), 3 deletions(-)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 3ac9793322..30f032cfe0 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -11,6 +11,7 @@
 #include "qemu/timer.h"
 #include "qemu/host-utils.h"
 #include "qemu/bitops.h"
+#include "qemu/units.h"
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/registerfields.h"
@@ -167,7 +168,34 @@ REG32(MSMON_OFLOW_SR, 0x08f0)
     FIELD(MSMON_OFLOW_SR, CSU_OFLOW_PND, 31, 1)
 
 REG32(MSMON_CFG_CSU_FLT, 0x0810)
+    FIELD(MSMON_CFG_CSU_FLT, PARTID, 0, 16)
+    FIELD(MSMON_CFG_CSU_FLT, PMG, 16, 8)
+    FIELD(MSMON_CFG_CSU_FLT, XCL, 31, 1)
+
 REG32(MSMON_CFG_CSU_CTL, 0x0818)
+    FIELD(MSMON_CFG_CSU_CTL, TYPE, 0, 8)
+    FIELD(MSMON_CFG_CSU_CTL, MATCH_PARTID, 16, 1)
+    FIELD(MSMON_CFG_CSU_CTL, MATCH_PMG, 17, 1)
+    FIELD(MSMON_CFG_CSU_CTL, EN, 31, 1)
+
+/* MSMON_CFG_CSU_CTL.TYPE: read-only monitor type code. */
+#define MSMON_CSU_TYPE 0x43
+
+/*
+ * MSMON_CFG_CSU_FLT.XCL (bit[31]) is RES0 because HAS_XCL is not
+ * advertised (IHI 0099 9.7.3); only PARTID and PMG are writable.
+ */
+#define MSMON_CFG_CSU_FLT_WRITE_MASK ( \
+    R_MSMON_CFG_CSU_FLT_PARTID_MASK | \
+    R_MSMON_CFG_CSU_FLT_PMG_MASK)
+
+#define MSMON_CFG_CSU_CTL_WRITE_MASK ( \
+    R_MSMON_CFG_CSU_CTL_MATCH_PARTID_MASK | \
+    R_MSMON_CFG_CSU_CTL_MATCH_PMG_MASK | \
+    R_MSMON_CFG_CSU_CTL_EN_MASK)
+
+REG32(MSMON_CSU, 0x0840)             /* 31-bit value, bit31 NRDY */
+REG32(MSMON_CSU_CAPTURE, 0x0848)
 
 REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
 REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
@@ -310,6 +338,16 @@ typedef struct MpamMbwuMon {
     bool frozen;
 } MpamMbwuMon;
 
+/*
+ * One CSU monitor instance.  Occupancy is modelled as a snapshot of
+ * the cache capacity scaled by the CPBM fraction of the filtered
+ * PARTID, so readings track the configured CBM.
+ */
+typedef struct MpamCsuMon {
+    uint32_t flt;
+    uint32_t ctl;
+} MpamCsuMon;
+
 typedef struct Mpamf {
     uint64_t idr;
     uint32_t iidr;
@@ -333,6 +371,7 @@ typedef struct Mpamf {
     MpamfPerNrwId *per_nrw_id;
 
     MpamMbwuMon *mbwu_mons;
+    MpamCsuMon *csu_mons;
 } Mpamf;
 
 typedef struct MPAMMSCState {
@@ -350,6 +389,8 @@ typedef struct MPAMMSCState {
     uint8_t num_ris;
     uint32_t num_mbwu_mon;
     uint64_t bw_nominal_bps;
+    uint32_t num_csu_mon;
+    uint64_t csu_capacity;
 
     /*
      * Wired-interrupt GSIVs the board assigned (INTID = SPI + 32).  Zero
@@ -559,6 +600,36 @@ static uint64_t mpam_mbwu_value(MPAMMSCState *s, Mpamf *mf, MpamMbwuMon *m)
     return v;
 }
 
+static MpamCsuMon *mpam_csu_mon(MPAMMSCState *s, Mpamf *mf)
+{
+    unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
+
+    if (mon >= s->num_csu_mon) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "MPAM: MON_SEL %d out of range (num-csu-mon %d)\n",
+                      mon, s->num_csu_mon);
+        mon = 0;
+    }
+    return &mf->csu_mons[mon];
+}
+
+/*
+ * Snapshot occupancy: the cache capacity scaled by the fraction of CPBM
+ * portions the filtered PARTID is allowed to occupy.
+ */
+static uint32_t mpam_csu_value(MPAMMSCState *s, Mpamf *mf, MpamCsuMon *m)
+{
+    if (FIELD_EX32(m->ctl, MSMON_CFG_CSU_CTL, EN) &&
+        FIELD_EX32(m->ctl, MSMON_CFG_CSU_CTL, MATCH_PARTID)) {
+        uint32_t partid = FIELD_EX32(m->flt, MSMON_CFG_CSU_FLT, PARTID);
+        uint32_t nrw = mpam_partid_to_intpartid(s, mf, partid);
+        uint32_t cpbm = mf->per_nrw_id[nrw].cfg_cpbm[0];
+
+        return muldiv64(s->csu_capacity, ctpop32(cpbm), MPAM_CACHE_PART);
+    }
+    return 0;
+}
+
 typedef struct MPAMMSCMemState {
     MPAMMSCState parent;
 } MPAMMSCMemState;
@@ -683,6 +754,34 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return 0;
         }
         return s->mon_sel;
+    case A_MSMON_CFG_CSU_FLT:
+        if (!mpam_has_csu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CSU_FLT with no CSU monitor\n");
+            return 0;
+        }
+        return mpam_csu_mon(s, mpam_mon_ris(s))->flt;
+    case A_MSMON_CFG_CSU_CTL:
+        if (!mpam_has_csu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CSU_CTL with no CSU monitor\n");
+            return 0;
+        }
+        return mpam_csu_mon(s, mpam_mon_ris(s))->ctl;
+    case A_MSMON_CSU ... (A_MSMON_CSU + 3):
+    {
+        uint32_t v;
+
+        if (!mpam_has_csu_mon(mpamf)) {
+            return 0;
+        }
+        v = mpam_csu_value(s, mpam_mon_ris(s),
+                           mpam_csu_mon(s, mpam_mon_ris(s)));
+
+        /* VALUE is bits [30:0]; NRDY (bit 31) is never set. */
+        return extract32(v, (offset - A_MSMON_CSU) * 8,
+                         31 - (offset - A_MSMON_CSU) * 8);
+    }
     case A_MSMON_CFG_MBWU_FLT:
         if (!mpam_has_mbwu_mon(mpamf)) {
             qemu_log_mask(LOG_UNIMP,
@@ -1241,12 +1340,35 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         return;
     }
     case A_MSMON_CAPT_EVNT:
-    case A_MSMON_CFG_CSU_FLT:
-    case A_MSMON_CFG_CSU_CTL:
         qemu_log_mask(LOG_UNIMP,
-                      "MPAM: cache-usage monitoring not implemented (write %lx)\n",
+                      "MPAM: Capture events not implemented (write %lx)\n",
                       offset);
         return;
+    case A_MSMON_CFG_CSU_FLT:
+    {
+        /*
+         * Only PARTID and a PMG up to PMG_MAX are writable;
+         * HAS_XCL is not advertised.
+         */
+        mpam_csu_mon(s, mpam_mon_ris(s))->flt = value & MSMON_CFG_CSU_FLT_WRITE_MASK;
+        return;
+    }
+    case A_MSMON_CFG_CSU_CTL:
+        if (!mpam_has_csu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CSU_CTL with no CSU monitor\n");
+            return;
+        }
+        mpam_csu_mon(s, mpam_mon_ris(s))->ctl =
+            FIELD_DP32(value & MSMON_CFG_CSU_CTL_WRITE_MASK,
+                       MSMON_CFG_CSU_CTL, TYPE, MSMON_CSU_TYPE);
+        return;
+    case A_MSMON_CSU:
+        /*
+         * MSMON_CSU is read-only (MPAMF_CSUMON_IDR.CSU_RO): writes are
+         * ignored and the snapshot stays permanently ready (NRDY == 0).
+         */
+        return;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
@@ -1292,6 +1414,12 @@ static void mpam_msc_state_init(MPAMMSCState *s)
         memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
         memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
         memset(mpamf->mbwu_mons, 0, sizeof(MpamMbwuMon) * s->num_mbwu_mon);
+        memset(mpamf->csu_mons, 0, sizeof(MpamCsuMon) * s->num_csu_mon);
+        for (int m = 0; m < s->num_csu_mon; m++) {
+            /* TYPE is read-only and reports 0x43 for CSU monitors. */
+            mpamf->csu_mons[m].ctl =
+                FIELD_DP32(0, MSMON_CFG_CSU_CTL, TYPE, MSMON_CSU_TYPE);
+        }
         /*
          * t0 is a virtual-clock timestamp; zero is a valid value (the
          * clock starts at zero), so initialise it explicitly rather than
@@ -1383,11 +1511,20 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "num-mbwu-mon must be in the range 1..%d", UINT16_MAX);
         return;
     }
+    /*
+     * NUM_MON (MPAMF_CSUMON_IDR) is a 16-bit count of monitor
+     * instances, so UINT16_MAX is the largest value it can encode.
+     */
+    if (s->num_csu_mon > UINT16_MAX) {
+        error_setg(errp, "num-csu-mon must be <= %d", UINT16_MAX);
+        return;
+    }
     s->mpamf = g_new0(Mpamf, s->num_ris);
     for (int i = 0; i < s->num_ris; i++) {
         s->mpamf[i].per_nrw_id = g_new0(MpamfPerNrwId, s->num_int_partid);
         s->mpamf[i].cfg_intpartid = g_new0(uint32_t, s->num_partid);
         s->mpamf[i].mbwu_mons = g_new0(MpamMbwuMon, s->num_mbwu_mon);
+        s->mpamf[i].csu_mons = g_new0(MpamCsuMon, s->num_csu_mon);
     }
 
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
@@ -1507,6 +1644,17 @@ static void mpam_msc_cache_realize(DeviceState *dev, Error **errp)
     for (int i = 0; i < s->num_ris; i++) {
         Mpamf *mpamf = &s->mpamf[i];
 
+        if (s->num_csu_mon) {
+            mpamf->msmon_idr = FIELD_DP32(mpamf->msmon_idr,
+                                          MPAMF_MSMON_IDR, MSMON_CSU, 1);
+            mpamf->csumon_idr = FIELD_DP32(mpamf->csumon_idr,
+                                           MPAMF_CSUMON_IDR, NUM_MON,
+                                           s->num_csu_mon);
+            /* The snapshot is never writable: report it read-only. */
+            mpamf->csumon_idr = FIELD_DP32(mpamf->csumon_idr,
+                                           MPAMF_CSUMON_IDR, CSU_RO, 1);
+        }
+
         mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART, 1);
         mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART, 1);
         mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_PRI_PART, 1);
@@ -1544,6 +1692,9 @@ static const Property mpam_msc_props[] = {
     DEFINE_PROP_UINT32("num-mbwu-mon", MPAMMSCState, num_mbwu_mon, 8),
     DEFINE_PROP_UINT64("bw-nominal-bps", MPAMMSCState, bw_nominal_bps,
                        10000000000ULL),  /* 10 GB/s default bandwidth */
+    DEFINE_PROP_UINT32("num-csu-mon", MPAMMSCState, num_csu_mon, 4),
+    DEFINE_PROP_UINT64("csu-capacity-bytes", MPAMMSCState, csu_capacity,
+                       32 * MiB),
     DEFINE_PROP_UINT32("err-gsiv", MPAMMSCState, err_gsiv, 0),
     DEFINE_PROP_UINT32("oflow-gsiv", MPAMMSCState, oflow_gsiv, 0),
     DEFINE_PROP_UINT16("node", MPAMMSCState, node, UINT16_MAX),
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index a8def4a5e2..b46a980129 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2230,6 +2230,18 @@ static void create_mpam_msc_cache(VirtMachineState *vms,
     int err_spi, oflow_spi;
     DeviceState *dev;
 
+    CPUCoreCaches caches[CPU_MAX_CACHES];
+    unsigned int num_caches;
+    uint32_t csu_capacity = 0;
+
+    num_caches = virt_get_caches(vms, caches);
+    for (unsigned int c = 0; c < num_caches; c++) {
+        if (caches[c].level == level && caches[c].type == UNIFIED_CACHE) {
+            csu_capacity = caches[c].size;
+            break;
+        }
+    }
+
     /*
      * One MSC per level, one RIS instance per cache: a single MSC
      * covering several instances of a resource is the shape of
@@ -2247,6 +2259,9 @@ static void create_mpam_msc_cache(VirtMachineState *vms,
                              &error_fatal);
     object_property_set_uint(OBJECT(dev), "cpu", 0, &error_fatal);
     mpam_msc_assign_irqs(dev, &err_spi, &oflow_spi, next_spi);
+    /* Occupancy model: usage = capacity scaled by the CPBM fraction */
+    object_property_set_uint(OBJECT(dev), "csu-capacity-bytes",
+                             csu_capacity, &error_fatal);
     mpam_msc_realize_and_wire(vms, dev, err_spi, oflow_spi, base);
 }
 
-- 
2.34.1


