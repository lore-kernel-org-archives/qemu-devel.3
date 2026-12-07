Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021E4606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=tnX3Q6HV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXis-0006oB-2x; Mon, 07 Dec 2026 07:21:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xaXij-0006nh-F2
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:21:30 -0500
Received: from smtpout3.mo538.mail-out.ovh.net ([51.210.91.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xaXig-0002Ev-R4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:21:28 -0500
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net [79.137.60.223])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jjh684fMWz5ybg;
 Mon,  7 Dec 2026 12:21:20 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net. [127.0.0.1])
 by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <alistair@alistair23.me>; Mon,  7 Dec 2026 12:21:20 +0000 (UTC)
Received: from mta2.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.101.169])
 by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jjh683ZxDz1xqq; Mon,  7 Dec 2026 12:21:20 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.0])
 (Authenticated sender: clg@kaod.org)
 by mta2.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 6886A942238; 
 Mon,  7 Dec 2026 12:21:19 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-101G0049aac116a-b1c1-478c-9335-ea9f5ec21f8a,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <97fa5245-50f0-4160-82f5-a2d0e40c3de4@kaod.org>
Date: Mon, 7 Dec 2026 13:21:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] hw/block: m25p80: Fix program and erase boundaries
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Fabiano Rosas
 <farosas@suse.de>, Hanna Reitz <hreitz@redhat.com>,
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>,
 Kevin Wolf <kwolf@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, qemu-arm@nongnu.org, qemu-block@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261205163305.1623319-1-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 11871488619395329069
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEtLNiRJ8EuRUc7eo2MpkqQzDGKI7040E6BHpWGP1IklN9kTG4+8QqENbJKGScOsvTcxbcu6W2DfIut/QSrHRf5m9HG+HqanwH6wuI91bEqX9Nx3N9GkqPd75SsWaFva97ouo/n7+fqOc+gEOenMKzWEgatTHQYDmdxlgnao5zOTnrIVaLRq6bAloFTNSr9Vn3vSZtmLt5Y2X8L3dYmq6aKKGl3srYuTIG3uKvLm2ZstarZqW4UYzXtwk47RZwe7wg/OjE6Rqu58ABO+46MVPUaOhyRdKQCsQ+GYrossmxqUtxj2onQNp2Q02K99sRYg2whsN1wvV5hGNYLibToLdBGRdken4b3x2XUVtwSKuPPvtalEKAr/Q7Stm4UM6M2wK+piRhbdLo6opcz1SmTBmTF3H6Jr/XWdDAz9lYUr3GgOgA1mdP0TO7Nq9z7Wp/29OqyiWALmUj69W+l54a4aNB3sv3J8xSHClIUUHXYi5sLcT7mRQVBMnpldBGbStCDm9L9AhLZcmk4Q2U4/4yppkCLvdEzgDpBjGdlPgTXhwLoxDAD7FCHRIhJbmqoCK+UqbIwswULuf32As3I13rShjxDa3NqhE6MFV/qdcUAktQZEv9j/xNT8YMlyAHL8VSi7QCX1dWTZm/gdqGoIdEXmGP9bt2nQu/ax/NYpxTKqGvinQ
DKIM-Signature: a=rsa-sha256; bh=CYcskDa3DgbrSGHt+ucbfwozoXW1FI0Mbdy8IsY8/YM=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796646081; v=1;
 b=tnX3Q6HV5Q6e4WpQHdwReB4awau/pT+diqBX3mFq/Hu7iBMw1qVV1nZ6zOy2uM+TKYT1ihvf
 0Q+Y3aPygnNG6S3p2S2u6UWyHTNmSFpueoTzi+5nXtjXozMvlXgo5K7w39aL7JE22WVyvTT93nh
 pPLMVByMG8bK7RgIlP8l2XN/Jv/BxUmQDu3i4XbaiH5XnODAMNW21RVkZ+NEgrdAy+WKfuwy45B
 DpEgKHKcHuYhGa+B+ybzfD1GXr8MAoTl4mfLZDs5bLPhY5TRlOFQVcMFGYvVmT+MNJnDIUZSwVU
 uim7RpTvAxKvRFmtJ/9HqGsbc/B6/qCus6KoAfANmNCFA==
Received-SPF: pass client-ip=51.210.91.32; envelope-from=clg@kaod.org;
 helo=smtpout3.mo538.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 17:32, Bin Meng wrote:
> 
> This series corrects fixed and configurable programming page sizes.
> It also wraps page-program writes within the selected page and aligns
> erase addresses to the containing erase unit.
> 
> Qtests cover programming geometries, page wrapping, SST AAI, four-byte
> addressing, and unaligned erases.
> 
> 
> Bin Meng (10):
>    hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
>    hw/block: m25p80: Correct AT25 EEPROM page sizes
>    hw/block: m25p80: Limit Byte Program commands to one byte
>    hw/block: m25p80: Derive FS-S page sizes from reset configuration
>    tests/qtest: Cover m25p80 programming geometries
>    tests/qtest: Cover SST AAI word programming
>    hw/block: m25p80: Wrap page program writes within the page
>    tests/qtest: Exercise flash page-program wrapping
>    hw/block: m25p80: Align erase addresses to the erase unit
>    tests/qtest: Check unaligned flash sector erases
> 
>   tests/qtest/aspeed-smc-utils.h |   4 ++
>   hw/block/m25p80.c              |  76 ++++++++++++++------
>   tests/qtest/aspeed-smc-utils.c | 123 +++++++++++++++++++++++++++++++--
>   tests/qtest/aspeed_smc-test.c  |  59 ++++++++++++++++
>   4 files changed, 238 insertions(+), 24 deletions(-)
> 
> ---
> base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
> branch: m25p80
> 

Tested-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.


