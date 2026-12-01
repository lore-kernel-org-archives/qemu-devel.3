Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE732606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LayqQyNl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOFg-0001ZY-EF; Tue, 01 Dec 2026 08:50:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFb-0001YS-OD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:31 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFZ-0007I8-Qq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:30 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so12181786d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133027; cv=none;
 d=google.com; s=arc-20260327;
 b=k1SJLjJ6jmqYVgZcSNTjI53uc1E/NfuD3Arun6MYKRijWybl6oagfQXJbpKfjba6Td
 D/1SOxEu4uo843xD5r0HyTCsCA5uIDdPGSSR1H378gdWQFgPAwoGAhI6BZaIkNBkSyMI
 AvbDae8K+pkwdkCUqt/fB0gtNZvCTd72esSGLH9yGrGLTpmdgnW/5vRLxt5qBeSHnHoF
 ezboXS4JqmN1qU0/jaSidJHW8KdqqJfArqGUYShTwHlHtB7Z2+YqwKM9raaToQCuSDM0
 BIGg5XKZqUtAZi5XiGYBvE55cD26Dz2N7Ocpo03LfuVlIwsQtoNhOMhP+tn9KGFS5533
 wGwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=XFSEZj/0c8SBMdrgk5aquni8w0JGhFVr2JlJibB+EQ1efWs9Emrit3Alap+2pE9CIF
 DBbNP+gH9JCUo/+kK8lWChaKB7Q1O0x4uBzrrwcJTbxfGG5RzWHvQvXIjCsGQe0QiVZn
 io77GmmaQdRar35paLgOk19ihIb6EeKiduz+Ti6CAwZAc4F7ugJGrS8+CG5bhh+J+g4B
 cslbc69IUwDdzhUFgPGpKzNvGDqTZi+Rqw3GxJAAVD5Guy6HGUJNxRGU35AV4j4n2CUt
 EiCW6+jEqJsvfHXinVVkdpV9pgKG+VkpR8PNdNsNjDliuyUCflA1aW8/sf7/9Ir6M1ym
 b0gA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133027; x=1796737827; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 b=LayqQyNl4oYrBacZHpujwY7JLcf/oqBIaxXOfL7dyTvdvAVTJ5e4BVvdd9UJBHMCOB
 b6xBdE8EBvSdJJy8liRycscDuz6Tt25pVWBLWMrvnupsafy4RKEtB2SmDGhtBDVg06IG
 Iw2akYxBaNWfo4nGPciI3nGUSySta+v+fXP3yY7TFzLkZNkPrUf25cDJ6Zz/oV5zuJ8k
 JxCeBw0w6PjiwLLYY3hZCw39zLGGPvn8Jor0SKbpnXLPEYzEPCBZJr9huXG2oBWmznE0
 Ccr1MJNShde3Ym5VC1QVo7BcZpPR4l7VM5BHPIjsRJAL2+fFBa1esxqQkb9qXYKs/MGq
 uMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133027; x=1796737827;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 b=EqdInfsUi1qdpAXTYBKS5hexnIG8QFQetQmekA/YEvZ/jio23rYgehFgXtywWHr07t
 m9MpPAOACDsZOaxb+GgpLuR+8331C/lGAEKLeVri+dLWdOZhTBD98BRyhcDarJg2EDjW
 6Gr4XCyUI/31IHjxD/5Wr+obeIFIO8GSJJvWKsoTG/4nA7sQMSRQdx31/7UAYRE6oxdA
 H7hzAViS9RLOXfOVLE/sw6auI3lVI+Gai/Rsdlm8HVofMGtiESCaGEjdFOuTx7EK5lyh
 7spbkFC9uDUDlTmCriP6LCTRj//s0zTqvbbJ4oCztNMMiAeQN3azB0cAm9wpCE4JE3J0
 Jerw==
X-Gm-Message-State: APuU4Z+avKc1ymBB0RI259rd2etJbAZZq4fRl9frDGt14NeF5SNhjkty
 fUzEl7AbVgL9Rsamo4ed3I6kYpSCyZ+aa/Jp8uglBHDEKdXpA8Rruk9qECLAaGg3fk2e6baoOE1
 CExuG7tHV5JYZpEogwxueLURc6XSWLQw=
X-Gm-Gg: AZFdTZcLqPA/t3y7vDgcxykd1BgvlJT6t0QowRQ8rTfwDBDwU5iSWEncTpa2pia9L0k
 xt3a/ir69G++chCVzZumlBpgymPIR0X5VzpDk2bGtjatVJkC5SiGePclPdzuqveZe93EwPz/UvC
 dPOK1bbxT6PezVBL0URxZuJFUAf7eHQvDtcSbWMsO/ZgX5THn3l1KXzl/oP/HhedymZLbP3FyZI
 mirKh+tqwMfr1eq4H6WGRXCM6gOM/ONdC6oek2yzjsPwyKK9zMrkvqC7hP1oV3vcRmHYarRZVlP
 i3p7SM6v0t4hD7GwAxPKY/EMIrUn1JsdjJOpfUn9AnBXhIVrpdKW0/nInWRN15lUoF1tcGq0y3N
 xCWNlblwn2G10DAvGyGsDuDFcaUOaP4aDWGqFi+28tuU3lUPPYju2z681M7mZjpHYXr8=
X-Received: by 2002:a05:690e:12ce:b0:67d:b309:a242 with SMTP id
 956f58d0204a3-67df4422c5dmr14526548d50.16.1796133026794; Tue, 01 Dec 2026
 05:50:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:15 +0800
X-Gm-Features: Aa3M54ry9nHD7qu37ZwPEM6uMDbKbZTfp49c6QzytE-7ltj-ULJGA1nelT9YUVI
Message-ID: <CAEUhbmXYKMdCwokhTpYKOpDKDn=gv_2f9WyRRzyAa3x31xDmnQ@mail.gmail.com>
Subject: Re: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Extract the core reset logic into an xhci_reset() helper for internal
> USBCMD_HCRST resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in xhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

