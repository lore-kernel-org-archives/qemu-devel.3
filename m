Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1081606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlazzmhS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xckj3-0002pZ-TP; Sun, 13 Dec 2026 09:38:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckiz-0002op-EG
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:55 -0500
Received: from mgamail.intel.com ([192.198.163.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xckix-0000OX-HT
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 09:38:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797172731; x=1828708731;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oWesEHRW7OkAgMx2tRS2vDTumzfjA2BVkPvY/IPbz7c=;
 b=NlazzmhSWjZy1PurYdVwNB/vqrNioE+AAwpNQt0cRt3oe/FRir5O9wMb
 xrRZiDUYrq20Z6uN7efEIs4tPReLeYSqiWPPfM4KZC7lBfO+T4G2Pwhbj
 E8Mzz61ExPKfWJYwjNdB9byo9sI6IX553rM2FZV0cHGwOXEVcvNJNupoQ
 rwr0tbRJW9nVG2mOpvf+YqEJUSihifoXUlG9GqTc2NstSnYzCoy6CocLz
 NsfRSal9o9q9i/c4yqC9UFU5hvM82OTe0m6MUBtaTXmHI9hX0SsPE9vHA
 sNHa5g6WXiSuxQuffJi1oApTXuWDK4ZPNEWd6wsiD7Y1p67NNMwgrAJWt g==;
X-CSE-ConnectionGUID: 7QcxK/WnRFyNAj4dnjqEaA==
X-CSE-MsgGUID: MgPo0QfpTu2PqtxxZDLKPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6083246"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6083246"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 06:38:46 -0800
X-CSE-ConnectionGUID: xRu1N13YTFaoFKY+bOS9kw==
X-CSE-MsgGUID: ml9t7efvSrqTpfs+i6vEPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16334247"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 06:38:46 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH 0/2] Misc fix for intel_iommu first stage translation support
Date: Sun, 13 Dec 2026 07:36:37 -0700
Message-ID: <20261213143639.60795-1-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two fixes are for the First stage translation emulation.

Regards,
    Yi Liu

Yi Liu (2):
  intel_iommu: Treat the PS bit of PDP level as reserved if no FS1GP
    support
  intel_iommu: Fix agaw calculation for First-Stage translation

 hw/i386/intel_iommu.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

-- 
2.43.0


