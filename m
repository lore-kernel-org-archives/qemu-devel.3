Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60BC606A339
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=YgUc2N/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZYgi-00081I-14; Fri, 04 Dec 2026 14:11:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZYgd-00080u-Jd; Fri, 04 Dec 2026 14:11:15 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZYgY-0005RB-WE; Fri, 04 Dec 2026 14:11:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796411457; bh=ZRkjLud0tu5eSvQCFjQlgEqSsvloEnqB2VwugkUzQTM=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=YgUc2N/luFlBlmc/WjDwjWiUm2B5s2P9K9OgK4E/dYpd8TxynBtRhmXp9KCZ/x81X
 rJk0+KZaVxmPQ1NGFvVl3ESMIazqPro0WwlnPwmJiR2kldJAm1EfpalKgyMLFp5C2V
 geeBj7n/u6PuEIn4XxojGqqHX5bzkntl0MZLtR405KdU+KI/PrDN/MZVStaj6Rzt8d
 EYQusksSBrBULT12k4VaCMWMyQcP+6zoSFbBL4uipNFRXNsmF7epRLNFG8sOUdIzoL
 aFXbY5EUTKOyhbMVIOS1dC9qFSyZ1A7F4JUNwHTNZj5eFTXOwW7jHYfLe+yVEP2z0N
 1J3KeLq08HICA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 1280D1ECB3E;
 Fri, 04 Dec 2026 22:10:57 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E7FFA470CEA;
 Fri, 04 Dec 2026 22:10:56 +0300 (MSK)
Message-ID: <1eb2c708-5c5d-4aeb-883b-a3124d3d5639@tls.msk.ru>
Date: Fri, 4 Dec 2026 22:10:56 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] virtio: compensate for incoming migration of virtio
 queues from broken stable series
From: Michael Tokarev <mjt@tls.msk.ru>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
References: <20261203131137.3127943-1-mjt@tls.msk.ru>
 <20261203085900-mutt-send-email-mst@kernel.org>
 <7e5cbb67-ef1e-4316-b41f-73d30edd85e1@tls.msk.ru>
 <20261203091800-mutt-send-email-mst@kernel.org>
 <08181e3e-ba4a-4768-b0d2-e7d9984f6aed@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <08181e3e-ba4a-4768-b0d2-e7d9984f6aed@tls.msk.ru>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 17:40, Michael Tokarev wrote:
> On 12/3/26 17:18, Michael S. Tsirkin wrote:
>> On Thu, Dec 03, 2026 at 05:08:29PM +0300, Michael Tokarev wrote:
> 
>>> But yes, it was my first thought too, to limit this to some
>>> machine versions (11.1 and 10.0), or at least to <11.1.  The
>>> only prob is that I dunno how to do this properly :)
>>> I have your example though, and can try to go from there.
> 
>> Compat property, as usual.
> One compat propery for *every* possible virtio device?
> Which ones would it be?  The ones who calls virtio_add_queue()?
> 
> That's why I'm asking for some help/assistance here, as I know
> almost nothing about the whole thing.  I learned how compat
> properties work - the basic principles - just yesterday :)
> 
> But anyway, I'll try to go from virtio_add_queue calls in 11.0,
> for now, to see how it all will look like.
Ok.  I wont able to learn principles of qemu migration and qdev
stuff in time for 11.2 release.  This small change requires learning
much more than it is about to fix.  Unfortunately it turns out I don't
know even the very basics of qemu.  Apparently I shouldn't be doing
any stable releases with this lack of knowledge.

I'm sorry for the mess I caused.  Let's not repeat it or make it bigger,
until I can do proper maintenance (if at all).

If someone can step in to maintain the stable series, please do now.
I'll write a separate email about this.

Thanks,

/mjt

