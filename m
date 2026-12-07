Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C57606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ROswo/bV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xadnm-0005Gn-EL; Mon, 07 Dec 2026 13:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadnd-0005GJ-3W
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:50:57 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadnb-0002bV-CN
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:50:56 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67dc7eb1442so3169205d50.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:50:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669448; cv=none;
 d=google.com; s=arc-20260327;
 b=SilgoruRYeWI4hbpcWG3+dMk8U7hrQJgG0uJLPCouPlRqWDARrgsR6AxghGCb3TgSQ
 OEycFmLFDHIBYuZvBpdfh+/ZBu6Scuwww/u/nA/x3w2ZY+gzEY4T4bymoZhj5FEL2GG1
 cB0hTy+POZwTUBj0msCPJ0bRdLn7HhD5wamCYkG1ekepqi9b7iit17i5eiQlsF0nQXpc
 GNwIdlKZ8/KPhJSsIz3L7noNnwfKJH4CrVRGUzIv2xTbq8+DgzAL9+bIiGbkAT2tXwJy
 BX9AIJ+9/CP9IwiHqLjc1iFgucyk8T1yo5UWwONkrCixA/Mk7Eb/XiQUDrEldNEXevjS
 EH2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 fh=lZV2LcA18d0PRjfwhE9SnGMumK88ZgjknoqrAzU2VmU=;
 b=WYL4w3NALV6KsYNuCziW0UleqdAEwrD9p2UKX0yDdGDZ0SR4pCXj6prD3sysCFmzf+
 SHsmu30gheVWTa4uvjqwkatBmFP71vt1wdQu9mvPZX5TKYeUsGfNrUCgmGfcb2CkH+jE
 4Wr3W14Yg5lzwRq7yMEfXnmu0fNe+46OBr52EVGBd0Twerh71H8RsJvxweckYdykK8Ak
 sGkJR1pjEMeVeaV29RYeKgsjVTKT1yiTj03gdrWWnYXk/tq7kj1xn8ong1JQDsAygzYJ
 Qb6msAyICj4LdOQJ7GJ8K2cbB7wnDtZ0yC3yp4UOa4YA1ycOoNU/FkmwnqnEH8WsyyUp
 9guQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796669448; x=1797274248; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 b=ROswo/bVDTXuMcgnlirZoAiMhksvK6PLpLoOimbFY5nyiTxQI6IsvAI8Kac9rZGFrc
 epmehuGHjpQncRc3mcPBZ5Vd9B9OMRUqewJMpVZOCg3mWbcLZGLp5Rnpb5gaSFncxDxy
 uQymhcHkvr2rFhUSW4uqbwJDG95epk6f4IJgFGFG/SiJGbQaemULflIc/6aBazj2h+41
 ZlggKFLpn/H1lAILelDxFdnp0nGNj8zUhZjdOzePkRL8iBfiBJHp4ivdW/3wytDsiRJv
 rpW4d6Jw1jXL5B2ucGKMCwIRON5NBVWhPHfOF9pUaUZhUFzbqK2T9ZpX2zA3I+Y6xh7I
 s1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796669448; x=1797274248;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 b=apW7oTg+Grg8eN1MPZdHQbF8erMM+rJpBCNzPNtmCmKx0/qc85NeQMA1XIFwhXNE87
 k89p2B/6n6xoH2+kRYnVLDucxtgaXlS2N368SDW+kpbDW1b6oVIO9+f2PfFXdxpFF9z7
 QsTdpJDsBSNQtcd3Zc8dYd7wYGRJKfh3qmYCsEubEKbrtgWooh+okO7SP+vRaEEcBjEh
 oYYbdFfyzZyrarBVeOWZv0jRdA0XYNf6J8lRaNA4DO4xfJAMYtoQymE8afSCttVou/k/
 jMVr3LO0BPzOvFrQXrE3AMtjLrt9QU6V8wt2t5UsTEvuh7s2Wfn6uq1cq2MVAlsfaxdn
 jEsw==
