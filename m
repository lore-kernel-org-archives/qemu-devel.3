Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0813E606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 23:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=v506fQk1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXoVq-0002Hg-MT; Sun, 29 Nov 2026 18:40:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xXoVo-0002HN-8H; Sun, 29 Nov 2026 18:40:52 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xXoVl-0002XL-Ia; Sun, 29 Nov 2026 18:40:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1795995638; bh=18s3sRlbtrTYCz99snu5yt82hI1lrCbHQgRBcjdzIIw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=v506fQk12udY5FbVBWIKq3EVu6VhcaVFeSN4qmesJsg/RUP/GpBMFWVMz+Q8/N2/E
 9LRb6jbjZldjES9Iuq/fg+rSr29UWgC+pJX/GfoF50Ey0wU2gKb8j72f271goLXv6W
 WfFwODMFaspthmjFrD4YKvLlVMl097OFLsXYMrKH9uzmhNpW6skeK+l1+jv0uMYc1c
 MCoTmIi0QfTXI48cF/zGaoM0lZm9F8+sxImkuW9Fh7X/D6Bnplz7X9xI/rXhJPMKuI
 v1WbM3KuX9Shq4CuUT6kwXyvtKQtw3nbrDGOMT+LsR8VWLXMQtpDttC9dOmTtHPu6P
 BJw9givICYbQw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 2FCF01EAE87;
 Mon, 30 Nov 2026 02:40:38 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 20FA046C2D3;
 Mon, 30 Nov 2026 02:40:38 +0300 (MSK)
Message-ID: <d6a0a817-9068-417a-9cee-4e7b0c89786d@tls.msk.ru>
Date: Mon, 30 Nov 2026 02:40:38 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/i386: Reject VPINSRW with VEX.pp != 0b01
To: Paolo Bonzini <pbonzini@redhat.com>,
 Andrey Polivoda <apolivodaa433@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Richard Henderson <richard.henderson@linaro.org>
References: <20261016122113.226920-1-apolivodaa433@gmail.com>
 <050e339c-e1a3-442a-91fa-1f79aa9ae9c1@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <050e339c-e1a3-442a-91fa-1f79aa9ae9c1@redhat.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/31/26 11:33, Paolo Bonzini wrote:
> On 10/16/26 14:21, Andrey Polivoda wrote:
>> According to both Volume 2B of Intel 64 and IA-32 Architectures Software
>> Developer's Manual and Volume 4 of AMD64 Architecture Programmer's Manual,
>> VPINSRW instruction can be encoded with VEX prefix only when VEX.pp == 0b01
>> (which implies 0x66 prefix).
>>
>> Currently, QEMU allows decoding VPINSRW with either VEX.pp == 0b00
>> (which implies that no prefix is used) or VEX.pp == 0b01.
> 
> This is not just VPINSRW, all MMX instructions have the same issue.
> 
> I have sent "target/i386/tcg: reject VEX.NP for MMX instructions" (https://patchew.org/QEMU/20261031082849.1306244-1-pbonzini@redhat.com/), which I 
> already had written but never managed to send.

Should that patch (9f94fd68c89 in the master branch) be picked up for
the stable series, as this one has been tagged as?

Thanks,

/mjt

