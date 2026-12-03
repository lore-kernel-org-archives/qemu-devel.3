Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55790606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=tR9jGWtK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7UM-0004g2-VH; Thu, 03 Dec 2026 09:08:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ7UF-0004NV-Su; Thu, 03 Dec 2026 09:08:40 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ7UC-0008Dh-IR; Thu, 03 Dec 2026 09:08:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796306909; bh=/0nbVgaCOoPEajuIlmJuUE+kOMNrNGjh9uY6fIBGZO0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=tR9jGWtKSts58ISN3A3WXOdckmWs5J8wRJLCTKUb0E3R/MbSrid5ovJzKu/uOUUzs
 +yqh6edeoOMTgdToScIicSbK6uDX8UVZLLR0IwyEIxl9B1P/5tBAigXUPQIckbVn1z
 GYXBdbnTXqPG4ZwIMoxel5yZxVEBqt3Il3gD4PnU12DpRKK7xjioQoTkAOnFgYBM8K
 jhmnhOmRVVxhwJCEFlIJVsQTkvusMOvg0RwEn0fk90gEW+ebSxq8xTvCvbuvctmBT8
 JEX2gyco56+xvcAE6sXNS2JQO1SntSM8YOgs1L7VDiSUirZkuEI6+EqlE1JyBS5aOq
 vw3zLsGyGx6KA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 9DB011EC64A;
 Thu, 03 Dec 2026 17:08:29 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 7EBA746EECF;
 Thu, 03 Dec 2026 17:08:29 +0300 (MSK)
Message-ID: <7e5cbb67-ef1e-4316-b41f-73d30edd85e1@tls.msk.ru>
Date: Thu, 3 Dec 2026 17:08:29 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] virtio: compensate for incoming migration of virtio
 queues from broken stable series
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
References: <20261203131137.3127943-1-mjt@tls.msk.ru>
 <20261203085900-mutt-send-email-mst@kernel.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261203085900-mutt-send-email-mst@kernel.org>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 17:02, Michael S. Tsirkin wrote:
> On Thu, Dec 03, 2026 at 04:11:37PM +0300, Michael Tokarev wrote:
>> Commit fbb87b0d358a "virtio-mmio: fix QUEUE_NUM_MAX" (v11.1.0)
>> increased queue sizes for virtio-mmio device for older machine
>> types to 1024.  This commit were back-ported to older stable
>> series (v10.0.13 and v11.0.5) incorrectly, increasing queue
>> sizes not just for virtio-mmio but for all virtio devices.
>> The result is that for non-mmio virtio devices with queues,
>> migration from these broken versions to curren fails, since
>> the destination expects smaller queue than 1024.
>>
>> Instead of making queue size tied to type of device and
>> machine version, we can reallocate the queue at the load
>> time to match the source.  This way, there's no need to
>> have fbb87b0d358a to compensate for the original bug either,
>> as the queues will be adjusted on load.
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5042
>> Cc: qemu-stable@nongnu.org
>> Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
> 
> Fun times. And then people will complain that incoming
> migration can cause dos by drinking up unlimited memory.
> If we really have to, let's put this behind a machine
> compat flag that will just trigger for the broken
> machines.

This is exactly why I put a check for initially empty queue.
In 10.0.13 and 11.0.4, *all* virtio queues are allocated with
1024 entries at qemu startup already.  And this is why I asked
for the amount of damage - how much is that, currently?

But yes, it was my first thought too, to limit this to some
machine versions (11.1 and 10.0), or at least to <11.1.  The
only prob is that I dunno how to do this properly :)  I have
your example though, and can try to go from there.

Thanks,

/mjt

