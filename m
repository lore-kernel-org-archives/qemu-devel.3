Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F435606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Gm4OU4Cz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamMb-0000E7-SF; Mon, 07 Dec 2026 22:59:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLV-000837-1D; Mon, 07 Dec 2026 22:58:29 -0500
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLQ-0002CM-Ib; Mon, 07 Dec 2026 22:58:28 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=CPjz8GZOrgOAWVgi3huyplqqB0ZQZg5BCxh/2k1ORKs=;
 b=Gm4OU4CzMXfOSTRyMhTKNGNNODeEJOdbKivJ2LXmR5vB1Gkj3php0nOlkYm5prauTecfRtbZk
 J6Yk37luItv0m1YkG3TIF0TGgpG8EjLxOYXSRpyyFBhiG6qc9uzithwKbGNnKxm4U3MH5kGZKsk
 eNclo+HFlNDlGhtCINp1MMw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jk4sV6Lr8zmV7g;
 Tue,  8 Dec 2026 11:56:46 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 0B97B40572;
 Tue,  8 Dec 2026 11:58:21 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:58:20 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
Subject: [PATCH v2 24/29] hw/arm/mpam: Implement CMIN/CASSOC storage
Date: Tue, 8 Dec 2026 11:58:08 +0800
Message-ID: <20261208035813.3983305-25-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.223;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout08.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Add MPAMCFG_CMIN and MPAMCFG_CASSOC storage and read/write handling
per internal PARTID, and advertise HAS_CMIN and HAS_CASSOC (with
CASSOC_WD) now that the registers exist.  CMIN uses the CMAX width
(IHI 0099 5.2.4), so both controls encode the same fraction format.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 hw/arm/mpam.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index a2db0f9a1d..15475bea7b 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -285,6 +285,8 @@ typedef struct MpamfPerNrwId {
     uint32_t cfg_mbw_pbm[MPAM_MBW_PBM_WORDS];
     uint32_t cfg_pri;
     uint32_t cfg_cmax;
+    uint32_t cfg_cmin;
+    uint32_t cfg_cassoc;
     uint32_t cfg_mbw_min;
     uint32_t cfg_mbw_max;
     uint32_t cfg_mbw_prop;
@@ -809,6 +811,22 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
             return 0;
         }
         return mpamf->per_nrw_id[nrw_part_sel].cfg_cmax;
+    case A_MPAMCFG_CMIN:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
+            !FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, HAS_CMIN)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CMIN with no CMIN support\n");
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_cmin;
+    case A_MPAMCFG_CASSOC:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
+            !FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, HAS_CASSOC)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CASSOC with no CASSOC support\n");
+            return 0;
+        }
+        return mpamf->per_nrw_id[nrw_part_sel].cfg_cassoc;
     case A_MPAMCFG_MBW_WINWD:
         /* No accounting window is modelled: reads as zero. */
         return 0;
@@ -978,6 +996,47 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
         mpamf->per_nrw_id[nrw_part_sel].cfg_cmax = value & valid;
         return;
     }
+    case A_MPAMCFG_CMIN:
+    {
+        uint32_t wd, valid;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
+            !FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, HAS_CMIN)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CMIN when not supported\n");
+            return;
+        }
+        /* CMIN uses the same implemented width as CMAX (IHI 0099 5.2.4). */
+        wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CMAX_WD);
+        valid = mpam_fracwd_mask(wd);
+        if (value & ~valid) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CMIN Mask=%x Value=%lx\n",
+                          valid, value);
+        }
+        mpamf->per_nrw_id[nrw_part_sel].cfg_cmin = value & valid;
+        return;
+    }
+    case A_MPAMCFG_CASSOC:
+    {
+        uint32_t wd, valid;
+
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
+            !FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, HAS_CASSOC)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CASSOC when not supported\n");
+            return;
+        }
+        wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CASSOC_WD);
+        valid = mpam_fracwd_mask(wd);
+        if (value & ~valid) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CASSOC Mask=%x Value=%lx\n",
+                          valid, value);
+        }
+        mpamf->per_nrw_id[nrw_part_sel].cfg_cassoc = value & valid;
+        return;
+    }
     case A_MPAMCFG_MBW_MIN:
     {
         uint32_t wd = FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, BWA_WD);
@@ -1253,7 +1312,10 @@ static void mpam_msc_state_init(MPAMMSCState *s)
          */
         uint32_t cmax_wd = FIELD_EX32(mpamf->ccap_idr,
                                       MPAMF_CCAP_IDR, CMAX_WD);
+        uint32_t cassoc_wd = FIELD_EX32(mpamf->ccap_idr,
+                                        MPAMF_CCAP_IDR, CASSOC_WD);
         uint32_t cmax_mask = cmax_wd ? mpam_fracwd_mask(cmax_wd) : 0;
+        uint32_t cassoc_mask = cassoc_wd ? mpam_fracwd_mask(cassoc_wd) : 0;
 
         for (int p = 0; p < s->num_int_partid; p++) {
             MpamfPerNrwId *cfg = &mpamf->per_nrw_id[p];
@@ -1265,6 +1327,7 @@ static void mpam_msc_state_init(MPAMMSCState *s)
              */
             cfg->cfg_cpbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_CACHE_PART);
             cfg->cfg_cmax = cmax_mask;
+            cfg->cfg_cassoc = cassoc_mask;
             cfg->cfg_mbw_pbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_MBW_PART);
             /* MAX/MIN are full bandwidth; HARDLIM stays 0. */
             cfg->cfg_mbw_max = R_MPAMCFG_MBW_MAX_MAX_MASK;
@@ -1460,6 +1523,12 @@ static void mpam_msc_cache_realize(DeviceState *dev, Error **errp)
                                      HAS_CMAX_SOFTLIM, 1);
         mpamf->ccap_idr = FIELD_DP32(mpamf->ccap_idr, MPAMF_CCAP_IDR,
                                      NO_CMAX, 0);
+        mpamf->ccap_idr = FIELD_DP32(mpamf->ccap_idr, MPAMF_CCAP_IDR,
+                                     HAS_CMIN, 1);
+        mpamf->ccap_idr = FIELD_DP32(mpamf->ccap_idr, MPAMF_CCAP_IDR,
+                                     HAS_CASSOC, 1);
+        mpamf->ccap_idr = FIELD_DP32(mpamf->ccap_idr, MPAMF_CCAP_IDR,
+                                     CASSOC_WD, 4);
         mpamf->ccap_idr = FIELD_DP32(mpamf->ccap_idr, MPAMF_CCAP_IDR,
                                      CMAX_WD, 4);
     }
-- 
2.34.1


