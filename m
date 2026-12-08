Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBC2606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hfpW3nkt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamMr-0000o4-Mk; Mon, 07 Dec 2026 22:59:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLR-000816-Ka; Mon, 07 Dec 2026 22:58:26 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLM-0002B0-HZ; Mon, 07 Dec 2026 22:58:25 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=YMag5QZtN+mwC9HBDdf0vvSGvSNz1Xo8y1Wc+ywxiZc=;
 b=hfpW3nktabWXuK635Z/4hb8O/SHsuTcBZwFkM0sjd1hkhOf5JxcgDp6J1FMw4eYcTsyZBgQNy
 FGXAvmvRclx+uwaPRhRy/DC1FU0sNbmHh3tJmFgG+kOn4JEuJRj1eMi+9ien6TvB76w0A3CvQrO
 jHafLeHqi0iKBtkoJzOK7T4=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jk4sY0T7QzKm4h;
 Tue,  8 Dec 2026 11:56:49 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id AB19F405A0;
 Tue,  8 Dec 2026 11:58:17 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:58:17 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
Subject: [PATCH v2 17/29] hw/arm/mpam: Add error MSI register storage
Date: Tue, 8 Dec 2026 11:58:01 +0800
Message-ID: <20261208035813.3983305-18-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC; drop his Reviewed-by accordingly.
---
 hw/arm/mpam.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index cab65506d1..8dfd28c8c6 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -409,6 +409,34 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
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


