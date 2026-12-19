Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0455606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Hj96BYwH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf2B4-0004Uk-SE; Sat, 19 Dec 2026 16:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf2B2-0004UD-TQ; Sat, 19 Dec 2026 16:41:16 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf2B1-0008Vg-C0; Sat, 19 Dec 2026 16:41:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797716472; bh=7fy7yir29RVF1vruT7G7vCFeEQMfsExrzAkbYHfqo5E=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Hj96BYwHFDhdr6vT909uQlDbPWFGaIETJCtV1fQJc9SmFJpxrkYNdq5xWUF4ibF4C
 fF+T087T+1I6Z810NPFfUb8YPZdDrVrdlD9/LZrYFfYXpJG63qvzj8K/J1DSYkcV+P
 J3CDcUVfyDrP6QQYFREAlEEvmNJca/Yku1EIShRyl+wV8kJ/Y9/RBAVTK0RFDJ/NGA
 c5M3BEmxMUNC3T9DTmglAZEZwgfHeuF2YrWTg1ltFJ3eBfG9Fwg6hK6yvhq6EL2sPG
 na9me/8/EPSMRZz2zXLItL7R8KFFZwnxZX+vrZwWcxnwRrvJVDDSni1IuEFslD9197
 oiugUCxdTnKLg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 7762F1F1A92;
 Sun, 20 Dec 2026 00:41:12 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 5C42647CFE2;
 Sun, 20 Dec 2026 00:41:12 +0300 (MSK)
Message-ID: <0f5f8805-bf83-4939-8ee3-df20b5b6ddef@tls.msk.ru>
Date: Sun, 20 Dec 2026 00:41:12 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/intc: gicv2m: disable KVM integration when not using
 KVM
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261130204811.60370-1-mohamed@unpredictable.fr>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261130204811.60370-1-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 23:48, Mohamed Mediouni wrote:
> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> 
> Fix an issue where KVM's irqfd code path used
> despite KVM being disabled.
> 
> Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   hw/intc/arm_gicv2m.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)

Ditto for this one, should it be picked up to the stable qemu series
(or maybe this issue isn't relevant for stable, provided it existed
for more than a decade).

Anyway, I'm picking it up now, please let me know if I should not.

Thanks,

/mjt

