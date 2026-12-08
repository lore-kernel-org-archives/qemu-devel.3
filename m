Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACB6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=t+N6aTLu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xalcU-0002ga-EN; Mon, 07 Dec 2026 22:11:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xalcS-0002gG-Gk; Mon, 07 Dec 2026 22:11:56 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xalcP-0004RR-V0; Mon, 07 Dec 2026 22:11:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796699501; bh=K2poWUxCEJwE6dLbdQFNH82W5ujd+7faCK4xlCD+l9c=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=t+N6aTLuboKuBaJCBFpcgbHh3cYnXKqtaYGAfKaSHLMZq62J2+cHy1fWha/fkuV4e
 kCucQa7ZgsSDOzAJzmdHmlhSjdPzCOnPcnlcGdz3r1ihUbrlqiyE0NN0nSveZlyIFs
 34aiDYXjTuowbh/Kb5iPAPKrfcyco3UanxZhjTi45eBrR7fBIFTG1nNVvFDFuF+od9
 24EmWnaYJRs4QwbQd1PLJ0U/vG55+OyZa6Xow+RFdV75NCfZdypo/hUQfjC0zmGDwI
 Uh1LMbXnflWDbmP6lvO5CSgLxHcllc9gcW3HUEbxRj4th75b5gAey3JLg2PTGI0Pt7
 lIsbvHUgVyodA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 2E4F71ED51C;
 Tue, 08 Dec 2026 06:11:41 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0427D472C4C;
 Tue, 08 Dec 2026 06:11:41 +0300 (MSK)
Message-ID: <ecfb8614-4df1-4d82-b3b5-be41544b1817@tls.msk.ru>
Date: Tue, 8 Dec 2026 06:11:40 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2] virtio: compensate for incoming migration of
 virtio queues from broken stable series
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Daniel_P_=2E_Berrang=C3=A9?= <berrange@redhat.com>
References: <20261205065147.335086-1-mjt@tls.msk.ru>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261205065147.335086-1-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 09:51, Michael Tokarev wrote:
> Commit a5cff318f06c "virtio-mmio: fix QUEUE_NUM_MAX" (v11.1.0)
> increased queue sizes for virtio-mmio device for older machine
> types to 1024.  This commit were back-ported to older stable
> series (v10.0.13 and v11.0.4) incorrectly, increasing queue
> sizes not just for virtio-mmio but for all virtio devices.
> The result is that for non-mmio virtio devices with queues,
> migration from these broken versions to curren fails, since
> the destination expects smaller queue than 1024.
> 
> Instead of making queue size tied to type of device and
> machine version, we can reallocate the queue at the load
> time to match the source.  This way, there's no need to
> have fbb87b0d358a to compensate for the original bug either,
> as the queues will be adjusted on load.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5042
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
> ---
> v2: add x-cve-2026-50626-workaround bool property to VirtIODevice
>      (true for machines <11.1) to cap machine versions to use this
>      workaround for.
> 
> Only compile-tested.  And I still don't understand this machinery
> enough to decide if this is the right approach or not.  Michael
> and Dan expressed dislikes of this approach, and I don't understand
> why, - to me it feels like it's a simple enough change which makes
> migration from broken machines Just Work.
This has now been tested by the reporter of !5042, and tested by me
too.

Can we consider this for inclusion, as a replacement for

  a5cff318f06 virtio-mmio: fix QUEUE_NUM_MAX

?  If it's okay, it should be part of 11.2 release
(and should be back-ported to 11.1 too).

Thanks,

/mjt

