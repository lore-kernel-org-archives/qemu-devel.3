Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F71E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nn68xDeM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtrj-0001Kf-5o; Mon, 30 Nov 2026 00:23:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtrh-0001KS-OW; Mon, 30 Nov 2026 00:23:49 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtre-0007vc-Rk; Mon, 30 Nov 2026 00:23:48 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC926407A8;
 Mon, 30 Nov 2026 05:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6041F00897;
 Mon, 30 Nov 2026 05:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796016224;
 bh=PAqQfMT8vp463/qBIvIFa0Qv7ktKwvVLg3uS4yjoPfc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=nn68xDeM0q94YsGKOiCOck98X6Ss0bacqSi7TXQYhMGyF4gX3l8GScyuHpRWqTIbl
 nmPzPfaeOWVVEcXaTek59QktQVpATRj0Vowq3UtFswTfFgiMkB/4TdWGbEbB/Thyw5
 OOcJ+8eAXO3CxsnLr6uFItnOBKxQ2ryY6n1GiZIBDU5EnZHIs2wh7mtOy9Lsl7e6ca
 L8om7+eMhdToABOUCP9G0k+SEoO5YBIbEZ2HFVguY/18vYQDlYFvlngLrXudYpEr7k
 s3FX7rGuH84Rt66gQ5qfTmE2ZRG7LMxHZhcBTh1t/e7pBHb/Pa7nWYDul4G6HNmuVy
 kJuTrBCeutezA==
Message-ID: <8316f2c1-0336-4b94-9877-d495799868ed@kernel.org>
Date: Mon, 30 Nov 2026 14:23:42 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/13] hw/ide: add the IDENTIFY DEVICE data log
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-7-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-7-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=dlemoal@kernel.org;
 helo=sea.source.kernel.org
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 04:12, Niklas Cassel wrote:
> Add the IDENTIFY DEVICE data log (30h).
> The IDENTIFY DEVICE data log is a mandatory log in the GPL feature set.
> 
> Implement it with pages 00h to 06h and 08h, which are all the pages that
> ACS-6 9.11.1 makes mandatory for a SATA device, and list it in the General
> Purpose Log Directory.
> 
> The Supported Capabilities (03h), Current Settings (04h) and Serial ATA
> (08h) pages copy their bits from the IDENTIFY DEVICE data, so that they
> cannot disagree with it.
> 
> Extend the read log qtests to check the pages, and to read two pages
> with one READ LOG DMA EXT.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks good to me.
Note that I did not check the specs to see if all the bits are correct. I trust
you did that :)

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

