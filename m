Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFC0606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mZvBTIpN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCr3-000896-Sd; Thu, 17 Dec 2026 09:53:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCqr-000837-79
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:53:04 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCqp-0001Je-Fg
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:53:00 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-680c8b8d529so130659d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:52:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519178; cv=none;
 d=google.com; s=arc-20260327;
 b=DkRUulGZZZr3O1P7t2bJ05JxgH65IRBqzs+u/3JT6OuuEVfbR4uMX2dCBsE4/Ilany
 JOertl10X51CK9YKfqlyak8/q2EpFHElVMkNvX29G+UGpmH0pnky9GwfnIiBvjOKzNLV
 gunkqY/FyIGqF7S/ljEn53H5QsQs86/JApEqDSU3bIVcNEf19i4+9Rii6yABfrLOhsHj
 Oxt1/BnCQdM0wf/qTLicFAx7VFGt78mlnwhn6QXdD/KkUxo4KtJgz7EnxGI32Bgy06Rg
 hFnSuoxfN+E2IIBOTGuYACd6XHaNAMeYzOmiCInh1AgCq0edddUUV5voYb0NRIPnu/nn
 C44A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 fh=uX1qApRK839k0drAgare0hAcRd+6GAPwerzONYp/KcM=;
 b=quc2JdLWtrXZUUGWPzLyVRPfS1lte9/1bsG/oCkrc2esF6ooJ5mt3Uxth999pT+eY2
 QFr/Ge/mtDbA2DsvASFwH3Cb1deYM1dAYAM73OrR9hTnfqcM6pzlVbBjlKKnF6DlI1rU
 o3ULY59Wgcm8cBF5N4YVDnnp4H3BxtSbcRJUvoFQYRvumNvBLx+kmlFg7btkY0VP4+CC
 WzioCIJInXKfyckvEdv5RlWhUWeeKgWKYs2hLAc18HahWMhdYgxcJFhA3DmXSOAWx/Wd
 asB6tiHFGNuMYpFGkEVOE+1AFV5PAe36i0MupDzlaplt666tq6LL+wnMECd1syCITFTL
 IvpA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797519178; x=1798123978; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 b=mZvBTIpNktMGncnfnGKsXvvMB+JBcMALpTypGGk3MQmAcv5S1lSM1Towhok3X3HAtn
 kQOayojFnbUQTLlBQFHMch3R0AYt6b44NpaXl/ZoElqF3VGKnZXowADPjA3ihBovNTMg
 aDMeYL5xzy1CFWUGIOq2nV/uuuYyQ9QupqazOSmC/eT/8OKldQPxg7Ll0iaQUL31Yezv
 VQjyc9/x0TGEunaPHMoRqFzZBCh4immi+yk/HgFiZkzjAqxb7KiGpDaEqBSGCQaoliyF
 uGMaNl81Hm0TGoRpO67O3uCkj0kV2Lgb3BztaGJDbmlO4DaFGihfhdWx97yO651hLnXb
 3sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519178; x=1798123978;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 b=giDHay07JB4F5tfkDcuIHz0rQTqGxffspPYUoHIlszDl49CjR+WSSndZVrBd66Wwtv
 A+50z6tueJfGCDAInyrV54NhTl2w2P7gng1Jk2Dp73pGFiUgm5Fr8LS+CD8qeWmDuvPl
 MWJ1HHF9bXRpHwv6AXEPK84JhNrSI1uCnrAAU3OcnTJ0o+ajf8XuEwTsb+CIEoDXmT2M
 v4GHN+zFr+eJWeMii1n8XX2wA0s9CV6f/tO6jb356LV+MSKvLfJVSZ/w3izVnfM8lBcA
 ksW07rpdTG2/PXR6Y82oPR/W14guvfnwdZSYB0O1mb/4q/STunt3fVsnumglZCVnl0Db
 iSOA==
X-Gm-Message-State: AB4q+uE7ew5Q2Tw0bDnVDhRNIoCvOWzRPUz2P8q+7JGdNw3op33KJ7SC
 h08LGXQU18y/rUAZIx6Jlw6lo+wDAm65zF8gScE1/uOjttNkZXmZSFeUbTcsw3W7kTvPjiOeU7r
 kBSYP80y4d8xCo+bl5bDCrRS0orw8uHK7Ssx/vzuLWU3GoGTVHfInwCM=
X-Gm-Gg: AZFdTZd2z3hGLSQrjNErsj26DRhw0aHMjZnp6F9fSAaAx+oQhHVENWL1F/lAlC6dmFl
 Pufg5RN9tSaWI8j9nfb5h5z0cKij3u55WOPFrDmbIWkehMTW/u7XibK2TYHgiZp8Drh1eB1oeIL
 uGT8NnA8qgexDBlBx060AbZHzmlI2YmOpf+pUJGQMTlNu5mBN5FfNPQwLt88/2rRDE7VB16zSHW
 9kVWvnZW2BZTG+7UnQRpT98dlTy4j4huU3PexrOPFLcdWZt4ddVWrhXw5NCnStaTgGFdILBbqSH
 ePWHPVHfjTpZAJIA6m2hGjaFfhZc2xF/I71LqKdli9gBuRP+kNNORqqJC1dm5rnrPUHCM6kuGDK
 MQrd3BQmZ38Xu9HbwHqSpOxgWPC/cJEykpkI5TcBNLbN3NKeleq4SAo5mf0GXR0PrG9Q+Fcap+3
 a1fCln57nomFgJxTIvW1yKiaT5RicPBjI3ST5O9h+jGA==
X-Received: by 2002:a05:690e:1288:b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-680bd5d3617mr756581d50.88.1797519178082; Thu, 17 Dec 2026
 06:52:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:52:46 +0000
X-Gm-Features: Aa3M54q666cOfOuzAim1UGJrd9MNdD2LZzIEY9_ZSsUMVpcFePS-9rxwiNLOxMk
Message-ID: <CAFEAcA9kj3qdLktM2uE4b+gZdD7di_WyDi3hrxg=0bpLwfPqBg@mail.gmail.com>
Subject: Re: [PATCH 0/3] hw/arm: Remove OMAP1 dead code
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 14:29, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The unfortunateadjective surprise while reviewing pre-QDev code
> in Pierrick's per-DMAC AddressSpace series [*] and realizing we
> still "support" the SX1 board motivated a quick audit of unused
> code we can remove.
>
> [*] https://lore.kernel.org/qemu-devel/20261208225801.1458801-16-pierrick=
.bouvier@oss.qualcomm.com/
>
> Philippe Mathieu-Daud=C3=A9 (3):
>   hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
>   hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
>   hw/arm/omap1: Remove McBSP I2S codec support

Yeah, we still have the omap1 SoC for this one board; thanks
for finding these bits of unused code.

Applied to target-arm.next, thanks.

-- PMM

