Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508CB606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g4SVq7UF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVyV-0000X3-SW; Fri, 04 Dec 2026 11:17:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVyG-0000WS-5M
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:17:16 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVyE-0005WD-ET
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:17:15 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b60552bebaso10743337b3.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401032; cv=none;
 d=google.com; s=arc-20260327;
 b=coHloKZhE7tnDyHQp0ZnQANMaATY8mI+X3UTVPpIKFx843cepZl1xzz3Jlkspcfrhw
 D8H3fS49/MMw1AS0L5skgV8YwGXtv4qcjLO2Q4A6Dfnzfa5R5T1F0L8n/Wz06/JmEgYD
 3L2B+8rr1BbH7GzujTaEHfD5APLR8Y53HshAHkYtqHVzlbV7L4RtJ1+m7fyN0OVtDVBI
 bjmUGGmXchSbvalIgrsJr4ot4lMGeScEE6mZ+1Io1WaNR3MA94ur4MD7vBJh/8KLaOyy
 RHkcYiDsey4+TrR40+sOSA3O2SjS02GTTqAC/X58jtuiNxbazyggLOwZjsO4l9OJg0xt
 C4fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fHKOmcPvP8oQQvH7svWLMRY8Y68CEED70+GjpYK1M8U=;
 fh=3XcdnKPPujWCgsoSlfyTIC7mLtr3DNVpLRjg7tPS1Nk=;
 b=RPG0UvRjKkO9hWIxXTxV/tzlGvKx5fDlJ8NucOAc3l3fRzhuhjfNPp+CTg30aqGp5t
 vOGmJmO2AwdoTanW/i3IwJUPz0SOdjLT111qY2bMGQGChXdWis4tOQQuoe+bxJRcgbDh
 82vOWqU1jdsLXfkAnwHPAV69i5brlExeNlHwl/04pzh01cTiWR1Rkh0Uqw/R9yRTB7HU
 UsW0StKSXqxIPvGyiiuFQVYTcf1vb85+i4GjdTyjyzFicJF5MUVxgtBTp0FFYqKbv0UE
 jEOmJ3L0qGBT0bLFzEonLTEAHGLU3KUe4L97ON6rhhhpIag38vAeXvgSMUElkp/fvT0w
 36iw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796401032; x=1797005832; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fHKOmcPvP8oQQvH7svWLMRY8Y68CEED70+GjpYK1M8U=;
 b=g4SVq7UFKSvqTkZCjFScWxv7XvdIAMLbQJM8U0bTJFiDVFGxj88tjWqQYIePFDxkAX
 y6w7F0hAgXQ1sbqKulai1GSYQwbz3YEIdYaLSfh4xxL0IHpb5cJz6+JZsOuR3Mf65voJ
 LhX3kkgcXmorCxwseAiGEWNQYvE8J/AwABwp/1Zbi+5pdCUPvoOqFysv1IKbllBK41Km
 zcAnyjMMj+7JrCVYKC89/vxeIulywYbgDC1kNwuNgp7eoRLOQv+Z/kx9xEgb2RqkZNLq
 /vw0dJ0/bzSUZnC+jeEel2tSl2k4OGIeDph1ys0X3cvKwI2eL+KWzno11jn5QILSU/6E
 mh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401032; x=1797005832;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fHKOmcPvP8oQQvH7svWLMRY8Y68CEED70+GjpYK1M8U=;
 b=hGdWUq1yjyg1EZNe7e2gkvHD0T3TMkGyZjpDaHMe9ZumHmkjIJDu1riokF2DeXhxCD
 WbVwB2X5podK3ccyw5ieWt1t9ZUu+wbAyq+i+/9lvTbep88hh7gwvWRbMCVBmKuo2rSv
 l5aWnS9ylEfCx4GOauG2abqKdq7ZsCPZTBEky9m3k6N/ELgLyHg95WKnCDHBMIhMVF8f
 zm4D2E9Eenvg7DKopRzuH+y68ajkqo37aUdMbkNZasf02Ut5EHWTwlq2GkHBn/6AWv0C
 jDpehVuhPn9hdK/RMagUqnUEH9Xy2zudyJFMJGWFjymiOapnUqRomfaNtoAm9dDKOdWz
 1vpg==