X-Forwarded-Encrypted: i=1;
 AL+hErFU2Vk/oMMgVWt4uyyoFYQVAGFX9tv0ZuiSFy2etRyKeBE/c7Y3uyOF6iQP0C4M14wSl5WjKFwQifvd@nongnu.org
X-Gm-Message-State: AB4q+uHNWRCNceweFJRzO/LoPfPzzFdW9+2vFXDhhdJ0S539S4KghiBC
 4gquQhLYBGDGus3qqiFb2HrX2yp76XsR7IrYkgAHo++WsI5JZodpqmzPMSfXMYkqEOsOfaHvQJu
 r1xU0maexXAFawBkGRbXNqZGYAohUBZDIQKYh2C03hw==
X-Gm-Gg: AZFdTZfeR0gc7agZowaHJ/WQsNx7rIRvkMVcCmygm3T6/F5/KHup20Pjyk9tMXoVZDD
 uPif8nqm5IxGYrzdgW0NxsqCHJ4Zs46IH2aXA584JhJy/xFZAnO9mffUwoFaoAQtnU3t9Ql+i4q
 FXSrQjR8WWSWs+KFSytCdoJuLyaYYhZmPb2UKFxaICwlzcmwYp8mg4/RAAiFqa+HxfSSAcLbvFl
 jDT15xEODihar2o5S8MbvSZzLtGsbEtpSPh6V1gfTwSNfk+47LBk00RVwTjbgufz46UtceuO8be
 XvqlzzXinL9VJIopZ0mJjdIomUx7bA4UiR5zYHUOwwQe8RhG2k/fdEQ7uYjxKF7zYBmogUbgMBd
 6wMj47luALerK0Ldnr2RHaEGfkyMXNgRfcC7FmP5LNsg5ijyw95cRHGz5ZfHH6rWXtBYFT93JbO
 TxvLUcsdPz6TnLk+PAsPo/
X-Received: by 2002:a05:690e:128d:b0:67c:ba1:b6ab with SMTP id
 956f58d0204a3-67f6a3c32d4mr6477588d50.12.1796669448306; Mon, 07 Dec 2026
 10:50:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
 <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
 <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
In-Reply-To: <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 18:50:35 +0000
X-Gm-Features: Aa3M54rwC1VCEM0lp4Aa8Jll1S_GfTUQDH_pX_neUJ1QxCrJ5Uy-vJxOUO_TIz0
Message-ID: <CAFEAcA9a8begchCeEpDhQ55ZBNGE0PUK-fvO0nVrQdR9TJc-fw@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Stefan Hajnoczi <stefanha@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 18:20, Stefan Hajnoczi <stefanha@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Peter Maydell <peter.maydell@lina=
ro.org> wrote:
> > > (By the way, aio_bh_call() needs to be protected too.)
> >
> > That's the "implicit requirement for other uses of the reentrancy
> > guard mechanism" I had in mind. I think AIO BHs also should not
> > be deleting the devices that own them (or their reentrancy guards).
>
> They normally don't delete the device, but if we can implement a check
> that refuses then that would be a nice layer of defense against
> indirect approaches like DMAing to hot unplug registers.

One problem is that there's no equivalent of "take a reference
to prevent the device being unrealized", and we don't define
what you can still validly do with a device that's unrealized
but not yet deleted. So a lot of devices in practice will simply
break as soon as you unrealize them. See also:
https://lore.kernel.org/qemu-devel/CAFEAcA9Ob8CsaufaAZ6jUhrKkxSfCkcig3ciG5L=
K_WCNCi14NA@mail.gmail.com/
Input welcome there on what we ought to define unrealize as doing.

So holding a refcount is good enough for "at least we know the
reentrancy guard won't be actually freed()" but not good enough
for a lot of other things that can happen after the device is
hot-unplugged. Holding a ref does seem like a good idea to help
reduce the damage in case of bugs, though.

thanks
-- PMM

