Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E239606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=B955UYXE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf2HP-0005qv-4x; Sat, 19 Dec 2026 16:47:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf2HN-0005q9-Qs; Sat, 19 Dec 2026 16:47:49 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf2HM-0008DU-52; Sat, 19 Dec 2026 16:47:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797716865; bh=Na9Hv4WXnW7j1FrHZvwYnfi0VMloOd/UYVM17aQaoig=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=B955UYXEbwYmkjuWnH6pV1OxVluqIgovQpHZg9rE6GoSw0L/XtPEhOAghCzhhydLc
 AU4D39IH51beypbeYU89BBNy0zXlK24af29MhM22czO1ciq0EX7yk/HH4oBedhK0En
 wje7ccLaxzWzz6DQbXdrXjevjuehca5BzU3f2ntFRgduH1usrNZ8/ilVABSx1//nNn
 /uVQBQ/OvmWlzsnGiCucP36heGzhKOEZphJPyVn0lu7JRxpVnzTnVKU2G46IegS6rb
 AJPMPAyL+2TW+a9BE7QiijwxGvvwngvhfilLC8q2DMxWwb0uSfmwcRgoQ1BgVgxt4Q
 lhNb+ruSw86iQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 32B521F1A96;
 Sun, 20 Dec 2026 00:47:45 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 214D747CFE8;
 Sun, 20 Dec 2026 00:47:45 +0300 (MSK)
Message-ID: <3fe2e1c9-a0e4-4336-834f-8590255f518d@tls.msk.ru>
Date: Sun, 20 Dec 2026 00:47:45 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
To: Xudong Zhang <boxzxd@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261203174507.165714-1-boxzxd@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261203174507.165714-1-boxzxd@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:45, Xudong Zhang wrote:
> Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
> Non-secure accesses are RAZ/WI when `GICD_CTLR.DS == 0`, as required by Arm
> IHI 0069B §8.11.26 (Arm IHI 0069H.b §12.11.42).
> 
> Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69c03919c
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>

Is this qemu-stable material or "don't bother" one?

Picking up for the stable series, please let me know if
I shoudln't.

Thanks,

/mjt

