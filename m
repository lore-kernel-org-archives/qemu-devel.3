Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC138606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEW9/72T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnHP-0006Xt-TQ; Wed, 16 Dec 2026 06:34:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHN-0006XQ-UR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:42 -0500
Received: from mgamail.intel.com ([198.175.65.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHM-00024A-Am
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420881; x=1828956881;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SUbq8wWNpOevDD1meI1aUmT7qbekGhch3mExajpqDrc=;
 b=nEW9/72TEjo7i7sMavwf8bjZHgikcgSnLTlGOJ1LrH6pj/1a7q8doK9O
 9Thg1XGTVtpdl2k9q4PXUvpzcF+lJqxoPt5B8DxT4xAyAIpZhk0280kTg
 TrvkLfuUOdq5Iv6pKxE8or7JY1Sb5mcP4cpD3vk4iqHVsUTXtWIO+Qd11
 V9ZxrXDt2zCwT7dkcAaimjCoNfxXz9ZJQwzklxy8bPQjn2x/KXkhAZUzq
 LlyicRSyjvDaKDnWd84U3+mMsLCFA/+matGeBf89WV22Jtx3bJrKcQchP
 oDAd/6xdAjVeKKyJ5q/LHGcsgMBv8nThp1Ee+la+A+dQlvZewOZMiQZN7 A==;
X-CSE-ConnectionGUID: l2neABd7RaKuVrr/4E/44g==
X-CSE-MsgGUID: 3TUYaMSCScmwT/cN1uSU1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397201"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6397201"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:34:35 -0800
X-CSE-ConnectionGUID: OVQ0GUXTQJCltxT6Q5hKDg==
X-CSE-MsgGUID: 0TV04qvTSzSjvPF2V9ZdNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17268573"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 03:34:35 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [RFC 1/4] intel_iommu: Consolidate the IQE check into
 vtd_fetch_inv_desc()
Date: Wed, 16 Dec 2026 04:32:30 -0700
Message-ID: <20261216113233.106931-2-yi.l.liu@intel.com>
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

There are two places calling vtd_fetch_inv_desc() and each duplicates the
IQE check before the call. Move the check into vtd_fetch_inv_desc() itself
so callers no longer need to repeat it, and the function is self-contained
with regard to the IQE gating condition.

Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index 55f9f819f6..ef95018e77 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -2644,9 +2644,7 @@ static void vtd_handle_gcmd_qie(IntelIOMMUState *s, bool en)
              * Invalidation Descriptors right away.
              */
             trace_vtd_warn_invalid_qi_tail(s->iq_tail);
-            if (!(vtd_get_long_raw(s, DMAR_FSTS_REG) & VTD_FSTS_IQE)) {
-                vtd_fetch_inv_desc(s);
-            }
+            vtd_fetch_inv_desc(s);
         }
     } else {
         if (vtd_queued_inv_disable_check(s)) {
@@ -3543,6 +3541,11 @@ static void vtd_fetch_inv_desc(IntelIOMMUState *s)
 {
     int qi_shift;
 
+    /* If IQE is set, IOMMU should not fetch new descriptor */
+    if ((vtd_get_long_raw(s, DMAR_FSTS_REG) & VTD_FSTS_IQE)) {
+        return;
+    }
+
     /* Refer to 10.4.23 of VT-d spec 3.0 */
     qi_shift = s->iq_dw ? VTD_IQH_QH_SHIFT_5 : VTD_IQH_QH_SHIFT_4;
 
@@ -3583,7 +3586,7 @@ static void vtd_handle_iqt_write(IntelIOMMUState *s)
     s->iq_tail = VTD_IQT_QT(s->iq_dw, val);
     trace_vtd_inv_qi_tail(s->iq_tail);
 
-    if (s->qi_enabled && !(vtd_get_long_raw(s, DMAR_FSTS_REG) & VTD_FSTS_IQE)) {
+    if (s->qi_enabled) {
         /* Process Invalidation Queue here */
         vtd_fetch_inv_desc(s);
     }
-- 
2.43.0


