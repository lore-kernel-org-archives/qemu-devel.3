Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D106D606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dphUIuDj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOEj-0006nz-WA; Tue, 01 Dec 2026 08:49:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOE8-0006Up-6K
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:49:05 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOE5-0006jd-SE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:48:58 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13101596d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:48:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132936; cv=none;
 d=google.com; s=arc-20260327;
 b=SpJ+t41dkd8vP34zmcznOUIYENJwnU64l9P5B529cOgeWvZhuLIs38ur8LIAjUE7Pn
 +/7irwtIWuYPziwnYE2wAiWzsAZlRJVdaHZsdaAWSOy9KFtJ3GHrvBtySwiG43rC4IAR
 t216tilQG7JjL4m/9EB6JU4uDdtWVo01/VPq0rAHPsrlESv1K3ptwZ0pMKmyblXfaT+4
 ktuz3lxG5eVuRjx86SrfU1sqygMHyVOWeKAumRdD4UR6Oba3Ws4dBidVtFrz+6Hpg2Zd
 s7Iad03ftqq9FLj7D0m+Q2APXCeR2PmAWwvG/OtI7HFYgxpxf1CQxPfFJ+aUvs5N8+Xa
 66iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=XMJiTW/jTXea+KMFJ64XlOd4iVjNyoOrJDJB52tVgHx0gtAWS+/Cn7FJxcKf5zNw2a
 lCsGp2FWk3VZmDAKx8i/wNCUUiHWq5iX+h6oll+ymFTUDlgiJYB/yQxkHE29yz91mIBQ
 UPYeoeEfXVuJUqpzTzecfI8xIiTDVCdlRT+RJWbrOj4MWdKk1QQE5LlR1VvSnKXLUjK9
 nzJZXS3vBIgN6d5XXZCAs0Q6aecEJBHWdvsLgrmNCOw+MboRvc0gX+0fqxFp131NgwpR
 2FellfcVPCVvktkU7zy8GmpU+Nv3n2PmFiy2zo38MsYvA9jDmE3ce+ptjHznTVJrBQit
 q2JA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132936; x=1796737736; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 b=dphUIuDjf5Tr79333WqzZHwpFeMbTNLQcXKPTf9RAR90vryMq+iZ6yr4fyUw40IJA/
 iPF1NIUAX4WRo2LS4XuvLF2fMjDCYTkNx0hHlShsRvDouog6I0OUC9r2Rn39OE9jHfzC
 +yoRYvxW/Ef6nEGQqab5HQs4VlX52CYFxL9FLPsfpNHTXJvXQSXou/VT335+6M0kd2z6
 3/e1fF3HhqAJFvAYAf7B3Li1dnHSEE0nALM/q8KuytS+HFmFVJ3KIDfy6bBOtA+Oec97
 vzlfGUvFFp5eaVp0c5tBjwX2nLK0LdAl6Q1F8Gph98kfJXzN/B6ybzML5g80mgVTV5a/
 3R5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132936; x=1796737736;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 b=0WDD34sV9N59uhn1ibMOp8XoRIlRkJAsZ56YrnJyWwcppGNP3xL2gkxKmcpNIOpuQ3
 avvKSteU1uxG0Uf49wMupiPUBXivqxBdrePRaUFfhQPkmD2lMNfl9gV2T9dl9DJp/D4/
 tnKLIa8U9+8g2u/r+8HUei5gIhhkVVSqL0dyV6JdeO3TSMmlYf5VfSKY3BANk6SUazpT
 kLZo/JArW5WObXHMUpiqaXXf9+tLiu+GrvpXqKhnM2v/ZmZRPiiZObcppV4MKGH03gIV
 Pomm5WAGXUxYaREhdHfGjbzvA/PN4xxRuGwxSBKJBuAaFzEO33TOtzjKugOR16eZg54y
 Z9og==
X-Gm-Message-State: APuU4Z9rX2d7Pq41KaRf4Yzba5upilPf9RajpIIGFhkPrz4xJAN+GJA1
 scK8d18vxTPQt0kHl8nesJJi5/bGxfpS15tMwSld2eVogynGQL0HnXz0ceVg03914CT8C+ckEob
 JSo5mOIGwmNaAKFBzJg4slzO2b+BQrADeFAEMsKjDfg==
X-Gm-Gg: AZFdTZc4Vp3U+4NPat9MLUbKmRrslQY5sLPuv3Bzgry9rdCjo7W1dRncyKDzdWdYsdM
 FAJ6P2+gPM8ykUkvvv4iP5/znhm88vn0JSC4zyze/KoDPMRG0CV3vfWH9t/T64K7vYrfH6Wi4t9
 O7Umkp4ze+X3dqKaRFTGo0M7esCv4X7/+VJe1ESrTzhZyo6O0cU9XYqkrLb88VM8wfPFzGnq+t6
 0r1cbciOmFMqr4qLaMrE3ZdzNmAnZQy/ng+GrJax1qCTH2U5EZz9oi1sRz4/qmrJYtIIiGz5gKd
 d16rLxpd5cXbekcwyvW/vg3kNRaYuWUY5Dp76s8l2TxGyBfoBWUHv7tDDxulqudCAnNbMMgPjCd
 lxGW58NfJB+wiecDXm4iaWAcvPUolXrkE+pHg4X+a7L0EYiR/Qcd/hDpPOPyIWy+7+c7oG3qtRF
 xAjw1V5aAiD0ab
X-Received: by 2002:a05:690e:43c3:b0:67b:e862:e228 with SMTP id
 956f58d0204a3-67df4464ef6mr10945358d50.86.1796132936511; Tue, 01 Dec 2026
 05:48:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:48:45 +0800
X-Gm-Features: Aa3M54opTXcaCpWClcJxmWYjahbsRLfSl3PsfheJ6cP-Mcx87qbLoBt3UiYu33k
Message-ID: <CAEUhbmV3c6H4hGHbG4oNSv++96gf9reo2gLxirpv1ZKwOwV2DQ@mail.gmail.com>
Subject: Re: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> ohci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ohci-sysbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

