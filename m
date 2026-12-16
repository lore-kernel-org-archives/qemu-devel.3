Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6229B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A2LlxX3I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnHR-0006YY-Kj; Wed, 16 Dec 2026 06:34:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHP-0006Xp-9Q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:43 -0500
Received: from mgamail.intel.com ([198.175.65.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHN-0002Ln-HU
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420882; x=1828956882;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=p7QswRsS0gKdyRezp4AauOj95OIQBIDNoKq7eLqQW0I=;
 b=A2LlxX3IABVFfsO5HRBvQnvvyAad0zGmLaJNGOkiQPgI0g7RZCr5sACa
 00Ey6lfCX4fOKl8i8fjhQrnalkMwy7Dz4wPeTGxRinhA20APeSEwUr9gR
 zte8BBdDkszDV590y4DW4GQdbpKiE23HPDAEmaOB5fCpJkQLf1wCS2uI+
 eiQHsW2dMJgnVzpLVGKMev7ncUjFN8nxMq0d+UF2RiWa6SUMpge6Hq+5w
 bdO7UY1jGSQZXxfHjDPk4sT3fvBoFFp8WxpActvDzaErUbt4dtTyI/5lR
 qwd7C3wYy6Jw1MJeY/B/m/2HiyB/jpwY/TLQfj59GFqBAmCtB6UiqnrBZ A==;
X-CSE-ConnectionGUID: bITCm54hQfax3gM6nN5Slg==
X-CSE-MsgGUID: CqUE1XNzQhCYbhEYchi2fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397205"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6397205"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:34:36 -0800
X-CSE-ConnectionGUID: 7P+MOHqeRMGFmjfRdz3/WQ==
X-CSE-MsgGUID: 0VE5567ZSIa5Ftzwl8OZyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17268579"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 03:34:35 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [RFC 2/4] intel_iommu: Fetch inv_desc per VTD_FSTS_REG.IQE clearing
Date: Wed, 16 Dec 2026 04:32:31 -0700
Message-ID: <20261216113233.106931-3-yi.l.liu@intel.com>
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

Per VT-d spec 6.5.2.11:

  "No new descriptors are fetched from the Invalidation Queue until
   software clears the IQE field in the Fault Status Register. ...
   Tail pointer Register updates by software while the IQE field is
   Set does not cause descriptor fetches by hardware."

This means hardware resumes fetching descriptors when guest clears
the IQE flag.

Take Linux as an example, a Linux guest intel iommu driver relies on
exactly this: on IQE it replaces the faulting descriptor and any pending
ones with NOP descriptors (a wait descriptor without SW), resubmits a
wait descriptor with FENCE at the "tail-1", then clears IQE and waits for
QI_DONE. If vIOMMU does not resume the queue when IQE is cleared, the
guest spins with interrupts disabled for up to DMAR_OPERATION_TIMEOUT
(10s) before giving up with -ETIMEDOUT, risking a soft-lockup/RCU-stall
warning.

Make vtd_handle_fsts_write() kick the queue whenever a write to
VTD_FSTS_REG may have cleared IQE and let vtd_fetch_inv_desc() itself
decide whether to actually resume. It already checks the current IQE
state on entry and no-ops if IQE is still set. This also resolves a
long standing FIXME in vtd_handle_fsts_write().

Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index ef95018e77..da8e0207ed 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -3592,7 +3592,7 @@ static void vtd_handle_iqt_write(IntelIOMMUState *s)
     }
 }
 
-static void vtd_handle_fsts_write(IntelIOMMUState *s)
+static void vtd_handle_fsts_write(IntelIOMMUState *s, uint32_t pre_fsts)
 {
     uint32_t fsts_reg = vtd_get_long_raw(s, DMAR_FSTS_REG);
     uint32_t fectl_reg = vtd_get_long_raw(s, DMAR_FECTL_REG);
@@ -3602,9 +3602,14 @@ static void vtd_handle_fsts_write(IntelIOMMUState *s)
         vtd_set_clear_mask_long(s, DMAR_FECTL_REG, VTD_FECTL_IP, 0);
         trace_vtd_fsts_clear_ip();
     }
-    /* FIXME: when IQE is Clear, should we try to fetch some Invalidation
-     * Descriptors if there are any when Queued Invalidation is enabled?
+
+    /*
+     * Per VT-d spec, after clearing IQE, hardware resumes fetching
+     * Invalidation Descriptors.
      */
+    if ((pre_fsts & VTD_FSTS_IQE) && s->qi_enabled) {
+        vtd_fetch_inv_desc(s);
+    }
 }
 
 static void vtd_handle_fectl_write(IntelIOMMUState *s)
@@ -3810,8 +3815,10 @@ static void vtd_mem_write(void *opaque, hwaddr addr,
 
     /* Fault Status Register, 32-bit */
     case DMAR_FSTS_REG:
+        uint32_t pre_fsts = vtd_get_long_raw(s, DMAR_FSTS_REG);
+
         vtd_set_long(s, addr, val);
-        vtd_handle_fsts_write(s);
+        vtd_handle_fsts_write(s, pre_fsts);
         break;
 
     /* Fault Event Control Register, 32-bit */
-- 
2.43.0


