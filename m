Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0CE606A33B
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=jms.id.au header.i=@jms.id.au header.a=rsa-sha256 header.s=google header.b=aAYq/UhQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIZC-0005WS-VW; Wed, 09 Dec 2026 09:22:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xbIZA-0005WJ-2r
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:22:44 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xbIZ7-000628-Qf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:22:43 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db0791748so828458d50.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 06:22:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796826160; cv=none;
 d=google.com; s=arc-20260327;
 b=fnIW0L7wO9QQd1ChGZznsPztbAkZhs3JXJ1KngHdLm7zZ/pcj/rduoiu7d1gHBWpm3
 Jz/u6S0p9c1rMUkziFVgwnvWaQV9hW6k+HzkJJiWtxzZMlW8i80RDoLhdGHRN+4KV5/R
 cWOSlc/8UeJWWp/mcSy2fuxc8Lu8rTh/d1iEqs7+wI8tKSz2AAzYL2Qt9KVqefDbi0Yl
 zthZgumNO7kx3utf0xx/HHKJTyjHaKz/IU4l4XK6fLs4SD68AnDceND0a/bNwXO7nNys
 tqIguGB+SouKHYHMiimnGYkNrLSPRE2U1FqzlelHhfFOcFtHwluiNtnQploIXa5Fh7cl
 jNXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LOWzY4M4LcdEnWeVhBYfcz5LsOpgvgwhEx3aqdU+0Iw=;
 fh=xs/y+UOqES4cgBPS/lWugYJkIOse638jZ2e9sT1dIuA=;
 b=cpMUujKqQU1l15pRkSRzf2URPxfYs8MANBfJmEk8laDQXXaS8olmCz1uDzMfyishLu
 pvKvt80zBrkw6Gj+Vg+X04gvye6Bok6d+IOfGVqCb9ZMdhd63Aa2XL29JEN3fLMphv9i
 TBM1YTP3+TbeQUKkVhoxjzYu+5JVZmhdmBDrPRWKNIF3dEqFe2nOnmGh/aijFdyk0UQW
 qXuX+1aAFM+Xg91h+SafrXeXt2DZaheTkvNnVGyKUIjLo4WxsNpzk1zCne52bMon4Ydp
 v69/NGLNiZsH2h1BsBz9w4HgfJ/nGwqE3KAc09CWybwEdf1k7NX9vijFbH7i4zrPKuuW
 JUYA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jms.id.au; s=google; t=1796826160; x=1797430960; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LOWzY4M4LcdEnWeVhBYfcz5LsOpgvgwhEx3aqdU+0Iw=;
 b=aAYq/UhQspUByDpE0RUoM0caE2f8XgRJqHJ0TTSR6f2MjTLSUZPXHvrjAGb0JvUuTy
 J8sg0SIC0Ilj97by5OVI6hN/9I3nCH304wjnFjCzBQ2V+FjCtOBn1bOdr2ardL0YnHuW
 eCIBaiKliFPLIi27Sh/CTppCMoiLTcRMols3w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796826160; x=1797430960;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LOWzY4M4LcdEnWeVhBYfcz5LsOpgvgwhEx3aqdU+0Iw=;
 b=xTXKpH/hGCTrPum2uXCaDsTqxgIEx4dg+RTBY078pUFEeP0hVh5dsoJfeAVaHvFdq6
 LzdnrrLwxvMVqaLICED86nCyeCpH93US8ngpqIGQ390XU8vlWUYeoEw1WHqsTpXIXkuB
 rmelO5ySD3/+7CQ2niufwVlal5LAc7BuK4l8qQipOi/A0dYy8Ia5Ji+QxPqlYVtopN9M
 uKJWhbDcsZatPupSxf1eKeMX6sVjxDtoZ1sIX3zhHfz0xmMa1zDiBsj4srYNvo/AsDZL
 mouXXx06AfoNWiFaif+Feo4sVs7NIgChhcNRBIsGu+2ffvNhunVqUOqfGQIHUgPmGwDW
 tXhw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/XXTwKFrAzE0qj5DjG3vZfSv5uq3h6LWDyw6sQja3h6UBNwpQvQGigssAVIVmSoLoIfLN1VyjEIRg@nongnu.org
