Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C498A606A688
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fT3Px6Sb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2h7-0002Ua-8D; Mon, 30 Nov 2026 09:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g5-0001wK-OG
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:31 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g4-00055d-3r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:25 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67c58f18765so8077158d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050103; cv=none;
 d=google.com; s=arc-20260327;
 b=TGImOqSSj7LgVghAWhcnMHnbomtPYrNXit4lUmaH7y8tl0cMtFDkDOMciXO3jAiRoJ
 ymbpQ/NiqXKNOIM23HD8IVusRtb+LP970EZcqUx7mNSbjk4Fm3g46Ww/ecDZp1J045Am
 I4I8ZyZXHA8YOCQ28Qvxvao1wn4PkEqAieSD3u7l/vNh5R3DwPlmuHGEIWj7G9OgggyI
 eOZ90X/c390anFoea05TS1eTFjAh4TqrdJ2DZOTA/B5w1aPiwKnWkW09/Wh3JCVKDpYd
 rR9ptphDUUwCcXdcIoUWJAXJv7HPqYTSU9Ld+8x0Y6kK+WMP97RfelP+0qmFE8R1VYhg
 NnyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=FqUabC+yu9H0cMJ+sxkn/hxXc1qbMEZPh/44Y69FMh7eRn8KsOyWlbOlABebJusRe6
 eGPUfPUWCXZ95Q7Syk6L5x/cOpz8TJy67g0RSZEW7aOaGZaPKswRGA6FWBUz53ySPMXc
 VoGjiU9PFf/yO4kLVnYqF7UGw5CnNHV86F42tHW00+kJMEBBnGKBykej52oxAuyRgkVe
 xlQC7xxml944w04wZfWGWdSPYzKPlXi3GNrufFVMd+jfBfn8qb4Wx9ppjL+8Sp9LlUHW
 fr1zCu7Xm6wVvhDLaL2RQidx5XD3WvmtGIaTI8eBIMGeJrlOmx0yrdrBsOHrLUbr/NEn
 9gdQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050103; x=1796654903; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 b=fT3Px6Sb/aawkUI14J5MTULZkrMBCqNLrMLf9vEvOLFkoQ2gG6kXVF5bW0c0rmhcR1
 wbRUIcoIaMJDptxvaRg2J9qB5IOPdf3lxkHTAK2R22yjn40Nh+9m6nhDjBHtYSDzZE1m
 lddKZKey3NqGWS/lvemZ6ubrfmyeHyJiC7ouUJD/gUhHxkNSDAfxHxpf4JGbVJEd/2d+
 /bwc1c7BBIcgPui+Z3gMl45XHp/K5H/YffXPESL108V33ObneeIe3U6ehYrfd3/dIlAZ
 dUhCwcrAZzE9cqA6aik622sQPUuFQnaCSS4GNOc3gBzvZ3O9ETlfCIQn95XCvZ4GDN/Z
 qxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050103; x=1796654903;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 b=GTWcL4thzYMZEfPlt+DMV3oAL+1Em6gSYbKGnTOsaQNbUWCNbyNMnxBrcoHchH5kVN
 5LaT72aMDYsOchjVtpRA1WXvl0ggwuvot3PYzENGLFH9OL5g8tNHWxTjSiqGulUIgUKv
 21TN2puQ5uYE+Hg+Kf+eQVpYMGrfGLc9dQybdZEbyr9VULsEOR9g40Aq/q6Qi4wscthG
 vjKdGoiaGUuYTBDgrKoYTQgN8HOfQrugOz3mCSpi5pbZ7UDlPvYh2CRPX2f+ZlMrQ5U+
 v2WhXE9HCBMVzWFS2kdo0ts/c6GmUPf9dgGRehFZuRi/Uabqgbl0kYk5Wtb3269dFFBq
 rB3Q==
X-Gm-Message-State: APuU4Z8KyLrFpypqEuftWGJ1JhvOeN0w6mzGY1KR7tH1uA3tIOWi6sKq
 gzUl5AzeQ50S5gXPFYe5Vdwfp/5UEEJe2LnCeYbOfIISfs9W6QYzPtm2eu4WpTAEww+cfd1FCV/
 APgx37E9TZBYtvKv5bFxQLszqD9cu8as=
X-Gm-Gg: AZFdTZe7tDpu7lEApsS4I8Zgrp7DwZrCNy+wan0V2LgIbsjw7MK9CQzB5oGnvBLkjbO
 wOOQyx5IVZQzzE9zqYBmcfQOMh6JWG8KY+kjuyLdjvMHuk/nrLrN6BklbXwEp9Ylrd+saFMn6k6
 RD7ic8tZbwf75GArwkLWGdvrKZGkRNAHGjysJLGVVxe3wqBv6PZ2o48WjIX9GvkhvVSPImGpd7j
 aWC8RiOCY7blhQxLWDMQ8rtzWi6y8ofp/zna9l6ue/eOyI1WkZKymLtVidtBUjKysspHlH4HYE/
 lLy3zlMQRQ6qWsB9+JtLAYkbsA3Yq/SltEjihkHbFOcP89FgP6Awf9MF4+EwMIHcSddjZrUPzaX
 +NcuGhwsb/Z1yea1NnJyyQHoq8Y2lsSxxn6Me+OHoXMyQ66nIkSFErhPQfquTxYk/uj8=
X-Received: by 2002:a05:690e:1445:b0:67d:b120:2cd4 with SMTP id
 956f58d0204a3-67df44556c7mr12939698d50.52.1796050102962; Mon, 30 Nov 2026
 06:48:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:10 +0800
X-Gm-Features: Aa3M54oDMpSclsXNCrz6XjnTVLKDVkGjlJMw1qamWt_I6GSPT3rtCRbXZFNpXkc
Message-ID: <CAEUhbmV5KTyKyVNz19oTsgyabG91F13E0g4JV2=danThhac_-g@mail.gmail.com>
Subject: Re: [PATCH 4/8] hw/sd/npcm7xx_sdhci: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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
> npcm7xx_sdhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/npcm7xx_sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

