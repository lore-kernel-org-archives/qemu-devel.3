Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A2D606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k9sOcy/R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSp-0007u4-DO; Wed, 16 Dec 2026 02:30:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS7-00071Q-RO; Wed, 16 Dec 2026 02:29:31 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS1-0003RE-Ir; Wed, 16 Dec 2026 02:29:31 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=SZ8Vw5gJM6kRXpwEVZgkGg2J5myVxK5+7ak+YHiX6mU=;
 b=k9sOcy/Redwrcc0aN7KZXr4SefFuUWQK05GjAMVGV680Nrs5PidOtatCO5+ivmMcROHx3fl+F
 E3DcoAajrxBZ8xfSxS49+FNsHDcKeyk/dw4aZaG8Flfb+E9JVwJfYoV6WhQeyNORh3wgPZm/r5k
 Ar34mCcCijSuAIBM0Yv2ILE=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jq59936DMzpStr;
 Wed, 16 Dec 2026 15:27:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 0C13440577;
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
Subject: [PATCH v3 17/31] hw/arm/mpam: Add error MSI register storage
Date: Wed, 16 Dec 2026 15:29:03 +0800
Message-ID: <20261216072917.1129052-18-ruanjinjie@huawei.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Add read handling for the error MSI configuration block as plain
per-RIS storage.  Error recording semantics, the ECR/ESR registers
and the interrupt outputs arrive with the error reporting patches.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC; drop his Reviewed-by accordingly.
---
 hw/arm/mpam.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 4e62aa3e02..2b338e5f35 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -408,6 +408,34 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return 0;
         }
         return mpamf->mbwumon_idr;
+    case A_MPAMF_ERR_MSI_MPAM:
+    case A_MPAMF_ERR_MSI_ADDR_L:
+    case A_MPAMF_ERR_MSI_ADDR_H:
+    case A_MPAMF_ERR_MSI_DATA:
+    case A_MPAMF_ERR_MSI_ATTR:
+        /*
+         * HAS_ERR_MSI is never advertised in this model (the error
+         * interrupt is a wired SPI): the MSI registers are reserved
+         * locations and RAZ/WI.
+         */
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ERR_MSI)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected read of error MSI registers\n");
+            return 0;
+        }
+        switch (offset) {
+        case A_MPAMF_ERR_MSI_MPAM:
+            return mpamf->err_msi_mpam;
+        case A_MPAMF_ERR_MSI_ADDR_L:
+            return mpamf->err_msi_addr_l;
+        case A_MPAMF_ERR_MSI_ADDR_H:
+            return mpamf->err_msi_addr_h;
+        case A_MPAMF_ERR_MSI_DATA:
+            return mpamf->err_msi_data;
+        case A_MPAMF_ERR_MSI_ATTR:
+            return mpamf->err_msi_attr;
+        }
+        g_assert_not_reached();
     case A_MPAMCFG_PART_SEL:
         return mpamf->cfg_part_sel;
     case A_MPAMCFG_CMAX:
-- 
2.34.1