X-Gm-Message-State: AB4q+uFlFlDAM2IPLQPqnID5Rb6ALvgo6Aezma1W3DmRnUbGFlaHlMIH
 bVjWcWXLBvqr3bvVSULgT7swueIjBAXAp3FG61cSElGFRjgfJzJkvOoy4MKcHFx36qrTeNp5682
 ro8OJ3xcRyHbP/SUn1p07oVMUB03ULfYXI3y14HGP6w==
X-Gm-Gg: AZFdTZdqFwYaCewlOCougpxnjLC+my3Gg5CCfnEpdnNOoY5G/tG/c5M9arnnhAqs0sD
 SmsDBojLZomUKL+wvi0ZntGWT+H9m745Ci+hU5ANQB85u5WEQqCHwqdy3fQoxElRAm7p9zYD6ZY
 xmfbYBr8XGIQpKHUYd08nM/MTwoeZ/al31s1ohlpxu9PUcZjUiPvFlqXi/tjh9ragJ2jdtpJ60Z
 CZWLC1JdhoSVgGuGq1tqW7TOKQi0jCOb7XY9pDDEDy7mWVCSC9hhUAJ+ecS44uZomXipJ5ZSoOK
 VikFWgAygzUVcCKtq5DH+8T5XddST1jWbrUpEV4e5uMDj/SK7w6Uan7Rx6E2D8r67EwtYlzryEO
 thWzhKLdPfvtipwheyXYcRG4YwquLiyHteW67TudFgMB4SFcbXmqofjThMDU+P5c7PppPFv2vB1
 5CPpM4G4ibz3tpXtwpfJYWc7rLFguJFmUsis7cxbtPgA==
X-Received: by 2002:a05:690c:260f:b0:8b4:c71b:e4d6 with SMTP id
 00721157ae682-8b660d64e7bmr13437687b3.35.1796401031779; Fri, 04 Dec 2026
 08:17:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203072251.54207-1-philmd@oss.qualcomm.com>
 <20261203072251.54207-3-philmd@oss.qualcomm.com>
In-Reply-To: <20261203072251.54207-3-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:17:00 +0000
X-Gm-Features: Aa3M54qUPdovuZWWosdsQ3Z41lvjzZZV_A6MwS8GUV1FPPSy67tmEL-ig9ZO1Pg
Message-ID: <CAFEAcA8B0=VJrxwDhydd9zB=5eG=NXiN6q8Ft1q8y4A4GEa4sw@mail.gmail.com>
Subject: Re: [PATCH RISU v2 2/2] configure: Do not link Makefile in an in-tree
 build
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 07:23, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> In an in-tree build, 'ln -sf Makefile .' replaces the Makefile
> with a symlink to itself on BSD ln. Only link the Makefile when
> building in a separate build tree.
>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  configure | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/configure b/configure
> index 6ba8f45..ccdf63f 100755
> --- a/configure
> +++ b/configure
> @@ -191,7 +191,7 @@ fi
>
>  # Are we in a separate build tree? If so, link the Makefile
>  # so that 'make' works.
> -if test ! -e Makefile || test -s Makefile; then
> +if test "${SRCDIR}" !=3D "$(pwd)"; then
>      echo "linking Makefile..."
>      BUILD_INC=3D"-I $(pwd)"
>      ln -sf "${SRCDIR}/Makefile" .

I think that commit a4e1d9376d95 isn't really right here, which
we didn't notice at the time. The condition
  test ! -e Makefile || test -s Makefile
is "if Makefile doesn't exist, or it exists and isn't empty",
which is true basically always (since we don't expect to
find an empty makefile). Maybe the intent was "if it doesn't
exist, or it is a symlink"?

Anyway, I think what we should do is go back to the original
"link if it doesn't exist", fixing the problem that a4e1d9376d95
addresses by always setting BUILD_INC whether we're in a
separate build tree or not:

if test ! -e Makefile; then
    echo "linking Makefile..."
    ln -sf "${SRCDIR}/Makefile" .
fi

BUILD_INC=3D"-I $(pwd)"

thanks
-- PMM

