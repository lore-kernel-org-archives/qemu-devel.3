Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854DC606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Fqdkt2FK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYANR-0003Cd-Pm; Mon, 30 Nov 2026 18:01:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYANE-00038h-QE; Mon, 30 Nov 2026 18:01:32 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYANB-0001oO-Qw; Mon, 30 Nov 2026 18:01:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796079676; bh=wEza/nUihaWlOOsX3XlMZo1SxZj9kWOUhfqRoNxxgvU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Fqdkt2FK63vh6MhlS8JSOqR3puRA5vL7qAEAu3ZQU5ZSgm6X5xACODFt93XIjoWGB
 UPeZneFgSRMSaFUwecNvTYRbw9ln4vbjiV2ip5UydD8aJ542v480VKlWLHJlR82oG0
 oHo9cH8Cx/T6f24VgSngBvuEW08v0jOJ2DLQ0Y+5AnP/89MQvamFvfmTajW3rjISWj
 W31+wFD4FR9aibTZiIkvLDhXxNnAoNNk3Je2QwlVMjiBV7BE0Vnk5kdyqJOszOIDsi
 pN35c2qhj2fO7j8OQ2N5B+HMpBg5aFaYNkMSVUe3DF/6HQdpSoa2pJfpzWyaGIeBMY
 mpkSkqAaDObTg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id C66231EB36F;
 Tue, 01 Dec 2026 02:01:16 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id AC07746CC52;
 Tue, 01 Dec 2026 02:01:16 +0300 (MSK)
Message-ID: <a7ae039a-5775-4ca7-9044-ee6e6fbd48ba@tls.msk.ru>
Date: Tue, 1 Dec 2026 02:01:16 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/i386: Reject VPINSRW with VEX.pp != 0b01
To: Andrey Polivoda <apolivodaa433@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel <qemu-devel@nongnu.org>,
 QEMU Stable <qemu-stable@nongnu.org>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261016122113.226920-1-apolivodaa433@gmail.com>
 <050e339c-e1a3-442a-91fa-1f79aa9ae9c1@redhat.com>
 <d6a0a817-9068-417a-9cee-4e7b0c89786d@tls.msk.ru>
 <CAGscdFu7H_dPJtXvcNvVLpqiTeD9Roo_8dnj8g6cWB2+xVRXew@mail.gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <CAGscdFu7H_dPJtXvcNvVLpqiTeD9Roo_8dnj8g6cWB2+xVRXew@mail.gmail.com>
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

On 11/30/26 08:16, Andrey Polivoda wrote:
> Hi Michael,
> 
>> Should that patch (9f94fd68c89 in the master branch) be picked up for
>> the stable series, as this one has been tagged as?
> 
> Yes, that patch in the master branch contains a more complete fix of
> the issue than mine and should therefore be picked up for stable.
Right.

And that change has been Cc'ed qemu-stable@, and is already part of
the latest qemu stable releases.  I lost track of this one somehow.
Sorry for the confusion and the noise.

Thanks,

/mjt

