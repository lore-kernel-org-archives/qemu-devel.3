Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B398606A687
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfc1149.net header.i=@rfc1149.net header.a=rsa-sha256 header.s=smtp header.b=bb3LF0dW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYp9y-0001Pw-GM; Wed, 02 Dec 2026 13:34:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYp9q-0001OM-QP; Wed, 02 Dec 2026 13:34:24 -0500
Received: from zoidberg.rfc1149.net ([195.154.227.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYp9o-00037G-RQ; Wed, 02 Dec 2026 13:34:22 -0500
Received: from 127.0.0.1 (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by zoidberg.rfc1149.net (Postfix) with ESMTPSA id DFB0180022;
 Wed, 02 Dec 2026 19:34:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rfc1149.net; s=smtp;
 t=1796236458; bh=EG8xGTsLfJhlxm/ZwGLWA/nCNRmDAMCHGGePhycDa3M=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=bb3LF0dWO2Bks7NO1TWPpTtUCW/qG0RmUaHZk/RwQe/3ABTFjpCRhstPg5f7Kb5eX
 L/doQch+bFYPeA/GnUrZp5P61QZPGm60Yafj2yHxucMJUJqnX53hpvutKKvbeMGJbD
 fCF+7BE9fae1wfJDPjYe4sQl0hv7fVs2vKQNRxDE3R3oKU1LZNFTb5D5E+/Das5F3J
 mRfJOyosw1//IdY1y+Hlli2mxbuTuv1fdRa17Xj6XIXI46ZOG0bWE6WwLTe/rlU5qj
 griSstwCeKG33ZvBXWISM6yVw0/IvHR30zRnGQfbzsbtlqfxhm8vTiwb6x75RW/D2J
 XHeX8SQEXC8yQ==
From: Samuel Tardieu <sam@rfc1149.net>
To: ~mohammadodeh <Mohammad.Odeh@exalt.ps>
Cc: qemu-devel@nongnu.org,   Alistair Francis <alistair@alistair23.me>,
 Alexandre Iooss <erdnaxe@crans.org>,   Fabiano Rosas <farosas@suse.de>,
 Hanna Reitz <hreitz@redhat.com>,   Kevin Wolf <kwolf@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>,   Paolo Bonzini
 <pbonzini@redhat.com>,   Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,   Ramzi Qaabar
 <ramzi.qaabar@exalt.ps>,   Sara Touqan <sara.touqan@exalt.ps>,   Sarah
 Younis <sarah.younis@exalt.ps>,   qemu-arm@nongnu.org,
 qemu-block@nongnu.org
Subject: Re: [PATCH qemu v2 5/7] hw/arm: Add GPIOI to the STM32L496 SoC
In-Reply-To: <179614176044.3824.11954491795752883939-5@git.sr.ht>
References: <179614176044.3824.11954491795752883939-5@git.sr.ht>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Wed, 02 Dec 2026 19:34:17 +0100
Message-ID: <878q27zg46.fsf@rfc1149.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=195.154.227.159; envelope-from=sam@rfc1149.net;
 helo=zoidberg.rfc1149.net
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_CSS=0.1 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

~mohammadodeh <mohammadodeh@git.sr.ht> writes:

> --- a/hw/misc/stm32l4x5_rcc.c
> +++ b/hw/misc/stm32l4x5_rcc.c
> @@ -643,7 +643,9 @@ static void rcc_update_ahb2enr(Stm32l4x5RccState *s)
>      /* DCMIEN: reserved for STM32L475xx */
>      AHB2ENR_SET_ENABLE(ADC);
>      AHB2ENR_SET_ENABLE(OTGFS);
> -    /* GPIOIEN: reserved for STM32L475xx */
> +    if (s->has_gpioi) {
> +        AHB2ENR_SET_ENABLE(GPIOI);
> +    }

Nit: this should probably be moved after the series of AHB2ENR_SET_ENABLE(GPIOx) as to keep the code ordered.

>      AHB2ENR_SET_ENABLE(GPIOA);
>      AHB2ENR_SET_ENABLE(GPIOB);
>      AHB2ENR_SET_ENABLE(GPIOC);

  Sam

