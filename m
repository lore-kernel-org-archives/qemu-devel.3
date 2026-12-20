Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8CC606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pYjol9uq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfFUV-0005RW-43; Sun, 20 Dec 2026 06:54:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFUT-0005Nv-Gn
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:54:13 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFUQ-0006TH-3e
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:54:13 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-681efff3512so141484d50.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 03:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767647; cv=none;
 d=google.com; s=arc-20260327;
 b=BWYY8nDRQyWhtWAHT+83m1s6xT2K4N32M5VN4r/Ee8YlKWppevTbislDNSZjCZqBmc
 W3oQEKo9xHBWfGhZSxU9PDbqvkI7+wbMmkih9696j9IVcK++0KZB8Q4175Hf3/zSWigK
 ky2Evs/5eqaZj67Z4L1tDAgm9MXXxPiCZoJaAR7NI25Gy7DLvGzFuddYc2HimGTeIwxe
 totkBCShsnWCoEzu12sm2j0wfLgWnpYVo9NhhQ8fp+4udXOcTXXo5uHKQy1W5A++0mRJ
 BZT6EuFR3cXhPn2fhfKNGB4/sqPevQl93vFRGSaMG5vhApGbaVLYHYOY2JQkrizt1Vi6
 piFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 fh=Ozls51okiXKSPuoCHh2nbWgWbm6KJS4cgf6Cof+34uU=;
 b=MnutSBKVJfCi1k4+ePHsSyzY7PSwaTtahjl5ImFmmObDrL6XmDt/HyQyEgoNkoIwBN
 oi65MlnMLCTudz76NrgiyOHzK1tKyU47m25zjFyodbSM5S0LNoTerA+FNvJjXnx8w35L
 57oFvuzzhUgKWLjwh/X69mBhtAnS5ooi8it+m36bCkoL+XvqjCrLORFX5PWrUERdgUIu
 PGbBRVJlC9F1vC94i0thMaQckrRMADegRrCvxEBetdXGNbVuFjbulp3QXVv8coC8LHse
 PJCFac3sAOGYiy78uaxTgPJX1QCCqV68e3lAPus5Kne0QXPYaH1R7kb3ZCnLN9RCCQE6
 9PHw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797767647; x=1798372447; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 b=pYjol9uqkTpEOL4ial22KAD9XXkLZsqY3dTMvkp+OQbQde1EMewWOt2w045dHuy5kS
 d/Ru1sxvtMRKcJQPYRhcJJN7wFeS1tRGnWyY5gM+G6mw49bFYnMVV20c6rbAH6d9rYWv
 OeoTujD7DwqGsj9f6BkosyfXO5XuMfXQ5HdIWKWNCqU33J/hVAyS1JC0h+HQSD2vHHry
 8CElT6DwDnw9A2nM59lBUd2KeBr23JBXYVu1PSnG4hz/k1KMTi3ubC1Y5CHdvow3bsnA
 fvffOU+qKwj47top8XM4mPvVxrjul7nzFAj+wnKAovSRuYExu0gnB5yecTbx0iwbwcYR
 uHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797767647; x=1798372447;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 b=mBdE3aiNBfnJbsVM6HG6lbAeT8mapjfxcQNXR3JONc52p9K1+/UvTI9i+IPjE5V2jA
 N4JoT9qAD/zUG9WRtC8/um78j32Ej+BvsKCdDTOhWXZCk347D9E779rigpq3bTatGWBn
 8TFMUwMSyJtOVE0jLTYuq3dMFhhYCzSDx0uKKN8jsGG2mqQVd0GKgZCPeCU2OwibwZLO
 YL5C1zwf6KHTWtTFscL6HVFzYAoV1RwmlGn3aY9UI6GexLzigEHL8xKooDjJ+KN06qcy
 VQU7JwcA4N0QaZiiyia5gHRCcdo35pPJF4Fu+nkd41/MU74LINnPsY9t/+DggytutEbZ
 h3yg==
X-Forwarded-Encrypted: i=1;
 AL+hErEGn4/lXH0OI8vWZBF1BiQM7G1lelmJBFAZ1ECro/vYX+lQu54DiDeK4RULrpWUqdl7pJpFxNHBJD6P@nongnu.org
X-Gm-Message-State: AB4q+uHDvP9IN+9G6y/6byF1uqAIzhjJ2vwvbDKjFsv7Twn3qTI0iN99
 SGrj2wFfCCCFYpIF2LHbwiR/ut0AVtNOqm1HF71jOCJLwWYT+pAv71ONvVQWscQkU5NMDh+CeTP
 tNC7ncAvzWrz3y+CaNjoQwEalaIpkZ+m9iYzoQSwfCUhQiWsKZC8OOpQ=
X-Gm-Gg: AZFdTZdsXGdJVUUtSQ5g0fgY7sz+B7TbJHwgs8OWLCoGC7ZxPX7Wl+NoA1X7y72Nc7Y
 gMlEbNGDjUJrdWYRPdwsRSSTPVJBbglvGSw+wxdBDu3McEck06TH7TEHphU3xJR5Cv8aosQSzRk
 2yI0Kx1GllAXxRUvxQvhlAIFz1b46ADvrZIzqkKzSrKu/QYy3oxjhLcor45GzoyyVuPnxlzWkgr
 +n3lfv5mwLlIvORv+b2cAcM2/7HTBzCT/V3sHSEpW3h36y5fSP2z/GuHwpcZYVdhJNAlom79vvp
 DScCQiX82KxcsmwJWPR/TPRAy9kmAOHhBjIQS+UiPP52M3sVJuwtaUcgwxlFEXxc2VRkpC1b8MR
 LdgWwktpADyFUR9yiTpirHfgQ8KVvRr34+dRxCZJl9CSjMTBQG/9mu2xbxZBDNsSCSgwj/uWB4i
 v6E00bzvl+HLL3CRsgM54WpA63BbXlc1NOcr7tPMhZPuU=
X-Received: by 2002:a05:690e:1289:b0:680:3741:9731 with SMTP id
 956f58d0204a3-681da608fbbmr1279493d50.48.1797767647146; Sun, 20 Dec 2026
 03:54:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174507.165714-1-boxzxd@gmail.com>
 <3fe2e1c9-a0e4-4336-834f-8590255f518d@tls.msk.ru>
In-Reply-To: <3fe2e1c9-a0e4-4336-834f-8590255f518d@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sun, 20 Dec 2026 11:53:55 +0000
X-Gm-Features: Aa3M54rbFAvi2qrPbdn3VsKyAf0LppxgasSpPokGvQjpQFiIO2h2PsjauF3eeFs
Message-ID: <CAFEAcA_xLCMFpuxzV7=5_=h47ZM7MFuSyPCBA=mbOD_aqHqZoQ@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Xudong Zhang <boxzxd@gmail.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 QEMU Stable <qemu-stable@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 at 21:47, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/3/26 20:45, Xudong Zhang wrote:
> > Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
> > Non-secure accesses are RAZ/WI when `GICD_CTLR.DS =3D=3D 0`, as require=
d by Arm
> > IHI 0069B =C2=A78.11.26 (Arm IHI 0069H.b =C2=A712.11.42).
> >
> > Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69=
c03919c
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
> > Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
>
> Is this qemu-stable material or "don't bother" one?
>
> Picking up for the stable series, please let me know if
> I shoudln't.

It's a bug fix but it's fixing up a niche corner of the spec
that guest code shouldn't be trying to do. Fine for stable,
also fine to not bother picking up.

-- PMM

