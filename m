Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F54606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nUYAx3l5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeHHK-00076U-2d; Thu, 17 Dec 2026 14:36:51 -0500
Received: from eggs.gnu.org ([209.51.188.92])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEes-0001Wk-EL
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:49:10 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEZz-0005OX-72
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:43:44 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680bbcc9b6dso782089d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:43:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525821; cv=none;
 d=google.com; s=arc-20260327;
 b=PobPt3yBh99bIIfONNjQuNwJPBNhCtJKLP82KsYP6iXkUP3Gt+iHUlycFo3Dtq3dFb
 oM8k9aNpF29I/ueh3Ouf39HYtl2I7Oc6pY+aIRtXvBQX9pLVDqqbaXjurBKOokcVVQDf
 qDxHUR34FyODg1n70GiAa1yOSGMsBQvNO7IkK/0CKI4GM3CmypU9AXao71G09fHu9zh6
 9Zxyk25pDZQImlNNnlOhhoNhU1tRxneBTHfzvwEDUsAunyi5xGtf4uSrwu5yk5SvADER
 ZjgmpJ03w3oNAw3so8OLj/ZPA+RR1lbCHkLowCKYRV32kP3djanYW6pxhAdvjPeXQmE6
 pHTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 fh=I6lhytW0Mfrhj42dpWhqGMNlAfVrQVsFg4WbM0mp9ro=;
 b=I+qs/OfqQ+mowKP4c/06MgpE4nlXIZvUdVB/Ta2Emo34if5VML4vjpmY1jqBC1CbJf
 fYaNuY3H0dfqWF6hA4vY2/sJr5bD6x4UxcvheHj+yB7lgPqmAIEmIF0wpJFgeOfwY7P1
 nEFbDs4+Kq/LAcajfjELYlVkL/GPEUHg/jjZGRSSI3k5jgyQV7whah9BFZjI4IfD655Z
 FHKovFlyyPs+jxfNeXxh7/lqGHPOh0C7l70jqPVHYAP3MwhKe3TGP/hiU4Ne+nTb9TkL
 fBhv2Vbj2xyksLFoHyhdKorJ+w9hDZE4W4W06P8SeWBNIAn7IC3BkFdvxR9Bxa/PaezZ
 f4rg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797525821; x=1798130621; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 b=nUYAx3l5TBonnhGf2ewzEc/UlMgcdwge3RUMswOuLyfhs625RrTA0801up5gPy6bcW
 fQowV1t+Rf9t9Ow1ZwHB/uwv5lo7YovELKNkon9Fxn9E7TfW8r8DooNgArpC4CX7hNwu
 druChfVK9O/P3E48BA7ABaK96wcicaC5z7z3EmCa6mrgMPIYddzVwQG646zhnC+qgY4W
 yuFi+dyRzMti3OEoRamiut0JvgfJCnFxHR9/H0cAUyo4j6/u86Xgdf3kVihuClvYn3IO
 xseFsTCy6NQI0lqDlJ8H8UAlnNVN6Xn5SyFpH/oLfqE9Mp5c6M6gHQdt1tJvNwyYYET7
 dOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525821; x=1798130621;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 b=YnggU3zDHM6ukQJRfgmU/7Fk7qerxWPekPfco6fiGdnDNQrmG2IvsGBFgEdLWKYY85
 GZnLlKQks2FA0/GDoPHxRXqp6SMBS59yoc/n2873sIKigbGSsQxhduhvReub1YSdbYP6
 ALHEuIxyOIlLPaE0A+ofhcmVXrid0gZ9dXEBYW4stTQvlC+RZUYIfrMhjIwvtAGYQcRJ
 0kuASzZwOdcx9mV+eyup6xnTHpeaRrpVLqFiapMnSA7WhlONQ5Lqr6Q1ekUu32/6/U7h
 FjIj6bwMHs5FmGuD/KkH/Enij6zE1Kc/RsgkoVjuiXT+9hwu1JKdwcNDCAAoBldjn2EN
 QcFg==
X-Gm-Message-State: AB4q+uHHwJCYqDkzVygdewxU2j7LN5PF9z9zcV2+aNr1+QfWqyM4ZPbV
 qIO5kaEEtecX0Jd68FuU23SVVLnbIWGqm+I9qPLS37YQsaciyKbharnwxSgSB/KRWfG4wr3xRKn
 FnjY05sF32BEz2eUozaJ2cCX8LlTL0nt9JfKm8CiqSA==
X-Gm-Gg: AZFdTZdF5S5AsjOzV0D2zw1zDb2kIkx9K+nGDJuqOldRt87EjRI8oRb4CMiDbr69zNZ
 4cq71tQuMsPIgml8Vv4F0r43jIeXSM5//yGJ4FuAqT7AIAk66eq9Mtyadgoi6Knj/ssgfbg6ygC
 MloqMiTZWvKeLm7kfBU5ZkBts4ofYtZ4hHJ3qzMzGvmSWvFHlf/kT6ZvlP7ZTZuUsyVq6qyKPfd
 uT3bYgRJJ/51FpzDCeL6VE2aTx+wJfZYd97lRFJiR9LCuSoxfuH4t9URFLPZ7n4upXtk60DVIs2
 myOcnEHz//bf+Y2uuMKcwUyZcYmzUWmJtQg5usdjiw+R8TpJAKHhNof7welhNABZdgNEqWLxFh4
 LqJaa7KegBcU+MWJLdEorfTPEBgKz5oEgfNAPJkQp3I+tAqBKlKcavgzViNBgKCnPFGrjsNn7H0
 TtA0i1wPrIkO0Rh8Atr2dQteeZvGxrHM4Ud/4r0kk9eQ==
X-Received: by 2002:a05:690e:128d:b0:680:956e:432 with SMTP id
 956f58d0204a3-680bd5e976dmr990943d50.76.1797525820977; Thu, 17 Dec 2026
 08:43:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214062604.5171-1-q1969730106@gmail.com>
In-Reply-To: <20261214062604.5171-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 16:43:29 +0000
X-Gm-Features: Aa3M54otRGv5mpCED7Qhn0QOzsjWgCJuitlBI29AjbeFnYQnjnsfxHK7o9tVbOo
Message-ID: <CAFEAcA_uZCYSOiDVJ1D8hXNTzuH=oYc9upGmcskvDh2O1FBFMw@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: Pass physical CPU id in
 gic_do_hyp_write()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 06:26, Wei Zhang <q1969730106@gmail.com> wrote:
>
> gic_do_hyp_write() passes id + GIC_NCPU to gic_hyp_write(), even though
> gic_hyp_write() expects a physical CPU index (0 .. GIC_NCPU - 1),
> indexes s->h_hcr[cpu], s->h_apr[cpu], and s->h_lr[lr_idx][cpu] directly,
> and computes vcpu = cpu + GIC_NCPU internally.
>
> As a result, writes through processor-specific GICH windows offset into
> the next list register (GICH_LR<n> lands in GICH_LR<n+1>) and access
> other per-CPU GICH arrays out of bounds.
>
> Pass id directly, matching gic_do_hyp_read().
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5171
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---
>  hw/intc/arm_gic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)



Applied to target-arm.next, thanks.

-- PMM

