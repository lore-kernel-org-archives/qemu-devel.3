Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A79606A687
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fycD9J/R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2hC-0002j3-9a; Mon, 30 Nov 2026 09:49:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gC-0001xD-S9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:36 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gB-0005cK-19
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:32 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-679a2b5fe87so9441999d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050109; cv=none;
 d=google.com; s=arc-20260327;
 b=QkmGOUXNsh9lhKym5hS02hIVJ5eQIwcfIgGdVs2Flw5kKj9L3ndtv3Zzlp1/ulZTPr
 p/6sFkE4qQsY6mR5egJjY80ac1F1hxmC4MRdMCgGPgAx+2h8DKlPbMpi9OftfHbhUSz8
 CrpQ8AQT4m+MrZZxkvvX9dsU/MuW3koX+2nwSTHgJEV05AnT/OVgrg4M7xlv23Y+J6+7
 C0/4xoUJOtm7h0Q5qvx+UfdRRV/kgOndwha7AVekTAOjqO2ZNY4CtDwbbrGA5WDjW65p
 7GvbdREBUub1OSkUN3NVD9fr6WfBoPbBtztW6SQefJkqqdQA4i1s+mYsoEm29FLnLRvM
 6ljw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=cTmwiy2nmxm7GtYEMxxx8ptlW0xaZYu1c1WqXNC/u79GLOHrxrghnYBVhrSFnjX1cf
 qgFMLJW3Y+apAtasMANqC4oJQDFVpxmj7Y/se25LT+U/cmcNUD+qej56rJMNOGUjuLfP
 ST4f2V/hK7yZq+kaceoR5F1mDXpEyWJkmgICJbFrx0dkCtjPE0FTVq+LYBb4P+Tu44lp
 50gOjblALesMNToa+uWiiDh7sE5oJPHq8BP5L8Rlp08J53wKznjb8nBfAqm5m9X24caT
 ztVQrRhGNNT2ug3npArHHbQkOkLjaac0Z8qbEceJLuLWEG9KizBGnfXY11KaJTxjrsB5
 SYnw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050109; x=1796654909; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 b=fycD9J/RpgCL/cg9nF1AHFAgnZsH6kMc16n9lm6WXDeLR2guzTyp2zDh6DMEhO/a3M
 0o9vQw8cJNkyMHOvxetHvFGiSz8pLN5dYsIKcQkgbfvRjUtjE/B6Xdh0TMb+dOOWU/4P
 tbuQRLTFHdPw43n+Zpk/eR8S2ykNhHFbdZbLaCBqJDL89lh4sjwzqzj20AvBD971yqB4
 YFmeXfvxh+5PzNbniYJPlfBjJf1H6LqI/NF+5gs2X3cguKHm//ip+iknEezsxPIghQAA
 vJQhdENDPMzk1LeeyVbLp0vuSk3Q6zS/DXOWNCfqYlPtemQdUmCuzVEwTboVeoEoObtp
 DHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050109; x=1796654909;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 b=FnTWmgi+zxY1113PAs2CpDLXhnmme7QEOhmbC5wHyygN6iAjuGSocpktm0p2AwsWZS
 6e6VVz3BwXq9Q8o8oJkzBFRIIjDCkN5vH+lDwtlnNJ7EVafqD6yPkrUAGGLKJmWYF0+k
 u1cGS5Mwtqi7EJfGlvOzt3B2Wajka0CaajexYZgNSqX2frirFlBQg8zOwT2ISP8e1Z8M
 NI7EvQJHplqkyZ+Xi9lb25QUuorPTvNyNF7d19axEWHGQOymyaIcYpI9BIp5VYpG/Teq
 uaiMGaS8wRMehEDevklj/b98K1Ggp9RkVft+u+5nkPavS1UhoHub8Bw18UKH66gc9jOl
 7Vcw==
X-Gm-Message-State: APuU4Z9dhs/dySWdPLDF5e94EdmY3CvJC9wnH8nSIPgW7iDkIIjBl99K
 IcRhlLZvZC/iIbcya0mf1uoCKZEbzj3ROWLnfswnw1GMeomj6ea36Viv1EjxUbNkynTYs8Us1oM
 bVjTQq6apEm32YUfMdh3EolMWZqE411Y=
X-Gm-Gg: AZFdTZcaoCCejE//SIn3HKwpY9OIod1HyCXWa+7XrlvD3CtUyShBWXHeR+7Ru6qotMR
 6u8Qh01LY2/D0uYzK8ez+7A8WHnzbMifXv6v0Reviqi8WydOi3eaqJQTR9OgBF6Yx3rOb/BtiLh
 QWtbIbbkWC4P86ObEW/g6rlFGQkT05qHoUPvFxdo9DnQFuQ2kyE6dCVB36gEbfU/bXFCFy5X0Y5
 Z3ckiAEbHZ+ByGVQtfp1atDQU376HmQZdsdkef0Ab0/OoZ1U+Y14yNaHgCDwl5tHI+zZHQgXhLa
 zkETkFyHGSCiHlkTdeU6nBe5daaZMw0+EQdwLBFOUcI90kj88Mmq7RvpuzGmzWHrUsES8jMCptk
 ZTuMG361mLsvOR9q1o8gQYFyym+zqu+5s28HuncLv7+OmSflkUSnYuwAWw/n1+ZQa08w=
X-Received: by 2002:a05:690e:a4f:b0:679:8f04:229f with SMTP id
 956f58d0204a3-67df4559712mr11805156d50.161.1796050108996; Mon, 30 Nov 2026
 06:48:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-6-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-6-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:17 +0800
X-Gm-Features: Aa3M54qbJm7ORiuJOvNAfgAy9xMIGyro9jJsN0dl74F8nUmYTNgKinrUGqqyMU8
Message-ID: <CAEUhbmUkVRBxMCEW1+-pfwJn3U5cgH7Xyry7oL2mAnJjmXAMSw@mail.gmail.com>
Subject: Re: [PATCH 6/8] hw/sd/sd: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> sd_reset_hold().
>
> Move the reset logic into sd_do_reset() so card insertion and CMD0
> handlers do not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sd.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

