Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1B0606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ruokh/ar
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSa-0007VX-5n; Wed, 16 Dec 2026 02:30:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS9-00074f-IK; Wed, 16 Dec 2026 02:29:34 -0500
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS2-0003g5-Uo; Wed, 16 Dec 2026 02:29:33 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=XEkrwMHwxNCr8c0gj0GPJvhojlLrxLVD5xBSmA5UtWQ=;
 b=ruokh/arAuG4suXXqcpIPqmPoSBYWLniSkWv6vUJmDeMCoTnxrLY7HbWTAgNqFq0ifmwF9vdf
 FgIKITOhxmW7noqj7+8a15c3xBfob9jg9zumWUBhnJz3AiD7neFA6GWHi7sy4sz+FLSYlyH6Vgu
 K5mRM/0ntZKP5v3yDShKmoY=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jq59Y6LWnz1T4Fr;
 Wed, 16 Dec 2026 15:28:01 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 9BAF34058E;
 Wed, 16 Dec 2026 15:29:21 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:20 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 18/31] hw/arm/mpam: Implement PARTID narrowing
Date: Wed, 16 Dec 2026 15:29:04 +0800
Message-ID: <20261216072917.1129052-19-ruanjinjie@huawei.com>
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

The MPAMCFG_INTPARTID register (0x600) has been defined but not yet
handled, so software could not program the request PARTID to internal
PARTID
mapping that PARTID narrowing is based on. Add read/write support:

- Writing MPAMCFG_INTPARTID stores the mapping for the request PARTID
  selected by MPAMCFG_PART_SEL; reads return the stored mapping.
- At reset, initialise the map to partid % num_int_partid so the
  indirection is always in range before software programs it.
  MBW_MAX also resets
  to 0xffff (full bandwidth) for every internal PARTID, matching
  hardware: an unprogrammed PARTID must not read as zero bandwidth.
- Clamp the narrowing indirection lookup to num_int_partid, and wrap
  MPAMCFG_PART_SEL writes into the supported PARTID space (the
  narrowed space for INTERNAL selectors) so software cannot trigger
  out-of-bounds accesses on the emulated arrays.

