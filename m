Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757F8606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfc1149.net header.i=@rfc1149.net header.a=rsa-sha256 header.s=smtp header.b=uropnZuF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYozE-0006dI-Hz; Wed, 02 Dec 2026 13:23:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYoz7-0006Zj-2c; Wed, 02 Dec 2026 13:23:17 -0500
Received: from zoidberg.rfc1149.net ([195.154.227.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYoz5-0008Q9-Av; Wed, 02 Dec 2026 13:23:16 -0500
Received: from 127.0.0.1 (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by zoidberg.rfc1149.net (Postfix) with ESMTPSA id 0056180022;
 Wed, 02 Dec 2026 19:23:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rfc1149.net; s=smtp;
 t=1796235789; bh=fV7ZyJUdPz3xgXtfBywYoNi+TadxlJHrzHAX+2Wtd1E=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=uropnZuFTRhBUQoCJaAOfXh5216uMma6g0+PQTMf068h5VJyrHuQ3du1Mxy36zA/2
 YW7NgT+A2ywRmEzow7HjV8djPaxxBNDECP7ttyrPXYeF1OiMPjiuSuViBCanENHhZf
 9HoXRnJA/iqh66kIDNyMkhq5zC+20XBYCNviQAkPbHm0x2t3lKv+eiBXJ8ESPRuveo
 yz4E0X+ozzzvWBzFkuI/qyhx/mYUDdHnMOnrqnTlockgicEEp/6ugf/0iGg/vRIC5V
 HUi7yP7DwfZKn+njrGpSpGVRZggjaoRgzkOZKTluS/tNnbGxvNggVS/FmGP73EmCUX
 c+R59vD22Ge6A==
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
Date: Wed, 02 Dec 2026 19:23:08 +0100
Message-ID: <87mrqnzgmr.fsf@rfc1149.net>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

~mohammadodeh <mohammadodeh@git.sr.ht> writes:

> From: Mohammad Odeh <mohammad.odeh@exalt.ps>
>
> Select the GPIO port count per SoC. Create the GPIOI clock and
> route port I through SYSCFG only on the L496.
>
> Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
> ---
>  hw/arm/stm32l4x5_soc.c                    | 33 +++++++++++--------
>  hw/misc/stm32l4x5_rcc.c                   | 40 +++++++++++++++--------
>  hw/misc/stm32l4x5_syscfg.c                | 19 +++++++++--
>  include/hw/arm/stm32l4x5_soc.h            |  3 +-
>  include/hw/gpio/stm32l4x5_gpio.h          |  3 +-
>  include/hw/misc/stm32l4x5_rcc.h           |  4 +++
>  include/hw/misc/stm32l4x5_rcc_internals.h |  9 ++++-
>  include/hw/misc/stm32l4x5_syscfg.h        |  1 +
>  8 files changed, 80 insertions(+), 32 deletions(-)

Reviewed-by: Samuel Tardieu <sam@rfc1149.net>

