Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542E4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHmGk8ok
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWEH-0008In-UR; Fri, 18 Dec 2026 06:34:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWDq-0008Fp-Hj
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:34:07 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWDn-0003nW-Ph
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:34:02 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-680b9ae988fso1788219d50.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:33:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593638; cv=none;
 d=google.com; s=arc-20260327;
 b=V4V/0C+z2pRvl1+4V3jk9sowCcj8cmK9+wvIKqVpsSiVXja9kxgdpnX/aVkOYQp5P/
 uMUzR3C7baMA7xqXpXBNGup0HNCZjr5JKwQgFzIWu0Ijp2EFaoCsf4igQnPdGa9T0Mpc
 cFbcKIeCMHHNM++++N2Jwq+AsCsLm2VZqMhGfrA35yrtd1qa1lRe+x6kxNrYZw/K0V3H
 qsHTh8ogUItmLifIW85E7VbcGfACqTyPwQPi6BtGgNEKmxGfCHiAaLNZUpyrjUx7KM/Q
 tqYaxcLgflzPPTKP66Ek5fNMqN0ll3Ya1tK4YQoU/GrYYWEea1VMzpvtJtpaFxyiG8aX
 eNHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 fh=to/YpLp9U7cBHP4mp90nvzA3iEC7zOAogZJjTQamcqs=;
 b=k6kReJ846mrr15LktELQgVoftEwc5cqHzM17YRq4rXHI32gq/JyDR1klS1KwOkp4qi
 Vy15hcrPBuJ/kkPRhn2d9qvORmyW1GTp3ggCo9vWjEenu4UGseiuo1XpGNZPK5t7oa/q
 PVsFKxTIBYqvgt8R0jKDIFBhTPd1sS8L5DPUu2rUtvSuOFrDOUyoayaIsC/0IJk5B1xS
 OoQ3KcO4sj3/NyIG3/JN++ilNsk5jltrB8AMxIATtIhqKGlTczFaamH4fBk53Yywyltl
 3Q9ILMzC+dddXk0frObbecQUwLcvneoM+9YtWCLzLjwyK65pCXethyTDumy8Jx+vB+jp
 yBtQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797593638; x=1798198438; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 b=FHmGk8okP3OL2ObAJrykJgLbA8R+tl+KzQV9NxlQNmPtAm1WAvW2+GL42je0spfZve
 uKwCU128f4Hd4/nsSu14BlRHMxklOe4N19zefLDkDUJHjsH5h5iHkYLJsF60S/KsA3FA
 BG1ZkhEhtIIbTw6qEjNS6lqC2ir27D1fz0nKG2ULNzssLVwIguuXyXmYDWh5tgwtAmdk
 s0jGnMYaI2k7F3Exqb+sIaom7X6Mcm9oyLQLMUVNTi6SyVfztfxT+eIWfrepdnDFpu0u
 uMKlqGzb82PACijJI6LbG2ecqHpf8pKvP/0CDBjpxCvt3qHcQFtuAWYlt1L8VJARTk5L
 2n7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593638; x=1798198438;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 b=vKXJVbALrYOKTxXKAsXv8oXU0XZ0qZl2qJo7waP195OCeY+57ml92mykYeheyEU3Oo
 eTh6JvSU+6qKYC4otwBgnvmjTObpYq4veiAl8rjFA7NbsRHlIIDusQ95jFBg9Yalkm+n
 n24hg2nLfeyhUPTXJUZETz1L1P54AOwOiXm3ySG20NSbRZ2FMiySX6HacK72A6cFmau/
 ifSOHBPajNA8pXKnTt0lMQz+O2y2lfGFs0LuNDBF/5A4P7CDs3VcJuyJ4NoPp41FVpWO
 0wbXM5IZZiZeZhsGgIz2Cu2FPgjREzUksJUqfGlCuTg5FaSqeNag8nFauToOPv73cXdv
 7kiQ==
X-Gm-Message-State: AB4q+uHSFS1G4fS8PRl0H43xq67EDdzfmCthzlmnmj1pAi7u6U2S+Bjy
 F/2QZxSwuoyUvr2dgFk9nT5MEk8qFQhBZKZzLtTU2zVao+SfYdyfMRM6qyMHAi5zFT4yhlMcdlY
 TlBx9eKVyq3l43j1EOdNCtHFzmNEWVaKvjCn/Zt9kZQ==
X-Gm-Gg: AZFdTZfPy/DLD5G7MNJzy2WQKyyILcmeRVPzNM2wWMXiRRFnlfSeRqYOLfAS2YP3szU
 f7mHhFveRj0v5NS8Fr0bsef/mP7UOANuCBKi6ffaIMaAL/zoMAqvFsT9pLqm0zF5aOvXLyAt159
 m8afRYXmHqi7NVZkjBR5jXr9+LhtaiXgTbkUeLO5DqEAwnWI4ZuzcOtvQ7luQvRyIy11DkyHEoD
 ZK3dFlh7AxKuKtoqEtGYInnRTocq6zlRUkDrHfmr+fvObogDEpjyRoNorUZCcpMmef63Whp4oVs
 xrW+zSEHx5u2d5gRmYR1KmVzC6UekKlolSWV3yPLf0TpjzVvLRyL93RaKuNd2UCU7wsJPawFvT2
 z4KSBKt8+m8sct/JgP/Ny9mpFmuMvyJFaBXuH9yOjKxlvL48rIbpgA51Djjj8acsSfMDr3XAqtS
 HoepSBCt4DfAUO8KnxFRLHzVt+YsaNSvDBbU1rTjqT0A==
X-Received: by 2002:a05:690e:1c09:b0:680:a2b9:521 with SMTP id
 956f58d0204a3-680bd5ba6c9mr1841726d50.60.1797593638433; Fri, 18 Dec 2026
 03:33:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
In-Reply-To: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:33:46 +0000
X-Gm-Features: Aa3M54oxeyhMzD0-LoNM4ofe5uA_yFOdBBv-ohvu-2JMbW_fjDG6WyosKa0ayG8
Message-ID: <CAFEAcA_BLVjXNADKzTaGDTvy477+60H-LK=_KOWkA=HTG1yxHg@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
To: Dominic P <gcc@gcc.dp11.uk>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, qemu-arm@nongnu.org, 
 qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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

On Wed, 16 Dec 2026 at 18:27, Dominic P <gcc@gcc.dp11.uk> wrote:
>
> VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
> This patch fixes this and matches the documentation.
>
> Cc: qemu-stable@nongnu.org
> Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
> Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
> Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
> Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
> AI-used-for: code
> Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
> ---
>  target/arm/tcg/mve_helper.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
> index 4a8e0b210e..1457196ef7 100644
> --- a/target/arm/tcg/mve_helper.c
> +++ b/target/arm/tcg/mve_helper.c

Applied to target-arm.next, thanks.

I added a note about alignment to the comment:

 * The pseudocode implements these insns with multiple memory accesses
 * of the element size, but rules R_VVVG and R_FXDM permit us to make
 * one 32-bit memory access per beat. Note that the alignment requirement
 * remains that of the element size.

-- PMM

