Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A00606A327
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7Slab/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNgc-0004gl-AK; Tue, 01 Dec 2026 08:14:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfb-0002zf-KB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:13:30 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfX-00075W-Sb
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:13:18 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67dc7eb1442so12579470d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:13:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130794; cv=none;
 d=google.com; s=arc-20260327;
 b=O/dhYMa5saCLW1FuA4yT5LkyPYBRXlSs3aHXFwJMYhPts+Tx3D+hHV8LHMygaQlGaA
 3s3cIH4/qgoZxoCBoXodznHmQ3VDvUQPB1/2/Few0+Zhg2eEVnc6TgC+ldeB3FM3/YlO
 Pv56zGqhvHtA0ylBO6hy+yUnHh9mKWzoa3rC2IDW/wLyONOHToqh3RCirlIvd2tE+fck
 7pNVTbvcBMmLloIYC6+x6NoWB1BXQxepvIwGzT30kg7O1qqsUNQmdWYz5gv2JFKKv3y1
 pZwAdt86g3qatYOuklCUDoEkyJiJXBae9bXVdlWqTuQCinKkyvQQbD5u6NuXkQ1qrf9l
 CKpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=El3M5vSF8qvZ6BesgYm4feMFpJefE/oyeq5Q8t+bXVfxZzUszzBmLJb0ILvOqdQfEY
 hlBRqBQQKBooFcb/J6J/ACpZFZmI/Mf25s3PlznhPygSNCNJ7BrAiG3fMOZxsjBMmi5e
 gjVm9l3QRmsE6y8ygA+5SNJ1n57AaDBlE3j0gOjzOtOeOVaraIVeHw898R7Jc2A6S8f6
 eX5FQGof1UpNOpl073KYjCetbaUgB6A1H/tyNCnTUl6qHp+Zgq080c/yLdcQFha6swfS
 T+PechgHZTGve41Mx0bvVRcaO6oLFL1rGkC4B52QqqFz4flNe/WhJ2Ixy6s2Rivi+qIc
 3Tig==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130794; x=1796735594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 b=W7Slab/lBnmo1grrPDY/Nbd+f20/QO0JNac5VVKCDz4Hf6W7gmR50L6VKpVUqbe4FA
 fknxaioBRU34TFJwPYX/7zdA8obzWvitqjb8qXKgf/Z9JkmAkg1MCsaeeX4TQ36Ax0Fq
 Z85wHrDnkKJYYu+4mWxobOSM7GLk5x00N+ojCVR3kC3kvkbQht6JhMusQr7DQop42gVb
 fiPP4TrZU2HMox1Wyr5mFrhqCdmrR0bWUtgR9e9Bh+6I/dB5ZG2F7I5DSFIKOoPajCfl
 i3rIs3n29bsjtmN8AyJXBo6HDEGz/wLJF+D65IaL2laBbzng7rezSUNug94g+nax2Xiu
 ESgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130794; x=1796735594;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 b=wFgyLK/N2cnZvlde/AbtKh9WbUfXlOxuKPh1k0KKixfay3ycqtG7mxRnX0W+knvLfk
 nyD34OdvSmffVEiRCdCj8Ebs8owMy3gU+vyQt9pFz7MMVUvjIlIirAPuOf4YdjRh5ie2
 0fYNPxERY8Rr75rSJWaac19e6A6B0x+CuY3Q2xRnMPfDB4Y5xAmwaXaQDiiTFCLfSW48
 Ep9SYa/E5N1k/wQviL1kbVRwATcSjtk/bzc4TljDnj3UOz2si1EC+R0qRhPcQty4gh2p
 /6PtdNiQ7D3NOOymkxMcn47sMf1tk4TFBHH3/YVRkoiiIxOp4IV1ASAdHYvrXcutItZA
 rW5Q==
X-Gm-Message-State: APuU4Z872Ep/vYPt/WNy5m51X9VyPgYVbq4l6zBYIZEhGnMPWzDLGBTa
 Q6z41cz9B3sYym0a8OjBZQ6KnFlzIG4ywRz8ZfkcZed07LHQ2GCaW5OTwqLBL5VwqYIaUS24SR9
 z/pu7hnegI5f0KayS/k9+WYXRPVfj5P4=
X-Gm-Gg: AZFdTZcTgywM3eQpWTFHlFYU7pKpDJWCmlut4TY7CiEzVg8jPjEIlobAT+TPzSd+JVk
 JWIiNpoE/88iEw8MxSehv2uQP14tI2INtCTCfUdVdcOfa7GbRQYDK5jTnH60GRS7/M6R5fO5kFH
 YQmtbS8Am1MsJ/vR94f4oN56u63vEcvjS/qM5f0xOJbBRldHaodwOpNO48Uhg/2/p05j4UA4Rik
 eelFks17RcK3cI+pRxI2EU3MykZA/4YOYFwzZY2e4NghH+uBy3Y0DfQcpK+mZXZ179CiabhHsHp
 ftGGvAC79G5xWpuo7Ark4pFrQYO50nUTMJYjE8Y0oorp0HksW3zo32ykVU+KoZ5UeREKylcfCpS
 0u7KNv9SKGDW+fp5+PJGT5z7O62HShtdQOoLXvownPtl2l5/AcD35zwc6dk7Ls8h9/on6
X-Received: by 2002:a05:690e:144a:b0:67b:fad3:5fa0 with SMTP id
 956f58d0204a3-67df4490467mr21380811d50.87.1796130794400; Tue, 01 Dec 2026
 05:13:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:13:04 +0800
X-Gm-Features: Aa3M54ovT_11Lu6uGFyp8NIqJrKGLvN-0zvKHP6d37_hhQL0PohPIThReh1WWho
Message-ID: <CAEUhbmW=Ok__tYem5bhcQkGkCGjosOJ46rAVxvrWLx7TzeUCFA@mail.gmail.com>
Subject: Re: [PATCH 6/7] hw/i2c/omap_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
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

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> omap_i2c_reset_hold().
>
> Move the reset logic into omap_i2c_do_reset() so MMIO soft-reset writes
> do not call the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/omap_i2c.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

