Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DC3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRi92bYn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9PO-0002jb-0o; Thu, 17 Dec 2026 06:12:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9PI-0002iZ-1Z
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:12:20 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9P4-0004b9-HW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:12:15 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-680c0245f7eso291995d50.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:12:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505925; cv=none;
 d=google.com; s=arc-20260327;
 b=Dp2w2D+RexE/Io4sGP75LMtPqU+IyCZbEZEx78rE8BU/bhR464qlqA9TkcbH/Gah3D
 UukCGxWk1/IEKWNuZMCBD9faPsssHDNOiCzK2hMjs12hqSYYdOPC2SA7iuEoxUW6EvUZ
 RZJUJE4UYCwR04qqFhHKJzULXQtrqvBK8ZtrMrlHuadlKhDfJ7EebuC/FHidCzMSED/s
 kv+kLWUT7wzxFnvlPdePTspXpOKhaWOu0aMsBMhN5+JzMUHcaVNG4uF9++RV9m87fNsb
 dz3ufQIm/LmRU6nNeCHgztAHpkSYbXoJD7Mc3sS/LReCz6oQ5yBqPAJMZZLIcIUQEqNb
 NzeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 fh=6kgynn4+D9d6dGA/nzOZV1KDWdU5TWEpJZSoBgzrqfU=;
 b=b5Wi93ncUtoazw+isyfxLrgH5TRh/g3GJI7ev6By0rWCc1c7B+EbyIFWWN2HsEv+Zs
 O8uZ7+1ZOBNF39iyfqY7ll/lfGgciUB9HloP6x+xB+AGh4MTryfZoxWczOs0XaaM38/t
 XOi8XjqCH5frV4uRWyhYFlmIjqy7av8OQsLNbjrjq5ThLvSP8/LiKX6boP18Qd3a4zYl
 yKPwHTwBxwZ0j+qmlf5d1noj7MxUeY23yY3KeNGgd5m8t4Onn3i1EzG36u6r6XC7Rnzo
 Uh2BzaO3IUpEfbw3iuCPZZiIL/5IZUF1s0x7RyxsTnTlRc9zzXnPDo/pRUEjGFUVOt6V
 m4xw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797505925; x=1798110725; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 b=qRi92bYn5NbyuNOpt1T7Un+pbaG7EKk+S3l4yGcex4dGfvz/4FgXYKg3+oMbhkLPBb
 fBs86NfrYm/FZ9M5PYfiQdkgdxZc37w7V25tUws88emrgaN2wkGkp6Xp4lohw+Vgfhmm
 KSIB+pbcm+up7g62sRrQX+2TPqTiiqFiAyK6twxKyktFQOf1yNLQvi4ASsC9neP9jL2F
 DNM+pHOejDddJunLh74O0yiPPOyN+vprQj7HsIDdtTew0Xo8xw8qV6yl3fumw+vuNybX
 JPo32SDKGJawF3DRjEw5Hm7dyW4OPXZb+uVqs+HVyT2sWpBhtaEYTXC+iVLFg+JgP3zM
 mNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505925; x=1798110725;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 b=SWtUlMwx4DtV5DQ2AkzZl0H1HJl1yGHdPPQPJn508Ty5bhEHrfA5EKx1qJ9VMgth0r
 Ra6IEzQLgw1FUlm5cOf7poKTNttbat2/EY/hFGHDnJbQvUgWUh3mPlGu8v3kfl7NVXcF
 VrGVNJBfiivMs7b++4VKlScKGJb34Z8BwwCRld4Z/5LCPEfGB5MpayIwGMdx1erFptbP
 99uAqui4SwLISTDufyBZT61kFE18ed/kelCiDTKAoyz91GFsZQyuewPsYry13Gwj94AC
 uiR4fj2gb6AoG5TvZY7m1otJA+y3K41/q0I1uRV9jphdppoRhjRPcp6EuZ+NkgS/A+kI
 fP3A==
X-Forwarded-Encrypted: i=1;
 AL+hErHJmnNrYJbcP/C/BhdGBkzV9DCMeU+xIb9gb5APmhnZUlnxp22bgC5JEmITG9Rn4SZUhFQHQM3AD0zm@nongnu.org
X-Gm-Message-State: AB4q+uFHIH126wruWAnhhbaITP67yJ9kd2PZSHkM6fOTKoUdA+6OHyxx
 wo5HjlOHQ/oVRfKE5H6NAu1RU9UrWCS+heRE+O8HYlbD5mKNRnouCjZZ2wvKOqHX6Z5ZZccZnII
 ssPW32Xm4tBBSiOrwLKSwTboBsIYD9OUw71cct0vfPA==
X-Gm-Gg: AZFdTZdLTpmuiecAYP6J64bdyO2k0C08jRR7Yk+BiyVj+GMZc0S+NbS1E6ibHdfawnC
 SQv1epzp/1vCvfKZNLx31SmRNcgkAf5euSn1PWQAuD6l9WmvifFQ557Qj+9bItPnCtaRouy45wM
 XT3qzTcv5E1g8iE1/voXqsvnNnGteqjIsYDQ6nfqy/CpOb49UcW6c3evTWd0/QHS1LNoIQ+PpxE
 yCcFA/pFnu16bWc6Zq75QfxukBc0GmU1VVm69Jb5Fl6TCkGaHpntfK+p+ewMayHJepR2HImV3Xx
 Hr/ZT0gUg/O6RnX2+LR15PmgUz+00t2+mdfpKq0Eo1GEFsU/xMnRl5eaoV8NXNqjjbpSCEdGZX9
 ddQmhMZSd9hYcj8E1xpVyW6lyDBidUXPyaELvyK+oDDgs50kuxMZl60HPAB5Kk2r2vVYh2IZqzv
 vRibPfIeqHR1F6Zed6tOBIUJouhza96ltmj4mPVSQndp5lG1tBAySJDprBVK2LiDRe
X-Received: by 2002:a05:690e:444f:b0:67d:e7ca:d7dd with SMTP id
 956f58d0204a3-680bd5ad9efmr334200d50.26.1797505924932; Thu, 17 Dec 2026
 03:12:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207173529.4422-1-root@wjsota.com>
 <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
In-Reply-To: <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 11:11:53 +0000
X-Gm-Features: Aa3M54p2iZsdvNzOzLI7BmitpAbKLxEK9Zu6NZaefXdIxrU2lqsBdRLh12u01Zk
Message-ID: <CAFEAcA-fRjT1aDO+_3OLQSo5GG5R-VZBWqZ2ZmBWcvTfngfs_g@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 22:15, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/8/26 04:35, Solomon Tan wrote:
> > According to the Arm A-profile A64 Instruction Set Architecture,
> > the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> > neither FEAT_SVE2 nor FEAT_SME is implemented.
> >
> > The feature test for these two became aa64_sme_or_sve when
> > DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> > still use aa64_sme_or_sve2.
> >
> > Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> > Signed-off-by: Solomon Tan<root@wjsota.com>
> > ---
> >   target/arm/tcg/translate-sve.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
>
> Oops,
>
> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
>
> r~



Applied to target-arm.next, thanks.

-- PMM

