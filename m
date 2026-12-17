Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7A0606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BjWUTKHB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBzy-0007iR-QM; Thu, 17 Dec 2026 08:58:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBzu-0007hv-DH
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:58:18 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBzs-0008BE-J3
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:58:17 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b335eeb340so6866807b3.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:58:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515894; cv=none;
 d=google.com; s=arc-20260327;
 b=ZuQc62nLodaWC/DkSJvfjN2G+7f4fFY/70wGhOozbY64YgV4B8U9cHV2JzIHE2oYxw
 hw+enJ4wPBfRYeUEcT0/tyLvNj7+ARtF4xhAojWqVMhnrc4t48MVFyzfWtBwYt/6kqli
 /6Q1A5L8zi3YpCcrZ9nC8P8thhlLWJ0z5zVcckmcQUe6cQNaMJx8OskwadBfCtdJpedH
 7vtPTXFctGlDRTHgjRc/1MIH8dCLeSzZ8l76DGk8xnX6RHOktz1uspQi5e6sxR28oJvz
 vl2MmmwoiQqrfPtBMAV9podYell/J3SYLSEavD9grt/D7cBJoN8X3VlQ7kzCVdyExT8J
 eDsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=aeKSthJc9V9Yj+06qXF//PSrUpuZiw+NP+ZgAoTt6vFFeIwsb+Zgz/7dvtMkBV6x78
 TuE6Jwj04mDDPdBw+tK9RmmsQMquIyO3SfD3rhp50B4RAPaxtfGVstXiqUkag5kDT7KU
 2dU5OrKlfkVFdYxQsobk/Ld1KEWQy+UY+/OEqF168+wHdfAIciJEWnsjaaiFs987yxvH
 1mtJgs+RhQORypat1uLM+GFiP7D0E1XY4MFyI5UrmBeEABdh1Qt2MKYW3DOLBmNNznOV
 Y7pItfpDj1HEluV0k63mgKCmg3ndI+En7SPcakMUSGsIYMcVcWynNwQ7i4VNb5KQ0dYe
 8iHA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797515894; x=1798120694; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 b=BjWUTKHBXZE6XslXi5B6uI5/tjdD0HEkGx3lxW1eaSzNF9ok/GJaqCk1mPAidDPyix
 5UeAIICWtW5HYSiKiwGhtLbTTtvBawaZsyotqG1vDZRW4gCZRW5fIb6lBnuQEQG3G7O6
 Y3z0Z8Nh736G4/oNvOKdYWhaRd2EzWppD958x6QRfkYoc14HhdNNlvfmh0BlGgv0FIdn
 7Q7Liq1/l8uUycNJnWBkn//FN7vzb5v6F5ofG95lKtFYuPLe+99R6Zz5OKuAzBXWduW1
 ZmhHsQcYsV/nsgkRE2dlmdxuZIR40ECzb+UzZeD1OOUrjJS/+ovfyTlalbrwacaltF/s
 WZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797515894; x=1798120694;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 b=Pcg7l9SvMzxKItBMaII1qzmJCQebhruJaKyYXx6ZTDkVKbG+EJdKvuehOYnKLj+7Qm
 39MgyVXtKN8tYplx9Yvj8IAFfWC1b+PQ/cCIiekZBT/d8L2X6DTcG5XXvOoAjoj4PRRv
 Zda0hXE23aWhDM+4xErtAZLiLUNSdDx7wGAuR3BhKz+1H+x9fdHlk46nlIiOWxWT0NuC
 3qcjVm+ZUWmoRkLiN0zpf8Y+ZNfRU+jZn20YPi6PdbcYz7TBA4gi138QjBZC5llXRMbF
 nv0kV6oVbydqEacNXpUIeX6luBAzyLXe721TA/cVRIXj9JpiLP6zJqFp38UsCGJOtqnH
 X/7Q==
X-Gm-Message-State: AB4q+uFq78RpY2VKq/ozgSz0Ybn7CMziDne07Pkl67XrXE73UNk3h/Y+
 Av8O0LZYs3c1HMqOlIDNbf1hURQxHkqiz9p9OgmaiElGlYXuEKPUqiV1yO7LSK0jUV9KGCZM9pD
 IwNmQhLwwGuT8gFg62tyMkRSv60LzgQOcoNMRnY/8Tg==
X-Gm-Gg: AZFdTZdLdnSv5nXtZ4EiF34uySpmr7Xy3YCRHzcmhCZZxLNBJHOBE7kai3M3xXcQ2LF
 27EFFPd/UnsH5bEaX+DXSv4JxDo3ZTGf6ps4ddoGZ847ABua5tydq9vI72onW6BraJXLX3Qtg9s
 DQj3DyAiiiFIR6QmmjFKJaoosQGCfktno7TrzUi7b3Op9mD3lQIwFOvr/9/JYXC7p416l3IC2jR
 VGLRjjfbwTbppUWFDvlvEhIEwRLrqyKCASWxVKhYyB8OpYYhZfCRV83Q7LIloNHPPjXkukpL+Hf
 HDrHTHv5sNiVkM1LJk49pd3AfmcGuw5XTfjJFkrtsYKGTwgkK4A3sgNtBkYN9Lu2nypvFON/hmp
 h6abaYIbWMn4vPGKQblAXouMUhro9Lv7LlCsDNROLVvCzmNqbgttxDgJH6l2IwjTRzjzf5kUpTf
 0hTDmYxgS35K/4kHl5TF1ZSLQEaPo0y9JlYr2zMHoasw==
X-Received: by 2002:a05:690e:14c3:b0:680:47ab:163b with SMTP id
 956f58d0204a3-680bd3763d5mr547595d50.15.1797515894107; Thu, 17 Dec 2026
 05:58:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204173333.2007543-1-boxzxd@gmail.com>
In-Reply-To: <20261204173333.2007543-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:58:02 +0000
X-Gm-Features: Aa3M54r4_SYbBaUzE-KsQwww2fwb1kn_DbwJy2R3BU_P9az1bFyC_zy88bbGNAI
Message-ID: <CAFEAcA9ydh==4NHAjRAFq6S2L-1P2+shrU8grvmSmSwPZq1fFw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1134.google.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 17:33, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> armv7m_load_kernel() previously registered armv7m_reset() only for the
> single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
> Musca boards without a system reset handler when SWRESET.SWRESETREQ is
> triggered.
>
> Follow A-profile's arm_load_kernel() convention and loop over all CPUs
> with CPU_FOREACH() to register armv7m_reset().
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Follow A-profile's arm_load_kernel() convention by looping over all
>   CPUs with CPU_FOREACH() inside armv7m_load_kernel() instead of moving
>   qemu_register_reset() into armv7m_realize(), per Peter Maydell's
>   review.
>
> Tested on mps2-an521 with the dual-core SWRESET.SWRESETREQ reproducer
> from https://gitlab.com/qemu-project/qemu/-/issues/5090 (3/3 PASS).
>  hw/arm/armv7m.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)



Applied to target-arm.next, thanks.

-- PMM

