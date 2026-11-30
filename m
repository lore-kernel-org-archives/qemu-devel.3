Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7EB606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drGrh66d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtfR-00066F-Bb; Mon, 30 Nov 2026 00:11:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtfK-00065c-Qw; Mon, 30 Nov 2026 00:11:02 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtfJ-0002E4-88; Mon, 30 Nov 2026 00:11:02 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF8A260CD2;
 Mon, 30 Nov 2026 05:10:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B676B1F0092B;
 Mon, 30 Nov 2026 05:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796015457;
 bh=TBnGuHqkGaIE2wePlKqcHy0phSp6RzX1ugsG1dYdt74=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=drGrh66d+dHXVmlvOUUlZqU3WQAKsaqyIsGPiftHXPOTiKCKpWLr91J/Da3H/6m6s
 XCY5Gt7wBdT4Mg/d8heNHrP1ohwigYiUnFXyaEs2Tj6KBh2J3NlwFDuZ0G3UxK6eMT
 UWXY1seOvUvEbA/kaPUr+kPMxLGtigswPn9il1PtK/8VgQe0Vu6+TT5mwT+/5CCs3x
 KcV7tLhOQPbbXTZH/l1Gb/Fi/7kIOSdWtLc3enfjIT6BQv063+4DoXE/uOEcH7F5My
 d97X1w7fGBxAh3ILjOeEYh+LMrFRH0kl/nAu3/7KnQ8yrysUgrtm13gf+POUduaQka
 zdPNSgaIxpxig==
Message-ID: <1c301b5a-b3f5-436a-bc15-6f7adf860f56@kernel.org>
Date: Mon, 30 Nov 2026 14:10:55 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/13] hw/ide: report the SMART state in IDENTIFY DEVICE
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-2-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-2-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=dlemoal@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 04:12, Niklas Cassel wrote:
> Currently, IDENTIFY DEVICE word 85 bit 0 always reports the SMART feature
> set as enabled, regardless if it has been disabled using SET FEATURES or
> SMART DISABLE OPERATIONS.
> 
> Add a helper to build word85, such that the SMART feature set and the
> write cache is reported in IDENTIFY DEVICE correctly.
> 
> Also, just like the write cache state is re-initialized after migration,
> re-initialize the SMART state after migration.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  hw/ide/core.c | 26 ++++++++++++++------------
>  1 file changed, 14 insertions(+), 12 deletions(-)
> 
> diff --git a/hw/ide/core.c b/hw/ide/core.c
> index 06e6bb6067..7e3f882969 100644
> --- a/hw/ide/core.c
> +++ b/hw/ide/core.c
> @@ -138,6 +138,14 @@ static void ide_identify_size(IDEState *s)
>      put_le16(p + 103, s->nb_sectors >> 48);
>  }
>  
> +/* IDENTIFY DEVICE word 85: the commands and feature sets that are enabled */
> +static uint16_t ide_identify_word85(IDEState *s)
> +{
> +    /* 14 = NOP supported, 5=WCACHE enabled, 0=SMART feature set enabled */
> +    return (1 << 14) | (blk_enable_write_cache(s->blk) ? 1 << 5 : 0) |
> +           (s->smart_enabled ? 1 : 0);

Can we make this a bit more readable and easier to extend?
Something like:

/* IDENTIFY DEVICE word 85: the commands and feature sets that are enabled */
static uint16_t ide_identify_word85(IDEState *s)
{
    uint16_t w = 0;

    /* 0=SMART feature set enabled */
    if ((s->smart_enabled)
	w |= 1 << 0;

    /* 5=WCACHE enabled */
    if (blk_enable_write_cache(s->blk))
	w |= 1 << 5;

    /* 14 = NOP supported. */
    w |= 1 << 14;

    return w;
}

Other than that,

Looks good to me.


-- 
Damien Le Moal
Western Digital Research

