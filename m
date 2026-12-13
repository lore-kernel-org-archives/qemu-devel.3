Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9B8606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nAjDKeNd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xckj5-0002pj-Ff; Sun, 13 Dec 2026 09:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckj2-0002pD-ID
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:56 -0500
Received: from mgamail.intel.com ([192.198.163.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckj0-000138-QO
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797172734; x=1828708734;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9xhv0f3HB+nXkO+hLWiMcDtA1BLHfRkZREimIlztwaM=;
 b=nAjDKeNdfBC0OJfrJizyBUX5jcRwmvjTaVR5/IAB9NSWkziHweL98tzg
 jIRuWwp8NGSQ0+RmY1Lso/It4sUPFYNHzwVukaPqc82TCKEK5KXJfgGrY
 JJpwMp+CQpjNUja80uE/4NmDqzRLO6bWSgAayxIvUjpDMUxqw7YZUEo5c
 oT5SREfBAaHBuCPVhz+DfaRb9ez7DEEEoW/ic5gdMxYM6pPHZrCWWBWWO
 ZsJgBaAXv2Gbu1DZBBmKX6AIjn14x0b0JyKDNM294EKou3bHA+NciY1AO
 XOfj3vjHr3EFjd4gDd2/sbmqrnvt9TQWuLC5ulB46BuuJ66ifrR3TUCrZ g==;
X-CSE-ConnectionGUID: mICDBz+mRayAYvffqiDHmw==
X-CSE-MsgGUID: VIYRZcGVRgu/DXQ+hKPfqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6083254"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6083254"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 06:38:47 -0800
X-CSE-ConnectionGUID: RuqYn5mQTzGCg3qxLDczuw==
X-CSE-MsgGUID: 2pQZOSDWTAO0fdmPZjebHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16334255"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 06:38:48 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Date: Sun, 13 Dec 2026 07:36:39 -0700
Message-ID: <20261213143639.60795-3-yi.l.liu@intel.com>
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

vtd_get_iova_agaw() is used by First-Stage translation, but it only
handles Second-Stage and legacy mode so far. Add the First-Stage case,
where the effective address width is derived from FSPM (4-level vs.
5-level paging) instead of the PASID entry's AW field.

Fixes: 305e469b7188 ("intel_iommu: Check if the input address is canonical")
Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index df2fd6ff0d..55f9f819f6 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -1028,6 +1028,15 @@ static uint32_t vtd_get_iova_agaw(IntelIOMMUState *s,
 
     if (s->root_scalable) {
         vtd_ce_get_pasid_entry(s, ce, &pe, pasid);
+        if (s->fsts) {
+            /*
+             * Per VT-d spec, the AW field of the PASID entry is not
+             * used by hardware for first-stage-only translation; the
+             * address width is instead determined by FSPM (4-level vs
+             * 5-level paging).
+             */
+            return vtd_pe_get_fs_aw(&pe);
+        }
         return 30 + ((pe.val[0] >> 2) & VTD_SM_PASID_ENTRY_AW) * 9;
     }
 
-- 
2.43.0


