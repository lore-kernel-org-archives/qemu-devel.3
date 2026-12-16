Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32DE606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TkLmxSWF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjT6-0008Ia-5s; Wed, 16 Dec 2026 02:30:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSD-00077X-EZ; Wed, 16 Dec 2026 02:29:38 -0500
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS9-0004Jn-Bt; Wed, 16 Dec 2026 02:29:37 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=r5RlhC0qwvnFxTI18dykIoBWo7dGO/Hzmhy8z+DWg+Q=;
 b=TkLmxSWFWDiVctvDGvOanCdeg3pVARLxXkNqcL4HcC7Sx07hOotPFo7o9VLtI0n8vwaUKNwRb
 ptCNxAWHHxzX9HYh9lvp5vJddYFVkU48ibZcXs/892uyU2fOdMTlR6Zh8sHtoeG3N62nE+cRppZ
 tQS1rW9uj7+2SX2MNqC/sPk=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jq59h15mgz1T4Lx;
 Wed, 16 Dec 2026 15:28:08 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id DABD84058B;
 Wed, 16 Dec 2026 15:29:27 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:27 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 30/31] hw/arm/mpam: Record errors and reject invalid
 configuration writes
Date: Wed, 16 Dec 2026 15:29:16 +0800
Message-ID: <20261216072917.1129052-31-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.216;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout01.his.huawei.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add MPAMF_ESR error recording with the IHI 0099 Table 7-1
encodings this model can raise, injected on the check-and-reject
write paths: Undefined_RIS_PART_SEL / Undefined_RIS_MON_SEL on
out-of-range selector RIS (the range check also subsumes nonzero
RIS on an MSC without RIS support), intPARTID_Range on INTERNAL=0
or out-of-range intPARTID, Monitor_Range on MON_SEL beyond every
monitor type, and MSMONCFG_ID_RANGE on out-of-range filter PARTID.
All of these are write paths; normal operation
raises nothing.  A recorded error overwrites PARTID_MON/PMG/RIS
and sets OVRWR if a previous error was still latched.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 140 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 140 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index dca64ff526..77459f63cb 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -219,6 +219,14 @@ REG64(MPAMF_ESR, 0x00f8)
     R_MPAMF_ESR_ERRCODE_MASK | R_MPAMF_ESR_OVRWR_MASK | \
     R_MPAMF_ESR_RIS_MASK)
 
+/* IHI 0099 Table 7-1: MPAMF_ESR.ERRCODE encodings this model can raise */
+#define MPAM_ERRCODE_PARTID_SEL_RANGE    1
+#define MPAM_ERRCODE_MSMONCFG_ID_RANGE   3
+#define MPAM_ERRCODE_MONITOR_RANGE       5
+#define MPAM_ERRCODE_INTPARTID_RANGE     6
+#define MPAM_ERRCODE_UNDEF_RIS_PART_SEL  8
+#define MPAM_ERRCODE_UNDEF_RIS_MON_SEL  10
+
 REG32(MPAMCFG_PART_SEL, 0x0100)
     FIELD(MPAMCFG_PART_SEL, PARTID_SEL, 0, 16)
     FIELD(MPAMCFG_PART_SEL, INTERNAL, 16, 1)
@@ -478,6 +486,32 @@ static void mpam_msc_update_err_irq(MPAMMSCState *s)
     qemu_set_irq(s->err_irq, int_en && active);
 }
 
+/*
+ * Record an error in MPAMF_ESR and raise the error interrupt if enabled.
+ * PARTID_MON also carries a selector value (e.g. MON_SEL) for the errors
+ * where Table 7-1 lists "MON_SEL and RIS" as the fields in effect.
+ */
+static void mpam_msc_inject_error(MPAMMSCState *s, uint32_t errcode,
+                                  uint16_t partid_mon, uint8_t pmg,
+                                  uint8_t ris)
+{
+    uint64_t esr = 0;
+
+    if (FIELD_EX64(s->esr, MPAMF_ESR, ERRCODE)) {
+        esr = FIELD_DP64(esr, MPAMF_ESR, OVRWR, 1);
+    }
+    esr = FIELD_DP64(esr, MPAMF_ESR, PARTID_MON, partid_mon);
+    esr = FIELD_DP64(esr, MPAMF_ESR, PMG, pmg);
+    esr = FIELD_DP64(esr, MPAMF_ESR, ERRCODE, errcode);
+    esr = FIELD_DP64(esr, MPAMF_ESR, RIS, ris);
+    s->esr = esr;
+
+    qemu_log_mask(LOG_GUEST_ERROR,
+                  "MPAM: error 0x%x partid/mon %u pmg %u ris %u\n",
+                  errcode, partid_mon, pmg, ris);
+    mpam_msc_update_err_irq(s);
+}
+
 /*
  * IHI 0099 8.3: the overflow interrupt is signalled while any monitor has
  * latched OFLOW_STATUS with OFLOW_INTR set; clearing OFLOW_STATUS of all
@@ -521,9 +555,12 @@ static MpamMbwuMon *mpam_mbwu_mon(MPAMMSCState *s, Mpamf *mf)
     unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
 
     if (mon >= s->num_mbwu_mon) {
+        unsigned ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
+
         qemu_log_mask(LOG_GUEST_ERROR,
                       "MPAM: MON_SEL %d out of range (num-mbwu-mon %d)\n",
                       mon, s->num_mbwu_mon);
+        mpam_msc_inject_error(s, MPAM_ERRCODE_MONITOR_RANGE, mon, 0, ris);
         mon = 0;
     }
     return &mf->mbwu_mons[mon];
@@ -689,9 +726,12 @@ static MpamCsuMon *mpam_csu_mon(MPAMMSCState *s, Mpamf *mf)
     unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
 
     if (mon >= s->num_csu_mon) {
+        unsigned ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
+
         qemu_log_mask(LOG_GUEST_ERROR,
                       "MPAM: MON_SEL %d out of range (num-csu-mon %d)\n",
                       mon, s->num_csu_mon);
+        mpam_msc_inject_error(s, MPAM_ERRCODE_MONITOR_RANGE, mon, 0, ris);
         mon = 0;
     }
     return &mf->csu_mons[mon];
@@ -1150,6 +1190,8 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
             qemu_log_mask(LOG_GUEST_ERROR,
                           "MPAM: RIS %d out of range (num-ris %d)\n",
                           ris, s->num_ris);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_UNDEF_RIS_PART_SEL,
+                                  partid_sel, 0, ris);
             return;
         }
         /*
@@ -1181,6 +1223,19 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
                           "MPAM: Unexpected write to INTPARTID when !HAS_PARTID_NRW\n");
             return;
         }
+        /*
+         * Table 7-1: writing INTERNAL as zero, or an out-of-range
+         * intPARTID, raises intPARTID_Range and is not written.
+         */
+        if (!FIELD_EX32(value, MPAMCFG_INTPARTID, INTERNAL) ||
+            int_partid >= s->num_int_partid) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: INTPARTID write invalid (value %x, max %d)\n",
+                          int_partid, s->num_int_partid - 1);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_INTPARTID_RANGE, int_partid,
+                                  0, s->ris);
+            return;
+        }
 
         mpamf->cfg_intpartid[s->part_sel] = int_partid;
         return;
