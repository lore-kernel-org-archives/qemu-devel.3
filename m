Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645E3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=wcuu2WSE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJqz-0002t9-TV; Thu, 17 Dec 2026 17:21:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEXy-0001AQ-3r; Thu, 17 Dec 2026 11:41:49 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEXg-0000DR-Gf; Thu, 17 Dec 2026 11:41:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797520774; bh=9J2KooF6/z968c0OuzK1kfX6vNVhRm/SIxQipDG0AIc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=wcuu2WSECzLig15cSjTR9iY8L43AsrkwElc+BvxjES0qnrWLfr1KFxD+WSKXkic2N
 pm+gyfCkmKoB/t2whKVU9FE20uBZf+Xy908vgMhHW5VmgIzHZuSgx3qh+a1H/aWlPA
 G167sI/mJPdeot6y0jyE2DwfpXRfBDorchdUirph25VCmVq6/Bsv1q94dhOkX6U0sP
 2TQl8/jO238GgH0zkczHyggbIDmo7KPno01CKzcNRbZK+EdNASRvur99bDAjWq3nyZ
 20fCMmgPONVi7Vs/SZbtrbQFkKUgOWL4GTY3b2+aD9oXqb6/7qZ4PCet8Is3yOFacC
 vpkK1UbJti2Fw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 201711F09D4;
 Thu, 17 Dec 2026 18:19:34 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 019F547B76A;
 Thu, 17 Dec 2026 18:19:33 +0300 (MSK)
Message-ID: <186e3b24-c797-4f87-ab90-9a8d88d5a3fe@tls.msk.ru>
Date: Thu, 17 Dec 2026 18:19:33 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] hexagon: qfloat fixes
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
 <6ace210b-07fd-4b14-a896-99e5a514c767@tls.msk.ru>
 <073ae009-30d7-44bb-a320-e8baa46bd4c4@oss.qualcomm.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <073ae009-30d7-44bb-a320-e8baa46bd4c4@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 18:16, Brian Cain wrote:

> Sorry about that - I don't know if it makes things easier or harder for you the way that I did it. But I omitted -stable for those because they're 
> "only" test cases, thinking of minimizing the content being applied to -stable.

There's definitely noting to be sorry about here.
I tend to include the test cases when it isn't
too much work - because this way we've a way to verify
it if actually works in stable series too.  The prob
is not about the number of changes but about having
some minimal way to verify if it all works ok.  And
the tests makes that more possible.

Thanks!

/mjt

