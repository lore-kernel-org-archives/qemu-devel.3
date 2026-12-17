Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B900A606A332
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RsbdJELI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJ9s-0001Lq-Aw; Thu, 17 Dec 2026 16:37:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEG3-0005eh-5T
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:23:30 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEFl-00074F-U6
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:23:01 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso787738f8f.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:21:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524500; cv=none;
 d=google.com; s=arc-20260327;
 b=JppZ5FZcW3UlelCqoVc4xW++3veONY3JjTbCT7odFMBHQHQ9YmHzCBOzWP51gD0V/8
 Q3SLKHCDP3fLNET+GUfVsWaLf8SIHTOp6XM48msB9gYiTNDd2HbRvXIZv+QYJeBhdh/+
 swbuDjfQrUAgqUz6xNtf1hybjfHC2OQMr7u37PejXirde6hKv2UzZ9b26tMwn7n+1dZZ
 baCuclS0JFO8FZ+FMA3jU0/dnWrozoCAoUxBQJT/rWgwutQ1a6Ta3ztan6CiYLfzFyFD
 +t2AGy+QZVRf9LmURq09wYhUWQ87lQoQWTfJBay2zo3zayCv9KQ6P8UOgBn1lMgHsywU
 dBSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pBqbjaDXtZAqPkEk7GtSY7XueKVFTh1tQwmz7vUNooQ=;
 fh=qkLImWJQZIKE/XdWA4/Rf7wXOTMe+Q9uVAGckNwVdCE=;
 b=FffNanGI1Pvqw+ZaE3QYd+I6PBJ8JvcAb0C4qpS7AGe2x2AZBK486FwkbnDOC51e+n
 wKuU0I5ubnkjYXx6VEfTVphE2rNvEaFY7mXZhGJr8X/3tJ8YVjQeyH7Jm29IQbBfhT6F
 GBqum0w7K89j57tbESy4xXJls5l357QXEbns+2BP+GH9yGtrNz56App9mjxCR9T3vSnM
 FCxmWpOk5XYQyvpvaVlbm5wVdAb70uVnYjq/SWQmS0ienb0BkJreUl9UF68oT+bP/9z3
 Z68OfVTxRKMQXxSd3L/eMsMO5PhUZKeBpKsJzLMx7Tt84piv0f8DUh4kvS6Z6sRjhLFH
 5pCA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797524500; x=1798129300; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pBqbjaDXtZAqPkEk7GtSY7XueKVFTh1tQwmz7vUNooQ=;
 b=RsbdJELIQwubeqqMq0O2KmJknqWt3Oag+Q9UGefTkw6JfIVAv4IJNLG1G7ICSob8fU
 vMEprkP5f6mTP5b7yCdvpuZgBPC8ABJx0nHaCci48KfvQf70g1x1p1JeevPcDY7qxzde
 x9KamNDbjM8szyv/CKq/GB/714wgZFBLzstbnbimOuZ7fs7apxdM9KnO2kJmNcwv7M2D
 X2ossNxAsrAM4V+YFAiWcA1gaa5czCi+dwmSfxkg/+3JaLYyylOochysogtuQwyq7WXe
 fTA55HBm4Ubfqr5TAzbH0L7BNEsFRW7puyvdYmy/4Eovr2YQr8miSKBAxkCjZKxz2z7r
 6CYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797524500; x=1798129300;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pBqbjaDXtZAqPkEk7GtSY7XueKVFTh1tQwmz7vUNooQ=;
 b=ola2EVXJJg1RKikuHqdroZgDZ9osDFEw0HB4uIUtfBljk3cqF5uIHmohwyEUosJBBF
 UmffeRJtka5g5i9uNAOnSPpZZL8aU0cTQA7otQrvRpaNyHR0QZTnCxR3Xs5s4VOGAuC5
 GXBC+cFOce+N1KYBBoFCywfFkMHUXew52pMPpv4mSIbDsprv9+muw2LB6U8xiufhbfzQ
 QORgApuhuc4e5BojwTOLxtXFQfqOQidFAbFY4GvLaC9bq64Y2BdKrLuS/g8mqlCM36i8
 cyQV0XAZj2mHO1Be1KflQSozC2eACcPdXJuSU7hrVazjpTib3SKtwY/GkdVsoHW7BnR/
 50zQ==
X-Gm-Message-State: AB4q+uEYyKhveG1gYrZIywJegPfxEmzyopm0q77VX2/p2Yq4PLPOH+aP
 Zo1jxtycLbKqnaqW7pWpFl2P6++iznU8ZN8hR8lqftgbpgzRVna42p8wVIFUOceQ48ms4oa0YTr
 A3ADuCXelm/qZ1izNHPQ7DoHl7aiDIMoxsmdGfQd7iA/cLO3qnVPc
