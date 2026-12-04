Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91370606A336
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LZMjd8aQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZW3R-0002Bh-QV; Fri, 04 Dec 2026 11:22:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW3P-0002BP-Nq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:22:36 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZW3O-0004V5-27
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:22:35 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b10d24345dso10061777b3.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:22:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401352; cv=none;
 d=google.com; s=arc-20260327;
 b=BXKTn/VC7Cia2g7EiieEUUdty7rHZoo7ZOM5fcNjYkAi55VOR4jrHmZ7e9gME5BJR9
 5GQsLoNX8pmn2uvGGT32hkgLICq4m75dn+cMt3fPFmIb+2hA20+QJWXKSggtWoBp+WEX
 Yj2E23ZcK+6mokU8oL7UUR20X3d+B4hRrkkoo/F8dHmhRcjjHmv+aBjWr03srOGcRlRm
 /sUHzsJwSXKNAXwHD+c3XzqDF7OSPrUOGz5KxaoTeoGQwCaE4buUWjduxX8ZmfKXvZC1
 SR2BM9jKodzb+NsdBVnrpsX0ajNjM0lxuEzn00C3IgGuUGyvQwmM+44hKZQe4s30HPXB
 EU5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=X969CxIme8VHrbHVNruB2rEayq0sSLexG9UzM9SUpAc=;
 fh=3XcdnKPPujWCgsoSlfyTIC7mLtr3DNVpLRjg7tPS1Nk=;
 b=EQ5D5EWAuC4HIeVbUlOtUXblgWqquajdYaWmAqn57Xdp1femMPHR8F+BD21uXMeEW1
 L0jRvj29gWsZktZ3UyQb4inCbvvpOq4yLzmc8CKPzLZW62JSARK1AacU56tWFLfx31Fn
 3BqQzaZjA491yWkvMGxRq4gL4kCrRtq6Gh1v7/XimV9QbJOoypHF9Kxfi3pDkrqo6MVa
 X3SOG2NdQW+9GSZwzmlQdS2yRUu/4gieRj/wjRdFdjtIJLPyOgul4W5wV/8Xk2Aq1Oo8
 nTzUFGjPCLycttJE386L9SJj/2HhhW064MUSpEXDNVGfJuYe40e5jepItXMzuIcPrA8k
 VJJg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796401352; x=1797006152; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X969CxIme8VHrbHVNruB2rEayq0sSLexG9UzM9SUpAc=;
 b=LZMjd8aQ2UBkTOMMYQ/gVi9mLl1jcS8/Ll/vw4q3Nz2n9jKARuNqYXlbQQ9i/kXO7n
 cCMfZ1t8dMaIPms/54USVMTwNBt9kBxbUJgduLQ05BC0Sa3cGWCdJiToGnINL5j8WQF/
 U2DaYuAcJdUfTKIddYvz4xZV2ShqbnS/tVjVUQCxNqqSaZ6tZByNenF8vBTkOE6ZYbeI
 trU0I+7+Xw0Kf6TpwV26v97bi9Xiss3O1lYxBDBzqlBDGioGx4knafYQZek3/BDH4Ar1
 pdGw65fvLYoBwCaSfykK51s+MxB1z0RAHs8cfRgtizk0jThxVzlUUNtSTStf50OL+s4K
 Zahg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401352; x=1797006152;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X969CxIme8VHrbHVNruB2rEayq0sSLexG9UzM9SUpAc=;
 b=k7CgeierU6R/fzbws841VzDNUX3khG3I5DxhUyX5f8kzagiyAJVXivVNFN98LszipP
 yvigzq3WzmAU1m7jQ1GiOry0/8IClEeTe+dMVH0+EpGIaZfWgXHxPf7P+wD8dwAdlOZC
 y/UvTmnicXJwJB+ShJdscKg3+pyfe94nnOwml1W68+96X3SZSvK7CMhtTZJ/AfT3zCnr
 o8J6vunHCybZ7viGdf1zgJ4FfUf4YpbMRnSzJEMEFtCP2P8uT4+vEiP7MrnHS61IZznh
 Qw2sOAcZ8blr2AG4+sSd1GTTsE50rN0j6QaogzAH7LiLVyeMM7HA+U+pbw0XrVCvM/ab
 dmrw==
X-Gm-Message-State: AB4q+uEdLWDo3lgAbUimJ7jXATZhFfj6TRFrdJC/7Mf51yGTeQfcBIob
 optOE73N6/eyBNVty2q0rlLwqKMMm8iyP2tOj+2YG8Atb1/QfQrwDoRTF6HMkDJRALjdM/8pHyQ
 Mu8cF0jr8nsGT+/ngMEK4jFOOmTgLMgkUj2tG6G57UQ==
X-Gm-Gg: AZFdTZcUgplSJths9p6n3MpudTMVxL3JwLBoZG/fL0Wi0MH3H7F+uPXyOu923WFtQcz
 rtDuPYK5cJbRHBtTWCvJza7gw3Mp5w4bDiZJxfEqthJiR9O/DrPin2JKrA4DJzh+sB80duHZ+vt
 Dx33bzT3VjnxQgJM+iYiLxdw57ZF+2NoExj0Ya3P9To4Vr9qdk+6YyL2Gt0PiLagc0mZKmfoCDX
 b8WEB/pX9ZP2ryB6iTNNg+y0yXZr5RYeSWTo8kbYeiVME3KZTbcU3gJ3C8iVD20dvBZYx17Z3JK
 ZwPoCP1gDFK5/tsXb44s6GscERXkW9/en8wufFJBdWpgS+mXq2fFOoENPB1eUaHbwfATc5RtUhO
 NT1U+SVsBsEoAtqsHb5J3Tu5GgdZnbZ3ZBlupKkks4X9kB6UreqjMjQhbEma1x+C+zfDl+Spkx1
 kKziprwJDNN45rXeSCz6Rc
X-Received: by 2002:a05:690c:744a:b0:8b5:104f:a602 with SMTP id
 00721157ae682-8b660630c3bmr13164557b3.20.1796401352213; Fri, 04 Dec 2026
 08:22:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202215149.44309-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261202215149.44309-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:22:20 +0000
X-Gm-Features: Aa3M54p6O6y4jnEVOBoE7VycQ1TBRy1A6KxTJ-RvAkrru8QAI6pAdseKx1Hnv7Y
Message-ID: <CAFEAcA8J9CCzXc5myb2F-mgBC8HqYktLAvVd97c4=w+FnmPFSA@mail.gmail.com>
Subject: Re: [PATCH RISU] risugen: Add --seed option
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 21:52, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Every architecture backend hard-codes srand(0), so all
> generated test binaries for a given pattern set are identical.
>
> Add a '--seed N' option (default 0, so the default output
> is unchanged) and pass it down to the backends through the
> parameters hash, to get different random sequences from the
> same patterns.
>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  README                 | 4 ++++
>  risugen                | 4 ++++
>  risugen_arm.pm         | 2 +-
>  risugen_loongarch64.pm | 2 +-
>  risugen_m68k.pm        | 2 +-
>  risugen_ppc64.pm       | 2 +-
>  risugen_s390x.pm       | 2 +-
>  7 files changed, 13 insertions(+), 5 deletions(-)
>

Applied to risu, thanks.

(In a world with infinite resources we really ought to refactor
all these risugen_foo.pm files to pull out more of the common
code rather than repeating it for every architecture: the main
loop and a lot of the functions are basically identical. But it's
not something that seems super worthwhile to spend time on...)

-- PMM