@@ -1384,6 +1439,16 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         return;
     }
     case A_MSMON_CFG_MON_SEL:
+    {
+        uint32_t num_mon = MAX(s->num_csu_mon, s->num_mbwu_mon);
+        uint32_t mon, ris;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MSMON)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MON_SEL with no MSMON\n");
+            return;
+        }
+
         /*
          * RIS is RES0 unless both the extended IDR and resource
          * instance selection are implemented.
@@ -1392,11 +1457,60 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
             !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_RIS)) {
             value &= ~R_MSMON_CFG_MON_SEL_RIS_MASK;
         }
+        mon = FIELD_EX32(value, MSMON_CFG_MON_SEL, MON_SEL);
+        ris = FIELD_EX32(value, MSMON_CFG_MON_SEL, RIS);
+
+        /*
+         * Check-and-reject (IHI 0099 7.2.9): RIS selects a nonexistent
+         * resource instance or MON_SEL exceeds every monitor type this
+         * MSC implements.
+         */
+        if (ris >= s->num_ris) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MON_SEL RIS %d out of range (num-ris %d)\n",
+                          ris, s->num_ris);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_UNDEF_RIS_MON_SEL,
+                                  mon, 0, ris);
+            return;
+        }
+        if (mon >= num_mon) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MON_SEL %d out of range (max %d)\n",
+                          mon, num_mon - 1);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_MONITOR_RANGE, mon, 0, ris);
+            return;
+        }
         s->mon_sel = value & (R_MSMON_CFG_MON_SEL_MON_SEL_MASK |
                               R_MSMON_CFG_MON_SEL_RIS_MASK);
         return;
+    }
     case A_MSMON_CFG_MBWU_FLT:
     {
+        uint32_t partid = FIELD_EX32(value, MSMON_CFG_MBWU_FLT, PARTID);
+        uint32_t pmg = FIELD_EX32(value, MSMON_CFG_MBWU_FLT, PMG);
+        uint32_t pmg_max = FIELD_EX32(mpamf->idr, MPAMF_IDR, PMG_MAX);
+        uint32_t ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
+
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBWU_FLT with no MBWU monitor\n");
+            return;
+        }
+        if (partid >= s->num_partid) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MBWU_FLT PARTID %d out of range\n", partid);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_MSMONCFG_ID_RANGE,
+                                  partid, pmg, ris);
+            return;
+        }
+        if (pmg > pmg_max) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MBWU_FLT PMG %d out of range (max %d)\n",
+                          pmg, pmg_max);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_MSMONCFG_ID_RANGE,
+                                  partid, pmg, ris);
+            return;
+        }
         /*
          * Only PARTID and a PMG up to PMG_MAX are writable;
          * HAS_RWBW is not advertised.
@@ -1466,6 +1580,32 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         return;
     case A_MSMON_CFG_CSU_FLT:
     {
+        uint32_t partid = FIELD_EX32(value, MSMON_CFG_CSU_FLT, PARTID);
+        uint32_t pmg = FIELD_EX32(value, MSMON_CFG_CSU_FLT, PMG);
+        uint32_t pmg_max = FIELD_EX32(mpamf->idr, MPAMF_IDR, PMG_MAX);
+        uint32_t ris = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, RIS);
+
+        if (!mpam_has_csu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CSU_FLT with no CSU monitor\n");
+            return;
+        }
+        if (partid >= s->num_partid) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: CSU_FLT PARTID %d out of range\n",
+                          partid);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_MSMONCFG_ID_RANGE,
+                                  partid, pmg, ris);
+            return;
+        }
+        if (pmg > pmg_max) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: CSU_FLT PMG %d out of range (max %d)\n",
+                          pmg, pmg_max);
+            mpam_msc_inject_error(s, MPAM_ERRCODE_MSMONCFG_ID_RANGE,
+                                  partid, pmg, ris);
+            return;
+        }
         /*
          * Only PARTID and a PMG up to PMG_MAX are writable;
          * HAS_XCL is not advertised.
-- 
2.34.1


