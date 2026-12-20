Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCBD606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Te5Sz4Ko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfFTO-0004Rf-LB; Sun, 20 Dec 2026 06:53:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFT9-0004OQ-QS
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:52:51 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFT7-000517-NI
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:52:51 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-680a8ef2164so3509078d50.2
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 03:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767567; cv=none;
 d=google.com; s=arc-20260327;
 b=hRo/vanORmURDaVovNe5Z9fG9MEiQWoQbVi7+XOiW6oZpezqsXlh+tEZJQDjDf0WCI
 NzNKQXGcCmftz4b3vV6Tao9ahdONz7DUHMhpFvcmQ2J+usos2n6xPmub2LIvBQ+v+iK8
 kKT63hVR6n94oaCYKWx+Xm6I5juSAFG702Gd5SJZU1IiHQCYdZdfJOQvRk+jV1CPcMp0
 3lx5ojN/7kCHa0qr250YMeb1VbyYuTshG4RUP+zPebJXs1zo/HqdFC+EjgwYKfMPjAPC
 lMOQ315nXGlfgESh5e2Rp/JCjEsPDfsJuARXbbwAz6RqxWt8VhcCEGDd9C1d3+M56xMZ
 j02A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 fh=a8WaqiREQEmMaF1ej7prlApGKAyDQNRGCgCvagIcaxI=;
 b=oeLDuMPXNQJr4CuSWpVjBo/hVlvezYt1fOpWYfdaKPU6pJkLb261Hvnc2fG7sfk4YV
 JLnvFMHQNZhe8sP+jqjbgkfVgkTrKJsAzj74x7VDdBhYNwtHIvSHaTgy02fiVL60YhQF
 uIpF8oY80Za7FztLokPjVr6AoZ6FOGzxYLD82PYvmt0rGxSmFfP0af8IOjsYRlXPaamf
 s+WqW7ndAHbDn5V46ykpvdT8pBvWglrGUXIgRo/TZs3VF3NtT+kvmVUcV4VScWU9VGKK
 tWyhZ+UZrusI8fOnA9r6opWx8vnPiUvEJA2FlLYvNiuGNNn6zqapDrYcowKa/UR+xbqg
 OFuQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797767567; x=1798372367; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 b=Te5Sz4Ko3DD2lh1ltluJzVCM+cLmN14ND7smabIqkSvaUaK4z0/t00XIS9EcJE5SKW
 CY4Lszb46Y5zUPZ1ng50/nwG1Is5wtoYEs5sIl5efO0Z2A1Luh30MlQEwu8PeSNcPe6R
 sDRs/kz6mbhDZa2eyGhDGYsA3z9rWIpimQrrqxgIzdndTOmqxBDdZCW9PkyPhDR6jVCP
 cKW5/pesWmpBTcD7qp5/A1UE08jJrt/qdCNyxKcfbNoh01qm5mDNGUNiat5dvGKK6p7j
 sbyj3ujaJdMRAeUkoJMboTJzAJg+41ZdOjAUYeSqEviZ9phiCg76WwyKQqTT15rxA/qL
 DjBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797767567; x=1798372367;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 b=umOV1d5r2AlGdivO3K71BAt7Sh3mTssB3xzkogwdxwZLNYoulKSoZJBr0VdFYz10AQ
 13F9T+2cF+G76sRXNSbWI4HtJNc5mqWGQJqo68/Zacx0B2Tv/1NxRZ/+hKtYuQUmjxO4
 8ZspiCqbHNFW9C1mU+f634XGpc8SaSpbLk/+vtkG4iXX8Bu8mL+zPcCmwi6L4S+7p1qr
 MMvQ2CPw/NuzZgHo3eYYa7d3OQ7e8pMeLnGH7Fqn8+VUgFgbSA9PkcBB+AEVthQEYhBC
 QY72GQu1exuAfU2f+uyW01em/aZ/fd680ZNa91Icno0wHuaqZF9TVMYwQCXM3Zij740A
 U1Yg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbzIgRqL9XTiwfAyC0vJ3R9YBeF8K5l5e+8bGu8g+b02/3YkLJx6Ki3bSaVWRAq0MHNikyHFA98jCi@nongnu.org
X-Gm-Message-State: AB4q+uEN6MH2WfGuaf1fueDU8DCmwB2ZAbuLPdslFRFotTKrzPMrd5bF
 QpKUZQvQ1cYsGXksE7miAzlJco6h1pszFPzH0luDGZquWN13DnOXMdupeoxf6+torSyNJKy8t0l
 5yfZDsyDQmTo9UO3J3kC+i5V3Msi7BKt2YeFKII2bOg==
X-Gm-Gg: AZFdTZfRuiyD4M3NUqO/AmAUG2kO6z4MzdXPTMXdL0juoLnqtUTcf73z8UE35V6eJcf
 eodHQ+ilEO50wFmMmTHjPQ/8/VurqvPET4uLVXV126rj0ttRYcWKH1Mgvw84lqyNd+2yJLbHTNo
 QK5BwvTbW7zFDY+ySLLSurfnkX7ftLEJ2aHIXedDBNPN6HyG2JDoFgUlrr+kIamrNlRx5D07Q5y
 Du92DG73sGHdlhpLdbmdq9C8gb296C4HcN6Hq2K5Q2YtvRNnJpS4SBc4m6BNNZHaymaKnoDKbyI
 xP/3m6C6BAfmGKehJDBaTTF1KsYjqxVk+e4FSkxd4WfcaFhDyKq6k9ePDsDmOKw0fB/g/BqaAcP
 nV2PJBqEUbTaGhzkRksC9Dknueq5R2vGAv5abmK96rdilGKwa+3inmJAYiX/Na0pmPz/tEYf2KD
 srBtfnkdnzWx06PFxbId1qMPpq7QWVgj0J/MZ0tcthaBLwp7OowhU3H/kJ4Eoxyrs=
X-Received: by 2002:a05:690e:1508:b0:67d:a47a:599d with SMTP id
 956f58d0204a3-681da788262mr970472d50.27.1797767567571; Sun, 20 Dec 2026
 03:52:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207173529.4422-1-root@wjsota.com>
 <8fe58366-df69-44d4-8c3c-d7b6b89e8716@tls.msk.ru>
In-Reply-To: <8fe58366-df69-44d4-8c3c-d7b6b89e8716@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sun, 20 Dec 2026 11:52:36 +0000
X-Gm-Features: Aa3M54ohOZjBIoD5PKqGVOZ6GbX7m9-kQnWNbhRBAWAY8f_n_GoDPaaDAVc6OEM
Message-ID: <CAFEAcA945n6rZ0m_E_mZODXx_X0X4wKoK-pcSWD_TKSR=yB+4Q@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 QEMU Stable <qemu-stable@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 at 21:37, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/7/26 20:35, Solomon Tan wrote:
> > According to the Arm A-profile A64 Instruction Set Architecture,
> > the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> > neither FEAT_SVE2 nor FEAT_SME is implemented.
> >
> > The feature test for these two became aa64_sme_or_sve when
> > DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> > still use aa64_sme_or_sve2.
> >
> > Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> > Signed-off-by: Solomon Tan <root@wjsota.com>
> > ---
> >   target/arm/tcg/translate-sve.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
>
> Should this be picked up for stable 11.2.x perhaps?
>
> Doing it now, please let me know if I should not.

Yes, it should -- sorry, I forgot to add the stable tag when
queueing this one.

-- PMM

