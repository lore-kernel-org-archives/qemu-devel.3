Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CAB606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfc1149.net header.i=@rfc1149.net header.a=rsa-sha256 header.s=smtp header.b=qzt2Yy2q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYp4s-0000GB-Ax; Wed, 02 Dec 2026 13:29:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYp4k-0000EY-Vp; Wed, 02 Dec 2026 13:29:08 -0500
Received: from zoidberg.rfc1149.net ([195.154.227.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xYp4X-00059a-OT; Wed, 02 Dec 2026 13:28:55 -0500
Received: from 127.0.0.1 (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by zoidberg.rfc1149.net (Postfix) with ESMTPSA id 7B8D180022;
 Wed, 02 Dec 2026 19:28:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rfc1149.net; s=smtp;
 t=1796236130; bh=DxUmtietfqBi/kaunHNuuu312vOydU4hxit6riqN7ZE=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=qzt2Yy2qYG9wTZJagVg3IGsF2fX34g5uU2WLcUHFwszI1eTQjblCYtCsQtSb0TZl1
 FTyE9ufqGO+NTw0EzhQmUswINq+O7jXVlemIgfiVWnVM1oltEeJNzaz0EXiOEAMkhL
 R9l8gtXUZoZw6xXhqj8r4QAtEWwcOtWgiAxmXj9RcfgzKXkOM0dQqK74aRRQxFZGon
 mqi/KNDb4WF2ip/vONU6Bx2d6YmXjkqVKG3RxIAM+Qiy67Gxw/KpOJ8Rk9PcldAL2Y
 qxUh0HssmmAtT7x7HV2FsN592Px5v8iq3uydE+PrU1fdrV5O5LAmSet2dqiuelo0Dj
 nzxBGfwNl8VkQ==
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
Subject: Re: [PATCH qemu v2 6/7] hw/arm: Configure STM32L4 EXTI lines per SoC
In-Reply-To: <179614176044.3824.11954491795752883939-6@git.sr.ht>
References: <179614176044.3824.11954491795752883939-6@git.sr.ht>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Wed, 02 Dec 2026 19:28:50 +0100
Message-ID: <87h5gvzgd9.fsf@rfc1149.net>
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
> Keep 40 EXTI lines on L4x5 and expose line 40 on the L496.
> Route the new I2C4 wakeup input to NVIC IRQ 83.
>
> Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
> ---
>  hw/arm/stm32l4x5_soc.c           | 11 ++++--
>  hw/misc/stm32l4x5_exti.c         | 68 ++++++++++++++++++++------------
>  include/hw/arm/stm32l4x5_soc.h   |  1 +
>  include/hw/misc/stm32l4x5_exti.h |  6 ++-
>  4 files changed, 55 insertions(+), 31 deletions(-)

Reviewed-by: Samuel Tardieu <sam@rfc1149.net>

