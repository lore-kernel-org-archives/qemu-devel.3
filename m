Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0186606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MoUeMwkr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqLB-0002by-A2; Wed, 02 Dec 2026 14:50:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xYqL9-0002Y9-As
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 14:50:07 -0500
Received: from mgamail.intel.com ([198.175.65.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xYqL7-00061h-C5
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 14:50:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796241005; x=1827777005;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+IsFoaRxu8MvTCEJLb9meDkUXptEAdyYFLxPNwZdMdk=;
 b=MoUeMwkrpVTfrIOXDu2irqw/DQZnVqHcXFbrThVPO8dH4gtFiu92mxoZ
 ALQJKI97fdWniB4yLzPp34q2g23ZkX9DRVfH3HukeYx443VsxaWOyE/Jh
 UQgjtEsRPM8pShvbY9DIz0p3pNWEvEl+BwTPmFSYA0CS50om0dhznDcUl
 rxIRA8y6att2CZLgR4Kbkxr5ei2eWeg/H2ruCQck360lTJwgPsCbteQwT
 DPHzO5AF2+zQCb7p8CS6uoptQcQMDrwhRZmNquqtqS87ZEzsJb5RVc7pA
 kGyuGpmmpwPFBsEayKmOXTnFgQQVNjOsU9QHep+fyZ7FNv6A4rTpMiRGt Q==;
X-CSE-ConnectionGUID: Ajz9mbDbSk6tKK/5+Isjgw==
X-CSE-MsgGUID: xmlTbKrvQZKhCB518cJIOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5177392"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5177392"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:10:16 -0800
X-CSE-ConnectionGUID: KvgnhwYnQ3+PPpQhZxRzKg==
X-CSE-MsgGUID: eE/khI5TS5qjDf4MtrhSLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13986032"
Received: from dongwonk-z390-aorus-ultra.fm.intel.com ([10.80.113.172])
 by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 11:10:15 -0800
From: dongwon.kim@intel.com
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: Re: [PATCH v4 0/3] ui/gtk: Hotkey and fullscreen handling fixes
Date: Wed,  2 Dec 2026 11:10:04 -0800
Message-Id: <20261202191004.608605-1-dongwon.kim@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261025-gtk-ui-v4-v4-0-6cf2b6ffeb55@intel.com>
References: <20261025-gtk-ui-v4-v4-0-6cf2b6ffeb55@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=198.175.65.17; envelope-from=dongwon.kim@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc-André,

Gentle ping on this series. Please let me know if there is anything else
you'd like me to address.

Regards,
DW

