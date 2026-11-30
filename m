Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793AB606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fl7cU1LF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2gG-0001vs-Jy; Mon, 30 Nov 2026 09:48:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2ft-0001t6-P1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:14 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fq-0003uL-0b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:12 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67583c777abso10951621d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050089; cv=none;
 d=google.com; s=arc-20260327;
 b=OITp2rkuUiTrfHRXUK5vTtw6TWpORq/ReK3lGYATlWDRhXZqXHZHXZTKwy5a3G9S51
 Dfw23/x4bjSm9qHDqnYBvAYslKISTiqVPEJUCpQuiRioJodGuTsMGDsud6jUdYbUQOpC
 hWWmtOWznf6I8R/UjH/OYhFLDpYrN6I7newj+e6swKLeVF5OQcIJ6N5zCGL9reeo6LKo
 kzQx+cnvba7PvUg5rErMdrI3ueA7hayxLTm0zew4g9YaCcljaO2Trj+mC9zNvBTXBuNa
 8ATMsGgDTNzDc+yXI9q9KoGhGVidBA4d2o389sVHlIlgfPQaowHSLPHZb9AvFFAXvJO6
 Ercw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=qRD+DOJtOQ8CDM8AusEF4KE5QvnJhSBZtoSe0yri7cWh28RrwemsMl+2JduxS1VyoT
 SqSm3pG7JhJ9E8pvQM0VhFOm6Mu58zjmsRuibKNBT9hbAohfRv3FqiRm+G8AEMmKSfyt
 SO7cyfGX7LaMHFHmjmfYueG+bkXBlwjv0u4G2L97jolaCxjBlds1KoVnytbH3hpcWxUu
 V2KOZ6bEMMrQkzyG6WDh5LXSpNWJoXcL7VjNGiNhuyAw2Jw/JkVtZSngW3+bRhpB96a0
 goXJBywTCb3JK3BGGZLyb2a+0M2Sey41TmRWc8SX65RTTiFZOPAD+s6/zPYAMJeqRBfw
 Ny/w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050089; x=1796654889; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 b=Fl7cU1LFLYEYSgU5Zrn2C+B3kvIomRJKtqI8QxJVDe1LPPGD8jwKUMHe7Xmy2ExZ/E
 PdGAPhQb8pJ2qyFBy3yBn9D3sahQEeMdWZOPmR/Dc+eoKPZ2fidNMTC5J/R4L+snsLB6
 UHCr7pak7K2Vnc518mDbVBFHUOB3SVxa6r5obIQnPVo1RJf6/1XtywucyR5jPuOtM2Ob
 yUZq+blbh/NE24dBHyuLO0WTydtwSFhbXIZDzTwsNymD8jJknFS6czeHCHx00NQpqbsH
 ZH/Ev6KmwnQpp3YJ7wGSd1MHYNEULJmL+CDMLBa5O0FI7uh9ujP8MiQDpOPWGjSq2EdZ
 afCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050089; x=1796654889;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 b=wNWbVr06HYPYsB1nHUgqRD2YB6U5O4INUOYlrG0mVMBiOyhw3Y12rtyBMXOgvDLIaF
 wgyEZaf6DJLWsCoLtLorfxFNaDfad4m3n7nDLSL93N47XLtC1xNjysezHObdHQmnuzyX
 M3t7lXZYHHkdWfFxLUX0v8/CJim8rkvDyFOpVGSOt9csBDF7AH9S6HxNNkpfSOSVtYny
 yVZSymt6brnicVurLqH5DgekOD6N5pwfIW4eG54h1iINzhwBxb+Y1od70RcDtTiUlH1n
 0l8zx3Grf46gHbFmxu6Iq2aCLP/cJYkVsPz7LtS79xh/Je5SpmvnQ0vDWw/L2076XR66
 5WhA==
X-Gm-Message-State: APuU4Z8jjoMJjCZqqk1WEk5Adio/4qiTVfxSBOAZVpkCE9qvC91Uwbzd
 imNpGq02v0zh3jyvzTql/yp4Z4syKQe1xZbteTMWaKxb3/sBQ9fCb8f1MrOMnqu2vXlUzLvUyS/
 opxJTjvcdRw2amQ3aXs2gxrZj56Pnk6c=
X-Gm-Gg: AZFdTZecQkEX8V9d7MG6ZYdp0mczuW2l3tSAKwJkPlBEhyRelumL3pj/82g44imrnwB
 LbCqEVyjbPxko2qrDqEMhxuyq0ZrPNa3652kdW/3EHbpMNM0dkcL4ngZMtjd6DzBHN9yeyoPP79
 Gg/kRuJ9Aw1rirtVZ/0f1SxcKzA2H5uYtunj6OrY7y7pFYohD8rOu2q/RaWerLJO/tHSSGYPiLN
 bPaD71Xlk73r8zpEps3GsxuQAXO1YoLjIpcH4Dpt8kKvodOXZS0VxO2ftY4nNT+sKeN6EHZ3tEk
 Tg02Mn2t5ILigHVnGjA+sXPK3m9vnAcna8bJ+CqhyC3AwrSDrpPK9ABPDlaXjiQ/ZCrU9AaGjB6
 mC7U/EzRdJEePR2P669oXGFaJTgZ5uH8jrvGr9i7K/fPSPZbDneK8vX/E8zIOOY4kNnn8jSktjC
 nkhf4ONnCJbI4YnQ==
X-Received: by 2002:a53:a38b:0:b0:67d:bbf9:11fc with SMTP id
 956f58d0204a3-67df44add93mr9312141d50.39.1796050088300; Mon, 30 Nov 2026
 06:48:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:47:56 +0800
X-Gm-Features: Aa3M54oITHZeHTOcPdTwiXr7Fxdcxyr8cUsB-3t4v9rej_6fCXmro2MayBJN-qk
Message-ID: <CAEUhbmVL8dOn3rWBRKLNkjzNf6ed+rnUtfTgj4GtDVDH5dUKaQ@mail.gmail.com>
Subject: Re: [PATCH 1/8] hw/sd/allwinner-sdhost: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> allwinner_sdhost_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/allwinner-sdhost.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

