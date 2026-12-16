Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC4F606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CZTt9ips
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnHS-0006Yk-4L; Wed, 16 Dec 2026 06:34:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHP-0006YC-WE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:44 -0500
Received: from mgamail.intel.com ([198.175.65.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHO-00024A-AW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420883; x=1828956883;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zuPLQDfft9zyLtyr6fT/jFVzu3xGE3Aw0s+fMB0SXQI=;
 b=CZTt9ipsskYt25it3OG/B90C/uNOKbSMy4uPVYq1oSOT07F8Qqc/AtjX
 Jyb9cNOX+b8A8HJrrn2a7ciNqRSK/4jUQq1T5bjx7/DGxEcKOy8D9MgD1
 iK/N17wgzH6kJ+GkGKjUwmmeXaGnGENw1+0FR5B2KdaPZuCXxA4eQCjiv
 bgCeZA55wqmWvvUbM0hodcyFdbbsc1fZYuItIaunJndyZiQeWEtM60V3S
 t9Q92ZNV+bcCIL2vNkBk0n+MGngJR0hXfeC562H/bw+GDWf2z3FJBz5m6
 nOSLgBQSfyyvmpEHdkANih82IlgENNv6sllKE8bP4zt29s9dmh44e4ZE0 w==;
X-CSE-ConnectionGUID: cmW2wfWoRdSz6m4rB93RVQ==
X-CSE-MsgGUID: DWZXhfzqRm+PfQ/JBEFMyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397209"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6397209"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:34:36 -0800
X-CSE-ConnectionGUID: 0TSAyxdNT2eIQt2W7q0Ziw==
X-CSE-MsgGUID: H4RxCnpQQ6SYdD0/4eJ25w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17268584"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 03:34:36 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after completing a
 descriptor
Date: Wed, 16 Dec 2026 04:32:32 -0700
Message-ID: <20261216113233.106931-4-yi.l.liu@intel.com>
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

s->iq_last_desc_type is meant to record the type of the last
successfully completed invalidation descriptor, used only by
vtd_queued_inv_disable_check() to decide whether Queued Invalidation
can be safely disabled. The existing code updates it right after
fetching a descriptor, before dispatching it to the corresponding
handler, leaving a "should update at first or at last" FIXME. This
is not conceptually correct. If the handler later fails, the type of
the failed descriptor still ends up recorded as if it had completed.

This does not cause an observable problem today. vtd_fetch_inv_desc()
only calls vtd_process_inv_desc() while s->iq_head != s->iq_tail, and
s->iq_head is advanced only after a descriptor is fully processed. So
whenever processing fails, s->iq_head stays behind s->iq_tail, and
vtd_queued_inv_disable_check() condition s->iq_head == s->iq_tail
can never hold immediately after a failure, hence the prematurely
updated value is never actually read in that case.

Here, update s->iq_last_desc_type after the descriptor has been
fully handled rather than when it is fetched, to match its intended
meaning and resolve the FIXME. Also take this chance to drop resetting
s->iq_last_desc_type to VTD_INV_DESC_NONE when fetching the descriptor
itself fails. The same reasoning applies: this failure also leaves
s->iq_head != s->iq_tail, so setting to VTD_INV_DESC_NONE is not necessary.
Keeping the last successfully completed type is more consistent with
the field's meaning.

Signed-off-by: Yi Liu <yi.l.liu@intel.com>
---
 hw/i386/intel_iommu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index da8e0207ed..ff90cab923 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -3451,13 +3451,10 @@ static bool vtd_process_inv_desc(IntelIOMMUState *s)
 
     trace_vtd_inv_qi_head(s->iq_head);
     if (!vtd_get_inv_desc(s, &inv_desc)) {
-        s->iq_last_desc_type = VTD_INV_DESC_NONE;
         return false;
     }
 
     desc_type = VTD_INV_DESC_TYPE(inv_desc.lo);
-    /* FIXME: should update at first or at last? */
-    s->iq_last_desc_type = desc_type;
 
     switch (desc_type) {
     case VTD_INV_DESC_CC:
@@ -3529,6 +3526,9 @@ static bool vtd_process_inv_desc(IntelIOMMUState *s)
                           inv_desc.lo);
         return false;
     }
+
+    s->iq_last_desc_type = desc_type;
+
     s->iq_head++;
     if (s->iq_head == s->iq_size) {
         s->iq_head = 0;
-- 
2.43.0


