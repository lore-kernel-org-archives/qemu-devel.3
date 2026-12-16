Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37328606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sr856PW0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnHO-0006XT-Db; Wed, 16 Dec 2026 06:34:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHM-0006X2-7s
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:40 -0500
Received: from mgamail.intel.com ([198.175.65.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xdnHJ-00024A-G6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:34:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420878; x=1828956878;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=RJ7IEZ9LOQStY1FjIaX+p3M05dAcQEjzpOFEWdreISE=;
 b=Sr856PW0YoIw4Zg7FMEexwmjqo4P/r9iH5cvft90Vi95BT3w65aiOgvq
 v3oUp4ULQoIQobLI1rsnXOJBPcB9x+ZQl9t855yVEXLUXFnmKUIKyvpNy
 fLiQTfIew0jhFzx4tTbbe4/NypLuGpc7cOv3AsDvSbw33DgnKcZWQqysh
 ZnP8oYa6f077ZjUi1z4lLE3qJOOAVwnrFs2CYL9wGZ26FT6Pca0CoACck
 J57/ibPVD3j9zIKb3KOG1euftNvnt7FZAOKP+J6P7qruwQmNPWtLk8aCi
 VO94vN/ervsvoLx/U2ibB7rDIo1IqMYErkjXg7r9eI7/AiRuGzov/IRCr g==;
X-CSE-ConnectionGUID: p9SHxdAFRjqNifRHA4SBpw==
X-CSE-MsgGUID: uMxGLUW+RziiBncRMWB1FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397197"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6397197"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:34:35 -0800
X-CSE-ConnectionGUID: GSYPGDXrQmyYaWXdn0rQhw==
X-CSE-MsgGUID: o+MRFkMdRCSSsVE0nyaiEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17268568"
Received: from 984fee00a4c6.jf.intel.com ([10.165.58.231])
 by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 03:34:35 -0800
From: Yi Liu <yi.l.liu@intel.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jasowangio@gmail.com, yi.l.liu@intel.com,
 clement.mathieu--drif@bull.com, zhenzhong.duan@intel.com
Subject: [PATCH 0/4] intel_iommu: Enhance the Invalidation Queue emulation
Date: Wed, 16 Dec 2026 04:32:29 -0700
Message-ID: <20261216113233.106931-1-yi.l.liu@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series consolidates the IQE check in qi fetching, resolves two FIXMEs and
adds a missing translation mode based inv_desc type check.

Regards,
    Yi Liu

Yi Liu (4):
  intel_iommu: Consolidate the IQE check into vtd_fetch_inv_desc()
  intel_iommu: Fetch inv_desc per VTD_FSTS_REG.IQE clearing
  intel_iommu: Update s->iq_last_desc_type after completing a descriptor
  intel_iommu: Sanitize the inv_desc type according to translation table
    mode

 hw/i386/intel_iommu.c | 61 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 11 deletions(-)

-- 
2.43.0


