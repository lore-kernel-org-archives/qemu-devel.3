Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27964606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PaWJUGLJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSW-0007RY-QN; Wed, 16 Dec 2026 02:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS8-00072d-9h; Wed, 16 Dec 2026 02:29:32 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS2-0003U4-Hz; Wed, 16 Dec 2026 02:29:31 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=UBIiu/IhZtb5N1mzTNWrWEwYJTTuzOIR0iFDoPdjbaY=;
 b=PaWJUGLJvoPnoPJLKqOFQQfHgvf+cRBw9GO/zrn8CLaIBL642un5O62cBiwP3tVbJkWHlofZn
 KN3RfdsyRJnJsIOgnLMsVV2QZdrriK1SVtoIQABDFhBNqBiSLMTmPPY8ECIApietO9Klzy6DXhX
 csRa4p843ODZYQOf7a67ayg=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jq59733DgzpStr;
 Wed, 16 Dec 2026 15:27:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 102394058C;
 Wed, 16 Dec 2026 15:29:19 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:18 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 13/31] hw/arm/mpam: Implement CPOR cache portion
 partitioning
Date: Wed, 16 Dec 2026 15:28:59 +0800
Message-ID: <20261216072917.1129052-14-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.218;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout03.his.huawei.com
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

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Implement the cache-portion partitioning control: MPAMF_CPOR_IDR
reports the CPBM width and the cache subtype advertises HAS_CPOR_PART,
so software can program the portion bitmap per internal PARTID.  CPBM
writes are masked to the implemented width, CPBM reads beyond that
width are rejected, and an MSC without CPOR support ignores the
accesses.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC.
---
 hw/arm/mpam.c | 83 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 2fa59a209a..b795f3ba79 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -266,6 +266,27 @@ typedef struct MPAMMSCState {
     uint8_t num_ris;
 } MPAMMSCState;
 
+/*
+ * ID narrowing may be in effect.  If it is there is an indirection
+ * table per RIS mapping from part_sel to the internal ID. To make things
+ * more complex, the Partition selection register can directly address
+ * internal IDs. That works for everything other than the ID map itself.
+ * This function pulls the right internal ID out of this complexity
+ * for use in accessing the per_nrw_id structures.
+ */
+static uint32_t mpam_get_nrw_id(MPAMMSCState *s)
+{
+    Mpamf *mpamf = &s->mpamf[s->ris];
+
+    if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
+        return s->part_sel;
+    }
+    if (s->internal_part_sel) {
+        return s->part_sel;
+    }
+    return mpamf->cfg_intpartid[s->part_sel];
+}
+
 typedef struct MPAMMSCMemState {
     MPAMMSCState parent;
 } MPAMMSCMemState;
@@ -301,6 +322,7 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
 {
     MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
     Mpamf *mpamf = &s->mpamf[s->ris];
+    uint32_t nrw_part_sel = mpam_get_nrw_id(s);
 
     switch (offset) {
     case A_MPAMF_IDR:
@@ -315,6 +337,13 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
         return mpamf->iidr;
     case A_MPAMF_AIDR:
         return mpamf->aidr;
+    case A_MPAMF_CPOR_IDR:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CPOR_IDR with no CPOR support\n");
+            return 0;
+        }
+        return mpamf->cpor_idr;
     case A_MPAMF_PARTID_NRW_IDR: {
         return mpamf->partid_nrw_idr;
     }
@@ -339,6 +368,26 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
         return mpamf->mbwumon_idr;
     case A_MPAMCFG_PART_SEL:
         return mpamf->cfg_part_sel;
+    case A_MPAMCFG_CPBM0...
+        (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
+    {
+        uint32_t cpbm_wd = FIELD_EX32(mpamf->cpor_idr, MPAMF_CPOR_IDR, CPBM_WD);
+        uint32_t array_offset = (offset - A_MPAMCFG_CPBM0) / sizeof(uint32_t);
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CPBM with no CPOR support\n");
+            return 0;
+        }
+
+        if (array_offset * MPAM_PBM_WORD_BITS >= cpbm_wd) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: CPBM%d out of range (CPBM_WD %u)\n",
+                          array_offset, cpbm_wd);
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset];
+    }
     default:
         qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", offset);
         return 0x0;
@@ -350,6 +399,7 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
 {
     MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
     Mpamf *mpamf = &s->mpamf[s->ris];
+    uint32_t nrw_part_sel = mpam_get_nrw_id(s);
 
     switch (offset) {
     case A_MPAMCFG_PART_SEL: {
@@ -382,6 +432,30 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         mpamf->cfg_part_sel = value & MPAMCFG_PART_SEL_WRITE_MASK;
         return;
     }
+    case A_MPAMCFG_CPBM0...
+        (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
+    {
+        uint32_t cpbm_wd = FIELD_EX32(mpamf->cpor_idr, MPAMF_CPOR_IDR, CPBM_WD);
+        uint32_t array_offset = (offset - A_MPAMCFG_CPBM0) / sizeof(uint32_t);
+        uint32_t bit = array_offset * MPAM_PBM_WORD_BITS;
+        uint32_t mask;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CPBM when !HAS_CPOR_PART\n");
+            return;
+        }
+
+        if (bit >= cpbm_wd) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: CPBM%d out of range (CPBM_WD %u)\n",
+                          array_offset, cpbm_wd);
+            return;
+        }
+        mask = (uint32_t)MAKE_64BIT_MASK(0, cpbm_wd - bit);
+        mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset] = value & mask;
+        return;
+    }
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
@@ -535,6 +609,15 @@ static void mpam_msc_cache_realize(DeviceState *dev, Error **errp)
     }
 
     mpamf_init_common(s, s->num_ris > 1);
+
+    for (int i = 0; i < s->num_ris; i++) {
+        Mpamf *mpamf = &s->mpamf[i];
+
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART, 1);
+
+        mpamf->cpor_idr = FIELD_DP32(mpamf->cpor_idr, MPAMF_CPOR_IDR, CPBM_WD,
+                                     MPAM_CACHE_PART);
+    }
     mpam_msc_state_init(s);
 }
 
-- 
2.34.1


