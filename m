Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2705F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yrAmCK4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSO-0007FV-6t; Wed, 16 Dec 2026 02:29:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS6-0006zE-9W; Wed, 16 Dec 2026 02:29:30 -0500
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002jt-3U; Wed, 16 Dec 2026 02:29:29 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=zZsKosZG4QY1xpPtxQ8KPrj7zKZSXuoUtWTbQKkH7zI=;
 b=yrAmCK4A8qBwMdAyLQzuNJ+bNI9i5M+tJjItVuxsmTiYqChhxg4gRQ4iLAK1/rYZsAvRIqheQ
 4RGr0LY4wLb+jHTj4gfhn7dxviKaI/1whKyW7VWNrWs1LdF5xBsKPbM+NVrtCu0ZACo0VFteBtM
 Q6QaKY78ZcHDHTztLcSsyjg=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jq58z6TbMzcb4l;
 Wed, 16 Dec 2026 15:27:31 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id EF32D4057B;
 Wed, 16 Dec 2026 15:29:15 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:15 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 07/31] hw/arm/mpam: Add MPAM MSC register map
Date: Wed, 16 Dec 2026 15:28:53 +0800
Message-ID: <20261216072917.1129052-8-ruanjinjie@huawei.com>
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
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UPPERCASE_50_75=0.008 autolearn=ham autolearn_force=no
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Declare the register layout of an MPAM 1.1 Memory System Component
(IHI 0099 sections 4-6) with registerfields macros: the offsets, the
field positions and the write masks for the fields software may
program.  These are declarations only; the behaviour arrives with the
patches that implement each register group.

Link: https://patchew.org/QEMU/20230808115713.2613-1-Jonathan.Cameron@huawei.com/
Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v3:
- Copyright (c) 2023-2026 Huawei (Jonathan).
v2:
- Match the IHI 0099 register names, field names and addresses.
---
 hw/arm/Kconfig        |   4 +
 hw/arm/meson.build    |   1 +
 hw/arm/mpam.c         | 214 ++++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/mpam.h |  23 +++++
 4 files changed, 242 insertions(+)
 create mode 100644 hw/arm/mpam.c
 create mode 100644 include/hw/arm/mpam.h

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..b97cdde4f3 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -37,6 +37,7 @@ config ARM_VIRT
     select ACPI_CXL
     select ACPI_HMAT
     select WDT_SBSA
+    select MPAM
 
 config CUBIEBOARD
     bool
@@ -685,6 +686,9 @@ config ARM_SMMUV3
     select ARM_SMMUV3_ACCEL if IOMMUFD
     imply TEGRA241_CMDQV
 
+config MPAM
+    bool
+
 config FSL_IMX6UL
     bool
     default y
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index f3c1b0e00f..816786b916 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -108,6 +108,7 @@ arm_common_ss.add(when: 'CONFIG_RASPI', if_true: files(
     'bcm2838_peripherals.c',
     'bcm2838_pcie.c'))
 arm_common_ss.add(when: 'CONFIG_STRONGARM', if_true: files('strongarm.c'))
+arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c'))
 arm_common_ss.add(when: 'CONFIG_SX1', if_true: files('omap_sx1.c'))
 arm_common_ss.add(when: 'CONFIG_VERSATILE', if_true: files('versatilepb.c'))
 arm_common_ss.add(when: 'CONFIG_VEXPRESS', if_true: files('vexpress.c'))
diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
new file mode 100644
index 0000000000..fcf492cd8d
--- /dev/null
+++ b/hw/arm/mpam.c
@@ -0,0 +1,214 @@
+/*
+ * MPAM emulation
+ *
+ * Copyright (c) 2023-2026 Huawei
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/log.h"
+#include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/registerfields.h"
+#include "hw/core/sysbus.h"
+#include "qom/object.h"
+#include "hw/arm/mpam.h"
+
+REG64(MPAMF_IDR, 0)
+    FIELD(MPAMF_IDR, PARTID_MAX, 0, 16)
+    FIELD(MPAMF_IDR, PMG_MAX, 16, 8)
+    FIELD(MPAMF_IDR, HAS_CCAP_PART, 24, 1)
+    FIELD(MPAMF_IDR, HAS_CPOR_PART, 25, 1)
+    FIELD(MPAMF_IDR, HAS_MBW_PART, 26, 1)
+    FIELD(MPAMF_IDR, HAS_PRI_PART, 27, 1)
+    FIELD(MPAMF_IDR, EXT, 28, 1)
+    FIELD(MPAMF_IDR, HAS_IMPL_IDR, 29, 1)
+    FIELD(MPAMF_IDR, HAS_MSMON, 30, 1)
+    FIELD(MPAMF_IDR, HAS_PARTID_NRW, 31, 1)
+    FIELD(MPAMF_IDR, HAS_RIS, 32, 1)
+    FIELD(MPAMF_IDR, NO_IMPL_PART, 36, 1)
+    FIELD(MPAMF_IDR, NO_IMPL_MSMON, 37, 1)
+    FIELD(MPAMF_IDR, HAS_EXTD_ESR, 38, 1)
+    FIELD(MPAMF_IDR, HAS_ESR, 39, 1)
+    FIELD(MPAMF_IDR, HAS_ERR_MSI, 40, 1)
+    FIELD(MPAMF_IDR, SP4, 41, 1)
+    FIELD(MPAMF_IDR, HAS_ENDIS, 42, 1)
+    FIELD(MPAMF_IDR, HAS_NFU, 43, 1)
+    FIELD(MPAMF_IDR, RIS_MAX, 56, 4)
+
+REG32(MPAMF_IIDR, 0x0018)
+    FIELD(MPAMF_IIDR, IMPLEMENTER, 0, 12)
+    FIELD(MPAMF_IIDR, REVISION, 12, 4)
+    FIELD(MPAMF_IIDR, VARIANT, 16, 4)
+    FIELD(MPAMF_IIDR, PRODUCT_ID, 20, 12)
+
+REG32(MPAMF_AIDR, 0x0020)
+    FIELD(MPAMF_AIDR, ARCH_MINOR_REV, 0, 4)
+    FIELD(MPAMF_AIDR, ARCH_MAJOR_REV, 4, 4)
+
+REG32(MPAMF_CPOR_IDR, 0x0030)
+    FIELD(MPAMF_CPOR_IDR, CPBM_WD, 0, 16)
+
+REG32(MPAMF_CCAP_IDR, 0x0038)
+    FIELD(MPAMF_CCAP_IDR, CMAX_WD, 0, 6)
+    FIELD(MPAMF_CCAP_IDR, CASSOC_WD, 8, 5)
+    FIELD(MPAMF_CCAP_IDR, HAS_CASSOC, 28, 1)
+    FIELD(MPAMF_CCAP_IDR, HAS_CMIN, 29, 1)
+    FIELD(MPAMF_CCAP_IDR, NO_CMAX, 30, 1)
+    FIELD(MPAMF_CCAP_IDR, HAS_CMAX_SOFTLIM, 31, 1)
+
+REG32(MPAMF_MBW_IDR, 0x0040)
+    FIELD(MPAMF_MBW_IDR, BWA_WD, 0, 6)
+    FIELD(MPAMF_MBW_IDR, HAS_MIN, 10, 1)
+    FIELD(MPAMF_MBW_IDR, HAS_MAX, 11, 1)
+    FIELD(MPAMF_MBW_IDR, HAS_PBM, 12, 1)
+    FIELD(MPAMF_MBW_IDR, HAS_PROP, 13, 1)
+    FIELD(MPAMF_MBW_IDR, WINDWR, 14, 1)
+    FIELD(MPAMF_MBW_IDR, BWPBM_WD, 16, 13)
+
+REG32(MPAMF_PRI_IDR, 0x0048)
+    FIELD(MPAMF_PRI_IDR, HAS_INTPRI, 0, 1)
+    FIELD(MPAMF_PRI_IDR, INTPRI_0_IS_LOW, 1, 1)
+    FIELD(MPAMF_PRI_IDR, INTPRI_WD, 4, 6)
+    FIELD(MPAMF_PRI_IDR, HAS_DSPRI, 16, 1)
+    FIELD(MPAMF_PRI_IDR, DSPRI_0_IS_LOW, 17, 1)
+    FIELD(MPAMF_PRI_IDR, DSPRI_WD, 20, 6)
+
+REG32(MPAMF_PARTID_NRW_IDR, 0x0050)
+    FIELD(MPAMF_PARTID_NRW_IDR, INTPARTID_MAX, 0, 16)
+
+REG32(MPAMF_MSMON_IDR, 0x0080)
+    FIELD(MPAMF_MSMON_IDR, MSMON_CSU, 16, 1)
+    FIELD(MPAMF_MSMON_IDR, MSMON_MBWU, 17, 1)
+    FIELD(MPAMF_MSMON_IDR, HAS_OFLOW_SR, 28, 1)
+    FIELD(MPAMF_MSMON_IDR, HAS_OFLW_MSI, 29, 1)
+    FIELD(MPAMF_MSMON_IDR, NO_HW_OFLW_INTR, 30, 1)
+    FIELD(MPAMF_MSMON_IDR, HAS_LOCAL_CAPT_EVNT, 31, 1)
+
+REG32(MPAMF_CSUMON_IDR, 0x0088)
+    FIELD(MPAMF_CSUMON_IDR, NUM_MON, 0, 16)
+    FIELD(MPAMF_CSUMON_IDR, HAS_OFLOW_CAPT, 24, 1)
+    FIELD(MPAMF_CSUMON_IDR, HAS_CEVNT_OFLW, 25, 1)
+    FIELD(MPAMF_CSUMON_IDR, HAS_OFSR, 26, 1)
+    FIELD(MPAMF_CSUMON_IDR, HAS_OFLOW_LNKG, 27, 1)
+    FIELD(MPAMF_CSUMON_IDR, HAS_XCL, 29, 1)
+    FIELD(MPAMF_CSUMON_IDR, CSU_RO, 30, 1)
+    FIELD(MPAMF_CSUMON_IDR, HAS_CAPTURE, 31, 1)
+
+REG32(MPAMF_MBWUMON_IDR, 0x0090)
+    FIELD(MPAMF_MBWUMON_IDR, NUM_MON, 0, 16)
+    FIELD(MPAMF_MBWUMON_IDR, SCALE, 16, 5)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_OFLOW_CAPT, 24, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_CEVNT_OFLW, 25, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_OFSR, 26, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_OFLOW_LNKG, 27, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_RWBW, 28, 1)
+    FIELD(MPAMF_MBWUMON_IDR, LWD, 29, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_LONG, 30, 1)
+    FIELD(MPAMF_MBWUMON_IDR, HAS_CAPTURE, 31, 1)
+
+REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
+REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
+REG32(MPAMF_ERR_MSI_ADDR_H, 0x00e4)
+REG32(MPAMF_ERR_MSI_DATA, 0x00e8)
+REG32(MPAMF_ERR_MSI_ATTR, 0x00ec)
+
+REG32(MPAMF_ECR, 0x00f0)
+    FIELD(MPAMF_ECR, INTEN, 0, 1)
+#define MPAMF_ECR_WRITE_MASK ( \
+    R_MPAMF_ECR_INTEN_MASK)
+
+REG64(MPAMF_ESR, 0x00f8)
+    FIELD(MPAMF_ESR, PARTID_MON, 0, 16)
+    FIELD(MPAMF_ESR, PMG, 16, 8)
+    FIELD(MPAMF_ESR, ERRCODE, 24, 4)
+    FIELD(MPAMF_ESR, OVRWR, 31, 1)
+    FIELD(MPAMF_ESR, RIS, 32, 4)
+
+REG32(MPAMCFG_PART_SEL, 0x0100)
+    FIELD(MPAMCFG_PART_SEL, PARTID_SEL, 0, 16)
+    FIELD(MPAMCFG_PART_SEL, INTERNAL, 16, 1)
+    FIELD(MPAMCFG_PART_SEL, RIS, 24, 4)
+#define MPAMCFG_PART_SEL_WRITE_MASK ( \
+    R_MPAMCFG_PART_SEL_PARTID_SEL_MASK | \
+    R_MPAMCFG_PART_SEL_INTERNAL_MASK | \
+    R_MPAMCFG_PART_SEL_RIS_MASK)
+
+REG32(MPAMCFG_CMAX, 0x0108)
+    FIELD(MPAMCFG_CMAX, CMAX, 0, 16)
+    FIELD(MPAMCFG_CMAX, SOFTLIM, 31, 1)
+#define MPAMCFG_CMAX_WRITE_MASK ( \
+    R_MPAMCFG_CMAX_CMAX_MASK | \
+    R_MPAMCFG_CMAX_SOFTLIM_MASK)
+
+REG32(MPAMCFG_CMIN, 0x0110)
+    FIELD(MPAMCFG_CMIN, CMIN, 0, 16)
+#define MPAMCFG_CMIN_WRITE_MASK ( \
+    R_MPAMCFG_CMIN_CMIN_MASK)
+
+REG32(MPAMCFG_CASSOC, 0x0118)
+    FIELD(MPAMCFG_CASSOC, CASSOC, 0, 16)
+#define MPAMCFG_CASSOC_WRITE_MASK ( \
+    R_MPAMCFG_CASSOC_CASSOC_MASK)
+
+REG32(MPAMCFG_MBW_MIN, 0x0200)
+    FIELD(MPAMCFG_MBW_MIN, MIN, 0, 16)
+#define MPAMCFG_MBW_MIN_WRITE_MASK ( \
+    R_MPAMCFG_MBW_MIN_MIN_MASK)
+
+REG32(MPAMCFG_MBW_MAX, 0x0208)
+    FIELD(MPAMCFG_MBW_MAX, MAX, 0, 16)
+    FIELD(MPAMCFG_MBW_MAX, HARDLIM, 31, 1)
+#define MPAMCFG_MBW_MAX_WRITE_MASK ( \
+    R_MPAMCFG_MBW_MAX_MAX_MASK | \
+    R_MPAMCFG_MBW_MAX_HARDLIM_MASK)
+
+REG32(MPAMCFG_MBW_WINWD, 0x0220)
+    FIELD(MPAMCFG_MBW_WINWD, US_FRAC, 0, 8)
+    FIELD(MPAMCFG_MBW_WINWD, US_INT, 8, 16)
+#define MPAMCFG_MBW_WINWD_WRITE_MASK ( \
+    R_MPAMCFG_MBW_WINWD_US_FRAC_MASK | \
+    R_MPAMCFG_MBW_WINWD_US_INT_MASK)
+
+/*
+ * MPAMCFG_EN / MPAMCFG_DIS / MPAMCFG_EN_FLAGS (0x300-0x320) are not
+ * implemented: MPAMF_IDR.HAS_ENDIS is never advertised (IHI 0099 9.5),
+ * so accesses fall through to the default RAZ/WI handler.
+ */
+
+REG32(MPAMCFG_PRI, 0x0400)
+    FIELD(MPAMCFG_PRI, INTPRI, 0, 16)
+    FIELD(MPAMCFG_PRI, DSPRI, 16, 16)
+#define MPAMCFG_PRI_WRITE_MASK ( \
+    R_MPAMCFG_PRI_INTPRI_MASK | \
+    R_MPAMCFG_PRI_DSPRI_MASK)
+
+REG32(MPAMCFG_MBW_PROP, 0x0500)
+    FIELD(MPAMCFG_MBW_PROP, STRIDEM1, 0, 16)
+    FIELD(MPAMCFG_MBW_PROP, EN, 31, 1)
+#define MPAMCFG_MBW_PROP_WRITE_MASK ( \
+    R_MPAMCFG_MBW_PROP_STRIDEM1_MASK | \
+    R_MPAMCFG_MBW_PROP_EN_MASK)
+
+REG32(MPAMCFG_INTPARTID, 0x0600)
+    FIELD(MPAMCFG_INTPARTID, INTPARTID, 0, 16)
+    FIELD(MPAMCFG_INTPARTID, INTERNAL, 16, 1)
+#define MPAMCFG_INTPARTID_WRITE_MASK ( \
+    R_MPAMCFG_INTPARTID_INTPARTID_MASK | \
+    R_MPAMCFG_INTPARTID_INTERNAL_MASK)
+
+REG32(MPAMCFG_CPBM0, 0x1000)
+
+REG32(MPAMCFG_MBW_PBM0, 0x2000)
+
+#define TYPE_MPAM_MSC "mpam-msc"
+/*
+ * Max number of portions this model exposes for the cache-portion (CPOR)
+ * bitmap and the memory-bandwidth-portion (MBW_PBM) bitmap.  IHI 0099
+ * dimensions CPBM_WD/BWPBM_WD by these widths (see MPAMF_CPOR/MBW_IDR).
+ */
+#define MPAM_MBW_PART 4
+#define MPAM_CACHE_PART 32
+/* Implementer 0 is reserved for software; product ID 'Q'. */
+#define MPAM_IIDR_IMPLEMENTER 0
diff --git a/include/hw/arm/mpam.h b/include/hw/arm/mpam.h
new file mode 100644
index 0000000000..815c038674
--- /dev/null
+++ b/include/hw/arm/mpam.h
@@ -0,0 +1,23 @@
+/*
+ * MPAM emulation
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#ifndef _MPAM_H_
+#define _MPAM_H_
+
+#include "qom/object.h"
+
+#define TYPE_MPAM_MSC_MEM "mpam-msc-mem"
+#define TYPE_MPAM_MSC_CACHE "mpam-msc-cache"
+
+/*
+ * MMIO window of one MSC: IHI 0099 places the register block in a 16 KiB
+ * region (0x4000).
+ */
+#define MPAM_SIZE 0x4000
+#define MPAM_MSC_SLOTS 256
+/* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits. */
+#define MPAM_MSC_MAX_NUM_RIS 16
+
+#endif /* _MPAM_H_ */
-- 
2.34.1


