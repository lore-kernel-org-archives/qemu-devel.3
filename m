Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC99606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yvFygWXN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjST-0007LW-1V; Wed, 16 Dec 2026 02:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS6-0006zl-Dp; Wed, 16 Dec 2026 02:29:30 -0500
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS0-0003ED-Oz; Wed, 16 Dec 2026 02:29:30 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=oNisV2QDLLBYGOy7j0bHem2CCqCkn75KyIdhSx/Fhgk=;
 b=yvFygWXNDQf536gZLPSCfKGYiRBL++VC9xf7i+vIpgVxx6x+ezG3TMZAbgk5xJsOwSHIXD7G9
 LE+2x3ZxkV8bbVQRnZ+0r3e/IahvmetOuEM37te2ZB/T9cUyzvr4VSydOpUPmEjgkV099jNRdqi
 N4UA1+pH7fgkqxld8LH4mZ0=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jq5975xmhz1cyQh;
 Wed, 16 Dec 2026 15:27:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 88CA940586;
 Wed, 16 Dec 2026 15:29:18 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:17 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 12/31] hw/arm/mpam: Add per-RIS partition config storage
Date: Wed, 16 Dec 2026 15:28:58 +0800
Message-ID: <20261216072917.1129052-13-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.224;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout09.his.huawei.com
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

Add the per-internal-PARTID configuration storage: MpamfPerNrwId
holds every partition's CPBM bitmap, bandwidth, priority and
capacity settings, allocated per RIS at realize together with the
request-to-internal PARTID indirection table.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC.
---
 hw/arm/mpam.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 81a454f5d3..2fa59a209a 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -213,6 +213,22 @@ REG32(MPAMCFG_MBW_PBM0, 0x2000)
 /* Implementer 0 is reserved for software; product ID 'Q'. */
 #define MPAM_IIDR_IMPLEMENTER 0
 
+/* 32-bit words in a partition bitmap of 'bits' bits. */
+#define MPAM_PBM_WORD_BITS 32
+#define MPAM_PBM_WORDS(bits) DIV_ROUND_UP(bits, MPAM_PBM_WORD_BITS)
+#define MPAM_CPBM_WORDS MPAM_PBM_WORDS(MPAM_CACHE_PART)
+#define MPAM_MBW_PBM_WORDS MPAM_PBM_WORDS(MPAM_MBW_PART)
+
+typedef struct MpamfPerNrwId {
+    uint32_t cfg_cpbm[MPAM_CPBM_WORDS];
+    uint32_t cfg_mbw_pbm[MPAM_MBW_PBM_WORDS];
+    uint32_t cfg_pri;
+    uint32_t cfg_cmax;
+    uint32_t cfg_mbw_min;
+    uint32_t cfg_mbw_max;
+    uint32_t cfg_mbw_prop;
+} MpamfPerNrwId;
+
 typedef struct Mpamf {
     uint64_t idr;
     uint32_t iidr;
@@ -231,6 +247,9 @@ typedef struct Mpamf {
     uint32_t err_msi_data;
     uint32_t err_msi_attr;
     uint32_t cfg_part_sel;
+    uint32_t *cfg_intpartid;
+
+    MpamfPerNrwId *per_nrw_id;
 } Mpamf;
 
 typedef struct MPAMMSCState {
@@ -399,6 +418,13 @@ static void mpam_msc_state_init(MPAMMSCState *s)
     s->ris = 0;
     s->part_sel = 0;
     s->internal_part_sel = false;
+
+    for (int i = 0; i < s->num_ris; i++) {
+        Mpamf *mpamf = &s->mpamf[i];
+
+        memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
+        memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
+    }
 }
 
 static void mpam_msc_reset(DeviceState *dev)
@@ -431,6 +457,10 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
         return;
     }
     s->mpamf = g_new0(Mpamf, s->num_ris);
+    for (int i = 0; i < s->num_ris; i++) {
+        s->mpamf[i].per_nrw_id = g_new0(MpamfPerNrwId, s->num_int_partid);
+        s->mpamf[i].cfg_intpartid = g_new0(uint32_t, s->num_partid);
+    }
 
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
                           MPAM_SIZE);
-- 
2.34.1