Software can now exercise PARTID narrowing: several request PARTIDs
share one internal PARTID's configuration, and the mappings can be
re-programmed at runtime.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 99 ++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 87 insertions(+), 12 deletions(-)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 2b338e5f35..e7b63c15fd 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -267,24 +267,30 @@ typedef struct MPAMMSCState {
 } MPAMMSCState;
 
 /*
- * ID narrowing may be in effect.  If it is there is an indirection
- * table per RIS mapping from part_sel to the internal ID. To make things
- * more complex, the Partition selection register can directly address
- * internal IDs. That works for everything other than the ID map itself.
- * This function pulls the right internal ID out of this complexity
- * for use in accessing the per_nrw_id structures.
+ * Resolve a request PARTID onto the internal PARTID that holds its
+ * configuration.  Without narrowing, both are the same.
+ */
+static uint32_t mpam_partid_to_intpartid(MPAMMSCState *s, Mpamf *mf,
+                                         uint32_t partid)
+{
+    if (!FIELD_EX32(mf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
+        return partid;
+    }
+    return mf->cfg_intpartid[partid % s->num_partid] % s->num_int_partid;
+}
+
+/*
+ * The selector can address request or internal PARTIDs directly; the
+ * internal form bypasses the narrowing table.
  */
 static uint32_t mpam_get_nrw_id(MPAMMSCState *s)
 {
     Mpamf *mpamf = &s->mpamf[s->ris];
 
-    if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
-        return s->part_sel;
-    }
     if (s->internal_part_sel) {
-        return s->part_sel;
+        return s->part_sel % s->num_int_partid;
     }
-    return mpamf->cfg_intpartid[s->part_sel];
+    return mpam_partid_to_intpartid(s, mpamf, s->part_sel);
 }
 
 typedef struct MPAMMSCMemState {
@@ -438,6 +444,17 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
         g_assert_not_reached();
     case A_MPAMCFG_PART_SEL:
         return mpamf->cfg_part_sel;
+    case A_MPAMCFG_INTPARTID: {
+        /*
+         * The map is only meaningful for resources that implement
+         * narrowing; others read as zero.
+         */
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
+            return 0;
+        }
+
+        return mpamf->cfg_intpartid[s->part_sel];
+    }
     case A_MPAMCFG_CMAX:
         if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
             FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, NO_CMAX)) {
@@ -537,7 +554,9 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
 
     switch (offset) {
     case A_MPAMCFG_PART_SEL: {
+        uint32_t partid_sel = FIELD_EX32(value, MPAMCFG_PART_SEL, PARTID_SEL);
         uint32_t ris;
+        uint32_t limit;
 
         if (value & ~MPAMCFG_PART_SEL_WRITE_MASK) {
             qemu_log_mask(LOG_UNIMP,
@@ -559,13 +578,39 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
                           ris, s->num_ris);
             return;
         }
+        /*
+         * IHI 0099 7.2.1: the MSC does not check PARTID_SEL on write
+         * (the first IMPLEMENTATION DEFINED behaviour); the selector
+         * wraps into the supported PARTID space instead.
+         */
+        limit = FIELD_EX32(value, MPAMCFG_PART_SEL, INTERNAL) ?
+                s->num_int_partid : s->num_partid;
+
+        s->part_sel = partid_sel % limit;
         s->ris = ris;
-        s->part_sel = FIELD_EX32(value, MPAMCFG_PART_SEL, PARTID_SEL);
         s->internal_part_sel = FIELD_EX32(value, MPAMCFG_PART_SEL, INTERNAL);
         mpamf = &s->mpamf[s->ris];
         mpamf->cfg_part_sel = value & MPAMCFG_PART_SEL_WRITE_MASK;
         return;
     }
+    case A_MPAMCFG_INTPARTID:
+    {
+        uint32_t int_partid = FIELD_EX32(value, MPAMCFG_INTPARTID, INTPARTID);
+
+        if (value & ~MPAMCFG_INTPARTID_WRITE_MASK) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to INTPARTID Mask=%x Value=%lx\n",
+                          MPAMCFG_INTPARTID_WRITE_MASK, value);
+        }
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to INTPARTID when !HAS_PARTID_NRW\n");
+            return;
+        }
+
+        mpamf->cfg_intpartid[s->part_sel] = int_partid;
+        return;
+    }
     case A_MPAMCFG_CMAX:
     {
         uint32_t wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CMAX_WD);
@@ -762,9 +807,39 @@ static void mpam_msc_state_init(MPAMMSCState *s)
 
     for (int i = 0; i < s->num_ris; i++) {
         Mpamf *mpamf = &s->mpamf[i];
+        uint32_t cmax_wd, cmax_mask;
 
         memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
         memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
+        /*
+         * Until software programs the map, wrap each request PARTID onto an
+         * internal PARTID so the narrowing indirection is always in range.
+         */
+        for (int p = 0; p < s->num_partid; p++) {
+            mpamf->cfg_intpartid[p] = p % s->num_int_partid;
+        }
+        /*
+         * per_nrw_id is indexed by INTERNAL PARTID: it has num_int_partid
+         * entries, not num_partid.
+         */
+        cmax_wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CMAX_WD);
+        cmax_mask = cmax_wd ? mpam_fracwd_mask(cmax_wd) : 0;
+
+        for (int p = 0; p < s->num_int_partid; p++) {
+            MpamfPerNrwId *cfg = &mpamf->per_nrw_id[p];
+
+            /*
+             * IHI 0099 Table 3-8: the default PARTID must be able to
+             * access all resources after reset.  Apply the same values
+             * to every internal PARTID so the model is deterministic.
+             */
+            cfg->cfg_cpbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_CACHE_PART);
+            cfg->cfg_cmax = cmax_mask;
+            cfg->cfg_mbw_pbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_MBW_PART);
+            /* MAX/MIN are full bandwidth; HARDLIM stays 0. */
+            cfg->cfg_mbw_max = R_MPAMCFG_MBW_MAX_MAX_MASK;
+            cfg->cfg_mbw_min = R_MPAMCFG_MBW_MIN_MIN_MASK;
+        }
     }
 }
 
-- 
2.34.1


