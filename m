Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07485606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=AsRufh6c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeY97-0007FX-LK; Fri, 18 Dec 2026 08:37:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeY90-0007Ce-Dl; Fri, 18 Dec 2026 08:37:12 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeY8u-0007lU-2B; Fri, 18 Dec 2026 08:37:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797601019; bh=Ey9uxhpMdzCIbtUH6WCO0fRFE4+9+CKX6+uXNcq0HFw=;
 h=Date:Subject:To:References:Cc:From:In-Reply-To;
 b=AsRufh6cICP2LDKMVRURG5e+p/HdTw3YSohpOJDGEISInqhZag4Z75E2IaJaMi6bQ
 V/8Ge91o2e+KHyatK1YCTr+MC04MxzEOugFp3D5EacjNAhfN2ySFM9Q6sccqFXt3Ii
 0AC1IEVNJXCHDBlzFPVBtbGsBbaPkPZozrpjSp/czM82OxAa5rWyuXa+RpWCjFfoQp
 hqWMQYj58NuJWr9UnhNILd4y8/cajO8nh+MimP18xB2ys51vNaI20kY2P8daUMHKwP
 HGsVq9lqMNQo/djtDwb0EuPBemnKbYxx5in4GzqVWhbM0A7ZTi6nDglTb2RvrS+8Fm
 m+eWv50WRPOXw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 21ACB1F15FE;
 Fri, 18 Dec 2026 16:36:59 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 12CF747C719;
 Fri, 18 Dec 2026 16:36:59 +0300 (MSK)
Message-ID: <708abc43-469f-4c30-97ce-8f5e99d9506f@tls.msk.ru>
Date: Fri, 18 Dec 2026 16:36:59 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/vfio: use object_dynamic_cast() when iterating over
 AddressSpace containers
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, alex@shazbot.org,
 clg@redhat.com, qemu-devel@nongnu.org
References: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
Content-Language: en-US, ru-RU
Cc: QEMU Stable <qemu-stable@nongnu.org>
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 15:57, Mark Cave-Ayland wrote:
> If a vfio-user-pci device is added to machine followed by a legacy vfio-pci device
> then an assert() is triggered in vfio_container_connect(). This is because the
> vfio-user-pci device is added to the same AddressSpace as the legacy vfio-pci
> device causing the VFIO_IOMMU_LEGACY() QOM cast to fail when iterating over all
> the containers in the AddressSpace.
> 
> Switch to using object_dynamic_cast() for each of the AddressSpace container
> iterators in hw/vfio and ensure that the iterator loop only proceeds to use a
> static QOM cast if the dynamic cast succeeds.
> 
> Fixes: 5947f69b6363 ("hw/vfio/container.c: use QOM casts where appropriate")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4851
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   hw/vfio/container-legacy.c | 11 ++++++++++-
>   hw/vfio/iommufd.c          | 10 ++++++----
>   2 files changed, 16 insertions(+), 5 deletions(-)

Is it a qemu-stable material (11.1 & 11.2), or is it too niche thing
to worry about?

Thanks,

/mjt

