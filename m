Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C95606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=TsChZJBk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi3F-00030B-1G; Wed, 02 Dec 2026 05:59:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYi3B-0002zl-I0; Wed, 02 Dec 2026 05:59:02 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYi39-0001VL-Nx; Wed, 02 Dec 2026 05:59:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796209137; bh=y/pTXucqjAf2C8SkNwV6HRwWZy/rhwEjCIFdY5CA7xU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=TsChZJBkk77XvRe0wT641iemMWsHKVMmzSfwgRb4QViVHzcY/lM6VTzEx4pCDW6MH
 huZosEFB3FEtowNN2c/RSDmCX21+JZYhwfXbLoWqCH9aTQ/irlIyduK/yvzkfKZ7Ok
 NR4g/oNNPuk5EMoLUa2yWUeYqT5himA4B/ojdRpUy2+nd0ziIDvDcYIkFGmCkGrkom
 IqzbnJ9N7SV4lDP2mmXi6cL/XEmLBSt+TqdG3oVIE5x8fXssq0M+QJtONFO1zRCn/w
 UikkkhcEWDroxLo6gvpmymo6waBCeCHD97d9prBR+WXelwLvH5xB/jaKgA4GQpqNXX
 MxxIM8GKaQ0dw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 5967A1EC0A5;
 Wed, 02 Dec 2026 13:58:57 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4C18C46E290;
 Wed, 02 Dec 2026 13:58:57 +0300 (MSK)
Message-ID: <93bde75b-3144-41ad-a2eb-1edf71530aa2@tls.msk.ru>
Date: Wed, 2 Dec 2026 13:58:57 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/pci: Fix crash when BAR has zero size
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261109121401.973836-1-clg@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261109121401.973836-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/9/26 15:14, Cédric Le Goater wrote:
> When the host kernel fails to assign a BAR (broken BIOS "Above 4G
> Decoding" or ReBAR configuration), the VFIO kernel interface reports
> a zero size. In that case, vfio_region_setup() skips allocating
> region->mem, leaving it NULL.
> 
> Then, vfio_bar_quirk_setup() calls the BAR quirk probes and passes
> a NULL region->mem pointer to memory_region_add_subregion_overlap(),
> causing a segfault in memory_region_update_container_subregions().
> 
> Skip quirk setup in vfio_realize() for zero size regions.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/2732
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)

This too feels like a good candidate for the stable series.
I'm picking it up, please let me know if I shouldn't.

Thanks,

/mjt