X-Gm-Message-State: APuU4Z+UkNnpst+i0P1nJLlJV5H/ZhwMnlk5S8j3V08W06waHHsyI+DS
 FmfRfScoiiwcrIxSMUzO+uCeERLKlmZjR4dTmhrD3OJGsMvubgr+///0xo907hBgPauxlaO2fPD
 /6nEXy77FJ7CA3O5WS63NlcdZUZm2mic=
X-Gm-Gg: AZFdTZeY/I7FoVRtRKByCVfu4pzVabbe6nL/0Z971ER0NU6u9YGA22p8YHkRnCkxjek
 eJKKH1ERINCpMjazi2fL3xgwvK78AByvheZ23QjiK9ZKrNKo6AWvnQFlL4owjMCwtyZhDxCAUsM
 dBKENs5ssLPZxhI0AJN50i5d5HC55mCRkVY4NbwAb5XtU0MVUdJJxBlXjejvqx6v1IQGGio++32
 iLjfciYH/8HZk4gnYQSn/ahzZTGLB37XQNU2BzXjots9Vx6lnxFzuim1tujGe7ReOwUbAdZmLDS
 34f61bB0+uBrfQc1YFdESa22EupYrcY2DhtO07jur+qZCMLMF/YTDyPnTTdVl1xklqbR8d83bWy
 PbJ3ewRifyDVNQUbJJmb95X1nVag6lHc7P4ETiuF/d0pMQ/RacFq1+O39uCiiJpBnBeB6+K5bEL
 McrdF+gUC90FWFt8W1G2zBv5lxnx+mKzBgY69uIXK3TOyZp+ujX1mc7ozjR1h9a5GctVw9N3LHY
 CiTnstZEg1QLxAZOCuZrjIydFzd7CHWuhY5
X-Received: by 2002:a05:690e:128d:b0:67b:fdfb:1827 with SMTP id
 956f58d0204a3-6802db3091cmr1363314d50.60.1796826160323; Wed, 09 Dec 2026
 06:22:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209021026.11731-1-joel@jms.id.au>
 <20261209021026.11731-2-joel@jms.id.au>
 <651bc916-ebf0-4b05-8c21-b14e3fe8a0d0@kaod.org>
In-Reply-To: <651bc916-ebf0-4b05-8c21-b14e3fe8a0d0@kaod.org>
From: Joel Stanley <joel@jms.id.au>
Date: Thu, 10 Dec 2026 00:52:28 +1030
X-Gm-Features: Aa3M54oIkLPLyYTBdC0ckrIEWqUzqEAGdpYWTE8Xh4YG4hRhb14wp2rFdECg3yE
Message-ID: <CACPK8XffcnKV+Da7oasHFDJyRrZo7Zxrb2cZnY8QHB0u7-N_Fg@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/i2c/designware: Let qbus name i2c buses
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Cc: Chris Rauer <crauer@google.com>, Alano Song <alanosong@163.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org, 
 Corey Minyard <cminyard@mvista.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=joel.stan@gmail.com; helo=mail-yx1-xb136.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 19:12, C=C3=A9dric Le Goater <clg@kaod.org> wrote:
>
> On 12/9/26 03:10, Joel Stanley wrote:
> > Currently all buses are given the name "i2c-bus". On the command line
> > the last bus added wins, making it impossible to refer to other buses.
> >
> > Instead pass NULL and qbus will give them a unique name, numbered in th=
e
> > order they are registered.
>
> The bus name appears on the QEMU CLI:
>
>    -device ...,bus=3D<path>,
>    device_add bus=3D...
>
> So, today, it's a user visible change for the machine tt-atlantis.
> Are there functional tests using such controllers ? It not, I guess
> it's OK.

Yes, not ideal. The status quo isn't great either.

We don't (yet) have tests that use the command line to add i2c
devices. I discovered it when attempting to use the command line
myself.

A deeper fix might be to force parents to name their i2c buses (like
aspeed does). This would also remove any dependency on qbus numbering
and lookup, but would break the existing naming.

It seems any machine that has more than one i2c bus and passes a fixed
string to i2c_init_bus will have the same issue.

