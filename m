Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54585606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VH57UzuC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnqp-0004be-Gx; Wed, 16 Dec 2026 07:11:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnql-0004bR-Tw
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:16 -0500
Received: from mgamail.intel.com ([192.198.163.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnqj-0004Uc-UN
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797423074; x=1828959074;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xzmjOIctQLLaxtW5SnBNzL8tLw8NLfla2R533spPp3Y=;
 b=VH57UzuCyPv/4BCAdWBLVRRUZ2+sBEzZNIObJxrWXAb1cBAAGylqlJy3
 DeRQ31u12IVz8hRFcGqeQCBd99Oj3rYZZlWI6yfA2aciseqXk7RUVYJgy
 bXz/1lB6vIBCvu8RsJEXExxrKYafLDIYGtk+bVs+n1Wj9wBRyYi6zK/oy
 4SUEDS3J+gwGpTKdsEvx6qDkL3m5l5sm7mv7PYSDthOF7cRv13Xm6myhg
 OIvZRYvQh15Zy69jkWM2EPhrT0llFnDu06UYdEMQRSvqOP/DBovJ/xIAO
 slsoL2rtd1egbYWK1frtb/yRuhzayXEj96REmT1aN2s/lvfOYEugN0QOO w==;
X-CSE-ConnectionGUID: zIFAzM+HTDq0Rzm5p8wShg==
X-CSE-MsgGUID: sY+BWYdbQoWUR8STpFCZcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6432458"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6432458"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:09:11 -0800
X-CSE-ConnectionGUID: cCzVIK5hQO28RjiInlRQgQ==
X-CSE-MsgGUID: tOhW1nQAQLC82lVgURX+yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18948992"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 04:09:11 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH v2 1/2] intel_iommu: Treat the PS bit of PDP level as reserved
 if no FS1GP support
Date: Wed, 16 Dec 2026 05:07:11 -0700
Message-ID: <20261216120712.124423-2-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216120712.124423-1-yi.l.liu@intel.com>
References: <20261216120712.124423-1-yi.l.liu@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=192.198.163.11; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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

Per the VT-d spec, the PS bit of a PDP-level First-Stage (FS) paging
entry is Reserved (must be 0) when the implementation does not support
First-Stage 1-GByte pages (FS1GP).

s->fs1gp already controls whether VTD_CAP_FS1GP is advertised in the
capability register, but vtd_fspte_nonzero_rsvd() never checked it: a
guest could set the PS bit at the PDP level and use a 1-GByte page
even with fs1gp=off. Treat this as a reserved-bit violation. Make
the VTD_FPTE_LPAGE_L3_RSVD_MASK accept the s->fs1gp parameter to opt
in the PS bit in the reserved bit mask for PDPE.

Fixes: d9d32478ed45 ("intel_iommu: Introduce a property to control FS1GP cap bit setting")
Suggested-by: Clement Mathieu--Drif <clement.mathieu--drif@bull.com>
Suggested-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c          | 2 +-
 hw/i386/intel_iommu_internal.h | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index 01befad9a5..d4b6a4de0f 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -5122,7 +5122,7 @@ static void vtd_init(IntelIOMMUState *s)
     vtd_fpte_rsvd[4] = VTD_FPTE_PAGE_L4_RSVD_MASK(s->aw_bits);
 
     vtd_fpte_rsvd_large[2] = VTD_FPTE_LPAGE_L2_RSVD_MASK(s->aw_bits);
-    vtd_fpte_rsvd_large[3] = VTD_FPTE_LPAGE_L3_RSVD_MASK(s->aw_bits);
+    vtd_fpte_rsvd_large[3] = VTD_FPTE_LPAGE_L3_RSVD_MASK(s->aw_bits, s->fs1gp);
 
     if (s->scalable_mode || s->snoop_control) {
         vtd_spte_rsvd[1] &= ~VTD_SPTE_SNP;
diff --git a/hw/i386/intel_iommu_internal.h b/hw/i386/intel_iommu_internal.h
index 4792035668..fe615b4d80 100644
--- a/hw/i386/intel_iommu_internal.h
+++ b/hw/i386/intel_iommu_internal.h
@@ -512,8 +512,9 @@ typedef union VTDPRDesc VTDPRDesc;
 
 #define VTD_FPTE_LPAGE_L2_RSVD_MASK(aw) \
         (0x1fe000ULL | ~(VTD_HAW_MASK(aw) | VTD_FS_UPPER_IGNORED))
-#define VTD_FPTE_LPAGE_L3_RSVD_MASK(aw) \
-        (0x3fffe000ULL | ~(VTD_HAW_MASK(aw) | VTD_FS_UPPER_IGNORED))
+#define VTD_FPTE_LPAGE_L3_RSVD_MASK(aw, fs1gp) \
+        (0x3fffe000ULL | ~(VTD_HAW_MASK(aw) | VTD_FS_UPPER_IGNORED) | \
+         (!(fs1gp) ? VTD_PT_PAGE_SIZE_MASK : 0))
 
 /* Masks for PIOTLB Invalidate Descriptor */
 #define VTD_INV_DESC_PIOTLB_G             (3ULL << 4)
-- 
2.43.0


