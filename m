Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3D6606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Urv/Fc+6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnHS-0006Yt-UE; Wed, 16 Dec 2026 06:34:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHQ-0006YF-Hg
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:44 -0500
Received: from mgamail.intel.com ([198.175.65.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHO-0002Ur-TG
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420883; x=1828956883;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TaNFFbyrMH3yEqnLFL/jkNYECoIwbJkx0nBLVzP7foE=;
 b=Urv/Fc+68Bx42O++Cuy5H3BV2MuFj0vG4PzzzFqgHcKHd3gmJB8DI4va
 wA8oCgMmpVBj+Yfd9szp8/DBexc0kPn869AZeVelDVgxZejdIJjV8Z6qx
 HyfVf4pjkAkgWL0CZpCC7Qqwhn9Hcp/7tUUeFxTVpnhugvwmqG4mUo+Hh
 E2cxPd8xWtYg56bpYYKR8Y5ZW1ohEvpue9gQIX3BhZsNUv9hxudsvItIK
 Bmc50Te51Po44k7II1NNbmr/ZC+rpU+V7gRpXrC1NnLZkL2nZIvrgnm5g
 WD3klzMkFazhAQu+1qbDQI+KjJYdjAh6G6NQ5MTCEV582HuT7RfXhjb7Q g==;
X-CSE-ConnectionGUID: Dpw1XRSqSg+0zZhePl8Bhg==
X-CSE-MsgGUID: SyLn/GXnS1+bvyIobQqDNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397213"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6397213"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:34:36 -0800
X-CSE-ConnectionGUID: 2M03HVGeRBqA47yzM22x+g==
X-CSE-MsgGUID: Fkb+fFdBRJewiskN4nkznw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17268588"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 03:34:36 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [RFC 4/4] intel_iommu: Sanitize the inv_desc type according to
 translation table mode
Date: Wed, 16 Dec 2026 04:32:33 -0700
Message-ID: <20261216113233.106931-5-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216113233.106931-1-yi.l.liu@intel.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=198.175.65.11; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per VT-d spec Table 26 "List of Valid Descriptor Types for Each Mode"
(Section 6.5.2.11), only a subset of invalidation descriptor types is
valid depending on the Translation Table Mode (RTADDR_REG.TTM). Add a
sanity check as follows; if violated, IQE is reported to the guest.

   - legacy mode (TTM=00b): types 0x1..0x5 are valid, they are cc_inv_dsc,
     iotlb_inv_dsc, dev_tlb_inv_dsc, iec_inv_dsc and inv_wait_dsc.
   - scalable mode (TTM=01b): types 0x1..0x9 are valid, they are the
     descriptors valid for legacy mode plus pc_inv_dsc, p_iotlb_inv_dsc,
     p_dev_tlb_inv_dsc and pgrp_resp_dsc. The HPT Cache Invalidate
     Descriptor (0xA) is not implemented yet, so it is treated as
     invalid for now.

With this change, the default branch of the "switch (desc_type)" in
vtd_process_inv_desc() becomes unreachable for any type admitted by
this check today. It is intentionally kept as a guard against future
programming mistakes, e.g. extending the valid range above without
adding a matching case.

Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index ff90cab923..748f6c6ef9 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -3444,6 +3444,27 @@ done:
     return true;
 }
 
+/*
+ * Per VT-d spec Table 26 "List of Valid Descriptor Types for Each
+ * Mode" (Section 6.5.2.11), only a subset of invalidation descriptor
+ * types is valid depending on the Translation Table Mode
+ * (RTADDR_REG.TTM):
+ *
+ *   - legacy mode (TTM=00b): types 0x1..0x5 are valid, i.e.
+ *     cc_inv_dsc, iotlb_inv_dsc, dev_tlb_inv_dsc, iec_inv_dsc and
+ *     inv_wait_dsc.
+ *   - scalable mode (TTM=01b): types 0x1..0x9 are valid, the HPT Cache
+ *     Invalidate Descriptor (0xA) is not supported yet.
+ */
+static bool vtd_inv_desc_type_valid(IntelIOMMUState *s, uint8_t desc_type)
+{
+    if (s->root_scalable) {
+        return desc_type >= VTD_INV_DESC_CC && desc_type <= VTD_INV_DESC_PGRESP;
+    }
+
+    return desc_type >= VTD_INV_DESC_CC && desc_type <= VTD_INV_DESC_WAIT;
+}
+
 static bool vtd_process_inv_desc(IntelIOMMUState *s)
 {
     VTDInvDesc inv_desc;
@@ -3456,6 +3477,14 @@ static bool vtd_process_inv_desc(IntelIOMMUState *s)
 
     desc_type = VTD_INV_DESC_TYPE(inv_desc.lo);
 
+    if (!vtd_inv_desc_type_valid(s, desc_type)) {
+        error_report_once("%s: invalid inv desc: hi=%"PRIx64", lo=%"PRIx64
+                          " (type 0x%x not valid in %s mode)", __func__,
+                          inv_desc.hi, inv_desc.lo, desc_type,
+                          s->root_scalable ? "scalable" : "legacy");
+        return false;
+    }
+
     switch (desc_type) {
     case VTD_INV_DESC_CC:
         trace_vtd_inv_desc("context-cache", inv_desc.hi, inv_desc.lo);
-- 
2.43.0


