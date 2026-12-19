Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4AE606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=hEMbfYDt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf27k-0003ob-AC; Sat, 19 Dec 2026 16:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf27h-0003nn-Uv; Sat, 19 Dec 2026 16:37:49 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xf27g-00089E-0R; Sat, 19 Dec 2026 16:37:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797716255; bh=LQiEB+udPl8OoDS+qdysRfLezLqVcmv/1FcanOS+p+E=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=hEMbfYDt/JzxpFy0phBFLV48Y9vocg7+Y7GiL/Sj1z5NheIW4L9RdF3OP59xbGptc
 gJKOXTU9QEvOpjzOnGFZdPdaYeqWAXafEnJe9pgIiLsyjXKWN4ynOjIbjR1fcpBqaV
 ydrHGWSfzp23xUH5zZEGjtw6QG7bwTelnU7nl3QVRvfDPdnIVhd6GX/67ohsVmoQ++
 3UrqyVdbE5/mD+PbPJJ1inxWrIsn/mfGkDJquiZ4x5fpKpvLuJwxUM098lEeU8IfaY
 qDNkeWphXraxYA5rX/L42f6a8MUqHVZ8iv7CVolNabJ7090a8sqPZRPwNpTuV6Qe4c
 bIGsFbTpzU+zA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4145D1F1A8D;
 Sun, 20 Dec 2026 00:37:35 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 306CD47CFDB;
 Sun, 20 Dec 2026 00:37:35 +0300 (MSK)
Message-ID: <8fe58366-df69-44d4-8c3c-d7b6b89e8716@tls.msk.ru>
Date: Sun, 20 Dec 2026 00:37:35 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not
 implemented
To: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261207173529.4422-1-root@wjsota.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261207173529.4422-1-root@wjsota.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 20:35, Solomon Tan wrote:
> According to the Arm A-profile A64 Instruction Set Architecture,
> the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> neither FEAT_SVE2 nor FEAT_SME is implemented.
> 
> The feature test for these two became aa64_sme_or_sve when
> DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> still use aa64_sme_or_sve2.
> 
> Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> Signed-off-by: Solomon Tan <root@wjsota.com>
> ---
>   target/arm/tcg/translate-sve.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)

Should this be picked up for stable 11.2.x perhaps?

Doing it now, please let me know if I should not.

Thanks,

/mjt

