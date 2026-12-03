Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1943B606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=b5I/9NvC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2eJ-0003RL-Bb; Thu, 03 Dec 2026 03:58:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ2eH-0003QZ-1O; Thu, 03 Dec 2026 03:58:41 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ2eF-0005XK-GM; Thu, 03 Dec 2026 03:58:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796288316; bh=jYIaxhUCAIxetfQ5MPvZkuz/U44cJCE8zPwEav/DK/Y=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=b5I/9NvCVz5jqK0Ihv/TqZ5mIlgTX0l5EbJjcBNs38swmyT+eTsJL1jbEnk5G+2pI
 H9qmUdK+U+qnvjQ3rGRSTPY7KJ/CyM7fTGmSV5bElrDyA/1BEwYUQnAelMsp1/RIJY
 UzlAPZdw/Et447a+Qo+4q1a5wy2yi9OUxO0xCUETOV1HK05SodVoofanSU0xl2hJPy
 Rl7em4EAXLzua2Qx9+lQCvZYJBx20XVc59x1JcJ4SK/3vN4RbqcUa/sNyhoR+qh7pn
 0joWOWGRN0z2wA4vuPCtIQnMojmdD8L+Y+mLHQiJc/BSu5Ssiq+pcKObRBhrZJcbGi
 UwwHrUJjtFMJg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B2A381EC4BB;
 Thu, 03 Dec 2026 11:58:36 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A5CD246EB0F;
 Thu, 03 Dec 2026 11:58:36 +0300 (MSK)
Message-ID: <d340037e-5324-4aff-8ad2-47db59bec05f@tls.msk.ru>
Date: Thu, 3 Dec 2026 11:58:36 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/4] Hppa fixes patches
From: Michael Tokarev <mjt@tls.msk.ru>
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: "Kirill A . Korinsky" <kirill@korins.ky>, Helge Deller <deller@gmx.de>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261201232154.3178-1-deller@kernel.org>
 <58d3179f-952f-4ee5-9106-4bddd3c8db89@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <58d3179f-952f-4ee5-9106-4bddd3c8db89@tls.msk.ru>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 11:56, Michael Tokarev wrote:
..
> the effort to back-port the first 3.  The main omission
> seems to be
> 
>    508cfc77153 target/hppa: restore lazy FPU context isolation
> 
> which, when picked up too, makes everything to apply cleanly,
> and this one feels like a bugfix too.
> 
> Or do we not care about hppa in stable series, especially in
> older stable qemu series like 10.0.x?
Or maybe it's the other way 'round, and we should pick other
hppa fixes too :)

Thanks,

/mjt

