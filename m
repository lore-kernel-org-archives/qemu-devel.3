Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B3E606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/jkY7nI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnqt-0004cO-NK; Wed, 16 Dec 2026 07:11:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnqo-0004bl-Iy
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:19 -0500
Received: from mgamail.intel.com ([192.198.163.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnqm-0004sR-VH
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:11:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797423077; x=1828959077;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=3K+jPA/E0yjlLMv4R+JhYxr5cDPsOwx+avQa8sBHNLo=;
 b=L/jkY7nIsx3h3rSQm1LpTUEqVx6va9Tv6vK4Kk9tAeBXqCtBAgQ+MMYz
 fU3dLtPa9Yn217sG5sPkUthhkwmqdGnffTuF+KNiVASqPJ7s5V6QH/lE6
 2+RA2zdQVCJPMNNgjrbaznl37QUXrLKrnvVEGvNghG0qfAwo3xMyuAAaO
 m855Vgp25usNocf/XfdhVVjbj0Z2IZaJBjgWLX50J+dSwVZwpmPwA/JF+
 tUp/0E7bD3a5FdsbBwNP/aZ9i1xdsOLMC5L3zguvQzJXolzP2NcuhfSRg
 mv0fAHY8G/fiDYxuRv+vMMdSxZLifQBFvGCZPqwZsKCIopdmH8V+2CYHo w==;
X-CSE-ConnectionGUID: p0Fw9szeR6OcMPbElKS5Ag==
X-CSE-MsgGUID: dncUhRXqSWGgg0O+S7f+vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6432453"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6432453"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:09:11 -0800
X-CSE-ConnectionGUID: onSsXqXtS5G73ePSDMEYYw==
X-CSE-MsgGUID: /bmOEQQZTE6kIREaI6bQJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18948989"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 04:09:11 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH v2 0/2] Misc fix for intel_iommu first stage translation
 support
Date: Wed, 16 Dec 2026 05:07:10 -0700
Message-ID: <20261216120712.124423-1-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two fixes are for the First stage translation emulation.

Changelog:

v2:
- Adopt Clement and Zhenzhong's suggestion to add the PS bit in the
  VTD_FPTE_LPAGE_L3_RSVD_MASK if no FS 1G huge page support.       (Clement, Zhenzhong)
- Add r-b tags from Clement and Zhenzhong on patch 02.

v1: https://lore.kernel.org/qemu-devel/20261213143639.60795-1-yi.l.liu@intel.com/

Regards,
    Yi Liu

Yi Liu (2):
  intel_iommu: Treat the PS bit of PDP level as reserved if no FS1GP
    support
  intel_iommu: Fix agaw calculation for First-Stage translation

 hw/i386/intel_iommu.c          | 11 ++++++++++-
 hw/i386/intel_iommu_internal.h |  5 +++--
 2 files changed, 13 insertions(+), 3 deletions(-)

-- 
2.43.0


