Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A513D606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ajkpqfmN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xckj4-0002pd-IV; Sun, 13 Dec 2026 09:38:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckj1-0002oz-Bh
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:55 -0500
Received: from mgamail.intel.com ([192.198.163.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckiz-0000OX-Qg
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797172733; x=1828708733;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FBhPLgJTL06u72PLadh7kswoU5xAvpR9x5QsnUs9JRM=;
 b=ajkpqfmNSkvvXNsaErlOZ8adA7o14rJQJ2xO7TWH1oU2k1+Rvn6rpLMc
 GTDPLJFu/fOktxHIXzjfodRRSSU/gQGN0anRZOGTajPxf0VSfQMQIxbbD
 EKhwIA5C8jplIETJ/38e1q+cDjEU3ME2yZtHduL4D3A3I6AiaJVvdsY5B
 vOszvSvZSyxk8Y3ind6U5AkYeiUwo/+IQhJz3Zz7bmV/Nbt7QrnfLkF5a
 nmDgBxEkGXTNlp9OvsBnKcY/q5CRfyh+TIDpGUKkyUtob1elYSocTsavj
 oGzi9s0nqNJn8MkNOSkyP/X7+e++eXgMGaD/wzR0N1acZtSU1wMh/0ht9 g==;
X-CSE-ConnectionGUID: 7hb5AK7pQuipO7mzcjNuXA==
X-CSE-MsgGUID: KDaH0sbiQT67YQVM5XE4Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6083250"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6083250"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 06:38:46 -0800
X-CSE-ConnectionGUID: MFR8uvvmQXy6nS+wF3JrIg==
X-CSE-MsgGUID: I9/ONUybQnuO+LBa9VQ3IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16334252"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 06:38:47 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH 1/2] intel_iommu: Treat the PS bit of PDP level as reserved if
 no FS1GP support
Date: Sun, 13 Dec 2026 07:36:38 -0700
Message-ID: <20261213143639.60795-2-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213143639.60795-1-yi.l.liu@intel.com>
References: <20261213143639.60795-1-yi.l.liu@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=192.198.163.9; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
even with fs1gp=off. Treat this as a reserved-bit violation.

Fixes: d9d32478ed45 ("intel_iommu: Introduce a property to control FS1GP cap bit setting")
Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index 01befad9a5..df2fd6ff0d 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -1933,7 +1933,8 @@ static bool vtd_try_enable_pt_fast_path(IntelIOMMUState *s,
 static uint64_t vtd_fpte_rsvd[VTD_FPTE_RSVD_LEN];
 static uint64_t vtd_fpte_rsvd_large[VTD_FPTE_RSVD_LEN];
 
-static bool vtd_fspte_nonzero_rsvd(uint64_t fspte, uint32_t level)
+static bool vtd_fspte_nonzero_rsvd(IntelIOMMUState *s, uint64_t fspte,
+                                   uint32_t level)
 {
     uint64_t rsvd_mask;
 
@@ -1950,6 +1951,10 @@ static bool vtd_fspte_nonzero_rsvd(uint64_t fspte, uint32_t level)
 
     if ((level == VTD_PD_LEVEL || level == VTD_PDP_LEVEL) &&
         (fspte & VTD_PT_PAGE_SIZE_MASK)) {
+        if (level == VTD_PDP_LEVEL && !s->fs1gp) {
+            return true;
+        }
+
         /* large page */
         rsvd_mask = vtd_fpte_rsvd_large[level];
     } else {
@@ -2047,7 +2052,7 @@ static int vtd_iova_to_fspte(IntelIOMMUState *s, VTDContextEntry *ce,
         if (is_write && !(fspte & VTD_FS_RW) && iommu_idx != VTD_IDX_ATS) {
             return -VTD_FR_SM_WRITE;
         }
-        if (vtd_fspte_nonzero_rsvd(fspte, *fspte_level)) {
+        if (vtd_fspte_nonzero_rsvd(s, fspte, *fspte_level)) {
             error_report_once("%s: detected fspte reserved non-zero "
                               "iova=0x%" PRIx64 ", level=0x%" PRIx32
                               "fspte=0x%" PRIx64 ", pasid=0x%" PRIX32 ")",
-- 
2.43.0


