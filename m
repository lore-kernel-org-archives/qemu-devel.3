Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27760606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WxDaUJVl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnqt-0004cR-IX; Wed, 16 Dec 2026 07:11:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnqo-0004bj-38
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:19 -0500
Received: from mgamail.intel.com ([192.198.163.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnqm-0004Uc-AJ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797423077; x=1828959077;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kZb8oN99MonRRcCyYITqh7Gb2EVQWwyl11QntGYUvUk=;
 b=WxDaUJVlNLeXRbXLjHA2QjzOdPPePPgihRilRK8pCMk+Efe+EhIehCmj
 xza6mXVf4TyndecUTT1m9AD10eDWdrb6cAZ6laXoFShvxBePu7JgrIA3E
 QmHL6MvSbP3dPbrgDlWlbT3CBlqlhAhLqlu5Y23f62mUqwFlE8xYSXhaM
 jDyAi4J+Zgt7hNHe3T4WVUcYA+xJ8hAoO32lKpypRy8g5L6CZB6/8a5uj
 w4gxZeIYN0AWQuZyBoCXThOaB8FvtGVMt01teHaZj/uCFqI+b3c17eUkx
 SZkCYkVE3KZ/B75hE75t8wHOvOjXaXRQs4mL7VgKnUIGFLC6dBHPWvMe1 Q==;
X-CSE-ConnectionGUID: QbofTYliSjeEvrcicHwTJg==
X-CSE-MsgGUID: ciaO3Ze8QTWfV6CIcIC/Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6432462"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6432462"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:09:11 -0800
X-CSE-ConnectionGUID: mse2/1sySOyW/Mz2rEBFyw==
X-CSE-MsgGUID: DLnUwpB6QKiFcOe34wZFzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18948995"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 04:09:11 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH v2 2/2] intel_iommu: Fix agaw calculation for First-Stage
 translation
Date: Wed, 16 Dec 2026 05:07:12 -0700
Message-ID: <20261216120712.124423-3-yi.l.liu@intel.com>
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

vtd_get_iova_agaw() is used by First-Stage translation, but it only
handles Second-Stage and legacy mode so far. Add the First-Stage case,
where the effective address width is derived from FSPM (4-level vs.
5-level paging) instead of the PASID entry's AW field.

Fixes: 305e469b7188 ("intel_iommu: Check if the input address is canonical")
Reviewed-by: Clement Mathieu--Drif <clement.mathieu--drif@bull.com>
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index d4b6a4de0f..ea267d4bce 100644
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


