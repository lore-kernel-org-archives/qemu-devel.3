Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1100B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfc1149.net header.i=@rfc1149.net header.a=rsa-sha256 header.s=smtp header.b=F8HVG0y9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxn3-0005gN-NS; Tue, 08 Dec 2026 11:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xaxn2-0005fS-6q; Tue, 08 Dec 2026 11:11:40 -0500
Received: from zoidberg.rfc1149.net ([195.154.227.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sam@rfc1149.net>)
 id 1xaxmx-0006kF-St; Tue, 08 Dec 2026 11:11:39 -0500
Received: from 127.0.0.1 (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by zoidberg.rfc1149.net (Postfix) with ESMTPSA id E601080028;
 Tue, 08 Dec 2026 17:11:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rfc1149.net; s=smtp;
 t=1796746291; bh=od666BPqMrUx/c5YhCRVkorxpk7Xq49QhIFIMGYtRTo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=F8HVG0y9ic4cCCCiYYW7qKZpL5D1cC3Pc94//gKenE5dWRn5SrGFCtkKLsEPqEgqo
 fyjto8EtbIaEmA5VGTTDDQQpRpj30HZi9Cs4dJj5WwT+QjuDC2O9+JGTOn2l1IS0pF
 Ma1fudXC2wrSM7Pnbe7uYYu7a+Lzkywj6tQHn91oS9vW8s0y91dIva0FpOfglGF1h1
 CiUlk63GNOsq2Le7f6z2Ua2Lqsff5TKsemstm0ZRKXFKK+tbp3KJ2a4O/EbrD+mA//
 WwwhFjyT30kUOa1+Q7eU08X2AWAxQnTbsv7hbNr8aph2cUan5B4rXTnadGr1Cn5kE5
 5lgPuQMJhnYEA==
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
Subject: Re: [PATCH qemu v3 2/7] hw/ssi: Add STM32L4x5 QuadSPI controller
In-Reply-To: <179674460733.22433.6969676084491424800-2@git.sr.ht>
References: <179674460733.22433.6969676084491424800-2@git.sr.ht>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Tue, 08 Dec 2026 17:11:30 +0100
Message-ID: <87fqw792h9.fsf@rfc1149.net>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

~mohammadodeh <mohammadodeh@git.sr.ht> writes:

> From: Mohammad Odeh <mohammad.odeh@exalt.ps>
>
> Model the STM32L4x5 QuadSPI controller indirect read and write modes.
> Wire its clock, interrupt, and SSI bus into the STM32L4x5 SoC.
>
> Ignore MMIO while the RCC clock is off and keep transfer state.
>
> Automatic polling, memory-mapped mode, and DMA are not implemented.
>
> Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
> ---
>  MAINTAINERS                        |   1 +
>  hw/arm/Kconfig                     |   1 +
>  hw/arm/stm32l4x5_soc.c             |  17 +
>  hw/ssi/Kconfig                     |   4 +
>  hw/ssi/meson.build                 |   1 +
>  hw/ssi/stm32l4x5_quadspi.c         | 690 +++++++++++++++++++++++++++++
>  include/hw/arm/stm32l4x5_soc.h     |   2 +
>  include/hw/ssi/stm32l4x5_quadspi.h |  51 +++
>  8 files changed, 767 insertions(+)
>  create mode 100644 hw/ssi/stm32l4x5_quadspi.c
>  create mode 100644 include/hw/ssi/stm32l4x5_quadspi.h

Reviewed-by: Samuel Tardieu <sam@rfc1149.net>

