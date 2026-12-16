Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C4606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=rIOk/WxH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdqSS-0004HP-SG; Wed, 16 Dec 2026 09:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=803f3ee9a=pszucs@amazon.de>)
 id 1xdqSP-0004DC-PZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:58:18 -0500
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com
 ([35.162.73.231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=803f3ee9a=pszucs@amazon.de>)
 id 1xdqSN-0006n4-UN
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:58:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
 t=1797433095; x=1828969095;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wPmBjDIJTKoDBCDckatKXy2mnV5y5O28gai7kjcZOuk=;
 b=rIOk/WxHaBnUcEa+4qCnPHf3rDncF6TsKER98bIoOfyQ2cPA9A7PEpA7
 S89ro7SZgI8ww75f16/962kW49ctiHLHw3tNLPgBH4ap1tgMype8IIzIP
 NQ+On6VG2gsOAg1BxUzQ3MivopNt/A3pPUzFQCgo6Nm4b2IPSOemdvBso
 bAAjTg3DPmS8d7RQHCF/U+RqgLAg/j10Vcvp76YkyVpzc2uIKqFSlXRP0
 4XFkOlCq0NBoxMMVkKFi1yHgsQtIVUjRv60AJPfimgjZ+Vx2RmcccyeyA
 zW6z/vERH287RASn7o3srsM9azmOgcZ55cGN29vU0j2MbOvwzjvHxicIP A==;
X-CSE-ConnectionGUID: sj6Wv+ZRTEicld78vvxNzQ==
X-CSE-MsgGUID: 361dkWKpSuCRDo+R/phkAw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; d="scan'208";a="36997481"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
 by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:57:59 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:29155]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525]
 with esmtp (Farcaster)
 id 104eca59-7727-46e4-ba08-876fb9be1f73; Wed, 16 Dec 2026 14:57:59 +0000 (UTC)
X-Farcaster-Flow-ID: 104eca59-7727-46e4-ba08-876fb9be1f73
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 14:57:59 +0000
Received: from dev-dsk-pszucs-1a-51daa337.eu-west-1.amazon.com (10.253.86.170)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP
 Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 14:57:57 +0000
From: Peter Winkler <pszucs@amazon.de>
To: Sairaj Kodilkar <sarunkod@amd.com>
CC: <qemu-devel@nongnu.org>, <nh-open-source@amazon.com>, Alejandro Jimenez
 <alejandro.j.jimenez@oracle.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Richard Henderson
 <richard.henderson@linaro.org>
Subject: Re: [PATCH] hw/i386/amd_iommu: Trace the device table entry on
 INVALIDATE_DEVTAB_ENTRY
Date: Wed, 16 Dec 2026 14:57:48 +0000
Message-ID: <20261216145748.56970-1-pszucs@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <bfdaaa9d-d76b-480e-8f10-41edd6228efe@amd.com>
References: <20261215133137.74654-1-pszucs@amazon.de>
 <bfdaaa9d-d76b-480e-8f10-41edd6228efe@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Received-SPF: pass client-ip=35.162.73.231;
 envelope-from=prvs=803f3ee9a=pszucs@amazon.de;
 helo=pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, T_SPF_PERMERROR=0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sairaj,

On 12/16/2026 7:13 PM, Sairaj Kodilkar wrote:
> To fix it, I'm planning to add a way to suppress event-log reporting for
> these internal lookups. I'm considering either a parameter on
> amdvi_as_to_dte() or a flag in AMDVIAddressSpace. With that in place,
> your trace event can reuse the already-fetched DTE, and the helper stays
> silent towards the guest.

Thanks for the review, that sounds cleaner than a second read. Please Cc
me on the series, I'm happy to test it. I'll send a v2 on top of it that
takes the DTE from that lookup.

Thanks,
Peter

