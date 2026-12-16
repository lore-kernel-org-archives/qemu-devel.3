Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B02606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vvEil+/z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSP-0007Gs-NH; Wed, 16 Dec 2026 02:29:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS6-000704-He; Wed, 16 Dec 2026 02:29:30 -0500
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRz-0003EI-6y; Wed, 16 Dec 2026 02:29:30 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=wZhALAEiWYdiLLJgsYMeqUMnSUnHbYeOjJDAzb48Xyg=;
 b=vvEil+/z7NQpB9VwPNDqJNK/LcAG41ACXBSPVIaP7qUjZ0jGeH7xsZEs8gsnBQbmc4eZAp6oB
 GvSA1eMW9JV0vARdWmZxESh8bZquShLomLx2Icw+VcYu3nC2Hfw37jgWsNueVg6YKKUe3/KG5c6
 87K0VbOq3P2oQSMtNQ1KsPU=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jq5932wpjzcb4l;
 Wed, 16 Dec 2026 15:27:35 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 7E8B04058C;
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
Subject: [PATCH v3 14/31] hw/arm/mpam: Implement MBW bandwidth partitioning
Date: Wed, 16 Dec 2026 15:29:00 +0800
Message-ID: <20261216072917.1129052-15-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.217;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout02.his.huawei.com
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

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Implement the memory-bandwidth partitioning controls.  MPAMF_MBW_IDR
reports the fraction width and the MIN/MAX/PBM/PROP capabilities, and
the memory subtype advertises HAS_MBW_PART.  The controls and the
portion bitmap are stored per internal PARTID: writes are masked to
the implemented fraction and bitmap widths, and reads beyond the
bitmap width are rejected.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC.
---
 hw/arm/mpam.c | 166 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index b795f3ba79..ef7cc0be70 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -300,6 +300,19 @@ typedef struct MPAMMSCCacheState {
 
 DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
 
+/*
+ * IHI 0099 9.4: a width-reported fraction field occupies the most
+ * significant 'wd' bits of its 16-bit field; the remaining low bits are
+ * RAZ/WI.  Returns the mask of bits software is allowed to set.
+ */
+static uint32_t mpam_fracwd_mask(uint32_t wd)
+{
+    if (wd >= 16) {
+        return 0xffff;
+    }
+    return (uint32_t)MAKE_64BIT_MASK(16 - wd, wd);
+}
+
 static bool mpam_has_csu_mon(Mpamf *mf)
 {
     return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
@@ -344,6 +357,8 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return 0;
         }
         return mpamf->cpor_idr;
+    case A_MPAMF_MBW_IDR:
+        return mpamf->mbw_idr;
     case A_MPAMF_PARTID_NRW_IDR: {
         return mpamf->partid_nrw_idr;
     }
@@ -368,6 +383,33 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
         return mpamf->mbwumon_idr;
     case A_MPAMCFG_PART_SEL:
         return mpamf->cfg_part_sel;
+    case A_MPAMCFG_MBW_WINWD:
+        /* No accounting window is modelled: reads as zero. */
+        return 0;
+    case A_MPAMCFG_MBW_MIN:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MIN)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBW_MIN with no MBW_MIN support\n");
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_min;
+    case A_MPAMCFG_MBW_MAX:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBW_MAX with no MBW_MAX support\n");
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_max;
+    case A_MPAMCFG_MBW_PROP:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PROP)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBW_PROP with no MBW_PROP support\n");
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_prop;
     case A_MPAMCFG_CPBM0...
         (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
     {
@@ -388,6 +430,28 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
         }
         return mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset];
     }
+    case A_MPAMCFG_MBW_PBM0...
+        (A_MPAMCFG_MBW_PBM0 + (MPAM_MBW_PBM_WORDS - 1) * 4):
+    {
+        uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWPBM_WD);
+        uint32_t array_offset;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBW_PBM with no MBW_PBM support\n");
+            return 0;
+        }
+
+        array_offset = (offset - A_MPAMCFG_MBW_PBM0) / sizeof(uint32_t);
+        if (array_offset * MPAM_PBM_WORD_BITS >= wd) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MBW_PBM%d out of range (BWPBM_WD %u)\n",
+                          array_offset, wd);
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_pbm[array_offset];
+    }
     default:
         qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", offset);
         return 0x0;
@@ -432,6 +496,66 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         mpamf->cfg_part_sel = value & MPAMCFG_PART_SEL_WRITE_MASK;
         return;
     }
+    case A_MPAMCFG_MBW_MIN:
+    {
+        uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWA_WD);
+        uint32_t valid;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MIN)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_MIN when not supported\n");
+            return;
+        }
+        valid = mpam_fracwd_mask(wd);
+        if (value & ~valid) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_MIN Mask=%x Value=%lx\n",
+                          valid, value);
+        }
+        mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_min = value & valid;
+        return;
+    }
+    case A_MPAMCFG_MBW_MAX:
+    {
+        uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWA_WD);
+        uint32_t valid;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_MAX when not supported\n");
+            return;
+        }
+        valid = mpam_fracwd_mask(wd) | R_MPAMCFG_MBW_MAX_HARDLIM_MASK;
+        if (value & ~valid) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_MAX Mask=%x Value=%lx\n",
+                          valid, value);
+        }
+        mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_max = value & valid;
+        return;
+    }
+    case A_MPAMCFG_MBW_PROP:
+    {
+        uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWA_WD);
+        uint32_t valid;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PROP)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_PROP when not supported\n");
+            return;
+        }
+        valid = mpam_fracwd_mask(wd) | R_MPAMCFG_MBW_PROP_EN_MASK;
+        if (value & ~valid) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_PROP Mask=%x Value=%lx\n",
+                          valid, value);
+        }
+        mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_prop = value & valid;
+        return;
+    }
     case A_MPAMCFG_CPBM0...
         (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
     {
@@ -456,6 +580,32 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset] = value & mask;
         return;
     }
+    case A_MPAMCFG_MBW_PBM0...
+        (A_MPAMCFG_MBW_PBM0 + (MPAM_MBW_PBM_WORDS - 1) * 4):
+    {
+        uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWPBM_WD);
+        uint32_t array_offset, bit, mask;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
+            !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to MBW_PBM when not supported\n");
+            return;
+        }
+        array_offset = (offset - A_MPAMCFG_MBW_PBM0) / sizeof(uint32_t);
+        bit = array_offset * MPAM_PBM_WORD_BITS;
+
+        if (bit >= wd) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: MBW_PBM%d out of range (BWPBM_WD %u)\n",
+                          array_offset, wd);
+            return;
+        }
+        mask = (uint32_t)MAKE_64BIT_MASK(0, wd - bit);
+        mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_pbm[array_offset] =
+            value & mask;
+        return;
+    }
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
@@ -596,6 +746,22 @@ static void mpam_msc_mem_realize(DeviceState *dev, Error **errp)
     }
 
     mpamf_init_common(s, true);
+
+    for (int i = 0; i < s->num_ris; i++) {
+        Mpamf *mpamf = &s->mpamf[i];
+
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_MBW_PART, 1);
+
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWA_WD, 16);
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MIN, 1);
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX, 1);
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM, 1);
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PROP, 1);
+
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, WINDWR, 0);
+        mpamf->mbw_idr = FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR,
+                                    BWPBM_WD, MPAM_MBW_PART);
+    }
     mpam_msc_state_init(s);
 }
 
-- 
2.34.1