X-Gm-Gg: AZFdTZf8jakut5cruGERdeUBUHyA1z0PTEEFON1QIlfNS3N7eHZp1LbjJV9HCbqArTI
 LWu1gQkwDG/vi8GjhkqR7fdGiQiZ5e3A2/8G0Jos133peJiAlESZWYgXZJtgkX8VEo9eVxIV0tZ
 42iSzdRxhER/mFYKV/KDJNV1azHIw+CYNw3ZPF6wAwY+uMKFQ37lFpnSkS4ePrwO2o/AfEVg8b6
 EmrLs+4bf+Oazlsm9JWh4dU9PcV8iv8mWhd8lGF+/8blBFIGVePYWYvpcpTHwdCieqGIfWmMeRa
 QobV8glwtD2JFNCLtCzOqa4UYm/iK6gbnuUvnAhIa8TGXaPHfJB8KrcPvKWy+bPLQtCW1ov1XtZ
 jJNH/swKubBdPtyr28g2PB8Z/+BQuxjUKBK1lsmLl7K9hoc+IXaGqFo6vjonS7qhP
X-Received: by 2002:ac2:51c6:0:b0:5c1:4bbc:45d2 with SMTP id
 2adb3069b0e04-5c55aee7b3fmr737593e87.17.1797522667773; Thu, 17 Dec 2026
 07:51:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261013124649.194808-1-alexander.hansen@9elements.com>
 <b0b7b17a-65d7-413e-98bd-3beb76ec1636@kaod.org>
In-Reply-To: <b0b7b17a-65d7-413e-98bd-3beb76ec1636@kaod.org>
From: Alexander Hansen <alexander.hansen@9elements.com>
Date: Thu, 17 Dec 2026 16:50:56 +0100
X-Gm-Features: Aa3M54rcfy-P1pSccw2c5zpg_6r_TbWefRW_9NybjIvxxNH7oDjc40bcPho7PvU
Message-ID: <CAEr1sMsAB8fcmq6QqLZGToaRa-vB-pE1+OUsRpRe6m4_Fw8VLQ@mail.gmail.com>
Subject: Re: [PATCH v8 0/5] initial support for yosemite 4
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Cc: qemu-devel@nongnu.org, eblot@meta.com, titusr@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=alexander.hansen@9elements.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Do., 5. Nov. 2026 um 08:03 Uhr schrieb C=C3=A9dric Le Goater <clg@kaod.o=
rg>:
>
> Alexander,
>
> On 10/13/26 14:46, alexander.hansen@9elements.com wrote:
> > From: Alexander Hansen <alexander.hansen@9elements.com>
> >
> > compared to v7, there is now also partial support for PCA9544, which wa=
s
> > needed since it's apparently in front of the FRU eeproms [1]. Previous
> > versions of this series did not account for that because testing was
> > done with a downstream image which had patches still applied [2].
> >
> > This updated version should line up with the dts [1] and work with an
> > unmodified yv4 image.
> >
> > References:
> > [1] https://github.com/torvalds/linux/blob/24a19b953e2a3d0ea5a8c4951a0a=
b8f32720c907/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-yosemite4.dts#L59=
7
> > [2] https://discordapp.com/channels/775381525260664832/8678203904064225=
38/1541811213988528128
> >
> > Alexander Hansen (5):
> >    hw/i2c: support PCA9544
> >    ast2600: yosemite4 initial support
> >    ast2600: yosemite4 functional test
> >    hw/sensor: MAX31790 support
> >    hw/sensor: support MAX11615
> >
> >   MAINTAINERS                              |   2 +
> >   docs/system/arm/aspeed.rst               |   5 +-
> >   hw/arm/Kconfig                           |   2 +
> >   hw/arm/aspeed_ast2600_fby4.c             | 292 +++++++++++++
> >   hw/arm/meson.build                       |   1 +
> >   hw/i2c/i2c_mux_pca954x.c                 |  88 +++-
> >   hw/sensor/Kconfig                        |   8 +
> >   hw/sensor/max1161x.c                     | 314 ++++++++++++++
> >   hw/sensor/max31790.c                     | 508 ++++++++++++++++++++++=
+
> >   hw/sensor/meson.build                    |   2 +
> >   hw/sensor/trace-events                   |  22 +
> >   include/hw/i2c/i2c_mux_pca954x.h         |   1 +
> >   include/hw/sensor/max1161x.h             |   7 +
> >   include/hw/sensor/max31790.h             |   7 +
> >   tests/functional/arm/meson.build         |   2 +
> >   tests/functional/arm/test_aspeed_fby4.py | 101 +++++
> >   16 files changed, 1349 insertions(+), 13 deletions(-)
> >   create mode 100644 hw/arm/aspeed_ast2600_fby4.c
> >   create mode 100644 hw/sensor/max1161x.c
> >   create mode 100644 hw/sensor/max31790.c
> >   create mode 100644 include/hw/sensor/max1161x.h
> >   create mode 100644 include/hw/sensor/max31790.h
> >   create mode 100755 tests/functional/arm/test_aspeed_fby4.py
> >
>
> Since the device modelsare rather complex, please separate the changes
> in two (or more) series for the reviews :
>
>   1 - sensors
>   2 - machines
>
> There is not much point in adding new machines types (we have tons
> already) without the sensors and tests. So sensor should be reviewed
> first.
>
> Thanks,
>
> C.

Sure, i can start off with PCA9544 since it's required to even start
with the yv4 and focus on a small series for one device first instead
of sending many patches for various devices.

Thanks for the ongoing review and guidance :thumbsup:

