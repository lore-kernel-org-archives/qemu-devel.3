Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DC7606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=StGbvr33
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ3ab-0006x6-W6; Thu, 03 Dec 2026 04:58:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ3aX-0006w3-Am
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:58:54 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ3aV-0006QH-CK
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:58:52 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b595601695so68212377b3.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291930; cv=none;
 d=google.com; s=arc-20260327;
 b=ojxB4acvjIEi/ukZ8Cbir94gF4OUAWpBeDqzv3aCDmSui6JFK5pv7nCwj1nJhq+tv2
 UTk5f4r8O7AanzvNBYIwjsl7XjizSUG6SRUzOYpqUrX0Co5+c2FZaZBsGxKhgPXwkIdE
 LpYC5Tbkwm0u49l2SOyYjwqFgRlpOpD3xNYaRLgtecKr6NJe8/CL+JxhSwkvNRhHAR28
 /DwPJqdh9fL94SskhySHOA1Ywn9M2wk65F6cGKLqufwivcjKodlIsWrHjbl7+JppJBxT
 +hMqzVN/BemGHSu8hBjdUHzenV2VgbfzWvD55MaTEARTDudOOF54+MKLlSC+dLnoScZ5
 xLEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eBdxZGguaJYVQBeUcw0c1MkFIGjyvo9JaprOcTAvLiM=;
 fh=pM5jhoBw/5XL68gVrlLOQveXtCqy4STHOa+VyN0sPI4=;
 b=eMN1Eg1poU4S/1B9x3S7wNkmcCxSs+HDs32gWgWZRIqPzahJ4H898CDl9NjkUAQ8M4
 5E0g4/208DQ45lcG02DRq4x4Qj+T/Q8PcsbLuj0r75akW9+JIv2D4SzrR4qIoibFCAhK
 gI8BLmOnHCtrAdLKdcYq+o1F02si0mhNi0PBOo3sXCpzQFJuMvlIseB69vckBFe+DdTV
 ZKdeMV4lLz+mHlzXE0uOyUMHj8gSM9reteCQHpiDB3Ym7o+ZazPcdn3RCYUA0Lfsbf66
 613HHZjKaBsHPPKK7Ov8rNF8p38Gtgkj/ER8oc8nykftFlDbiTExHlbMRQDThLVlATJh
 1xyg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796291930; x=1796896730; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eBdxZGguaJYVQBeUcw0c1MkFIGjyvo9JaprOcTAvLiM=;
 b=StGbvr33BoQyp4fjIat2Ae65lJ80LiIGhiUNClnNEpHLHft+47kwr/9iPBJhQjkwLp
 vyBc0r+4yabjrK1ysNGankFNu1t2JfgJB+uWtSAHB1pxdEyAeLAmBpHt7xnOx5RN85Ao
 qOHDB4dbfm07RFrN20P4p3nHsCdu+2RoXuKLLhN6Y9uS7J+G1daRjuIEj+UxgWvaHcpv
 kKzj9spJzgPAasr9RTzOVIur0UzbLdLQwGbCEuXtL0PaXpBi/NkCVMhTJgj3AirowF+R
 2wa9ttn7jpmGpOhI/rWIQSpPRsGGhSHJgkvEFCgUVTsYr5J3KFJGXOOhrXQ5ldjYVn3b
 8oiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796291930; x=1796896730;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eBdxZGguaJYVQBeUcw0c1MkFIGjyvo9JaprOcTAvLiM=;
 b=zcPZtH7cLm/v0Cz1PnpST6Vo2uP4k435gvw8avGsYxC8pyW5d7riRqueg8KDYKm5YB
 3WnXOc4SSWS5j0hf7hMRb1Iy97ggPM0cZ+Q+nzlNpLKd7DHSOqGJsu+qKbLbcUMPlTUi
 +muVUTwLryFyeKwdufmKUYIHA7s0z9XU38OqlBMpTSiENEs8IcA7EXWa1Fb9PPVIbJ8/
 GwdQ4nSblUmZl45T6OOOnuw5w8H0SvLAjbF/3F8fsJWqFYzVWhf7joNM7mVxpryLxH9z
 S/OAA4YOolFmWh3jxyivQVGDo1LNdBn2mwRPCLJk6tWZtvcz7Yaq5qFklwoOKX4TDFjy
 kcIw==
X-Gm-Message-State: APuU4Z+rjQvIbsJxkX9FqfuNQls1fs3XjPBuCAhz4n0IyziRS475pXGA
 jGu6WxDy1GIOectSazR0GuPge0oNslSt0yQX22OxDOzdvjYF/21dpQJRbwA8Idoglz2+JkOZfA2
 xUBmUSh41f2F7vsg8MF1Wszqs8GbfN1/dRmGvWr8MhA==
X-Gm-Gg: AZFdTZdeHCULlaV2UFGhu6bDMzYF3SsLKSdKAGA/vpco9JEAhVF1Vw7srPwVdnMykVw
 l0XQgPv7VzsmE9FxKkB5ff1U3MwOeoyZVixxJaCKoluh91F8uTgCVdwp8n7CXhSLQKSW6b3acjQ
 DyugFlbFbsxJXbDEWPm3pXsKTSwKtRPGJXJMMt94mwtAkwABQz5zoHVs1gHd9RzfjM9HbcLAVRJ
 wCXfoY6NEeha1A5D6g2TMs7gl5zIBhuhZVMJjEyT5eX0qMLM4utCDA3N3RK4xNgVU1j9D6L0Ejt
 uZCKUrYg+Pl9dxPMTqhaixneGAN0sBBmjALYxCwb7EeMNxZNdI4nlKoUNC0bhFY3DRbGIbTaaKI
 8YVpyOsLf8709yUOPkASQmN6xGRAq65WacMph2IHV53nrEwoPqjFUxGLhqMQaV2XYANjTI+NZNn
 bz2Jy4alVgFkD1I2w07lzr
X-Received: by 2002:a05:690c:6801:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b52047e157mr169614357b3.32.1796291929756; Thu, 03 Dec 2026
 01:58:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
 <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
 <CA+hLWEFvL0hyiZpNgASqsaSUegS5P4LM+arTR5mYUO4RCGyLKg@mail.gmail.com>
 <CAFEAcA_pEwqw1NQOw6Qm_pSMX-h_2KpgzVjLwgTb2-Q=FOGAUg@mail.gmail.com>
 <CA+hLWEFf9z6Mwk_8-cJmTdXRNdCmHXKQZdPyTBHV2FKJn+=AoQ@mail.gmail.com>
In-Reply-To: <CA+hLWEFf9z6Mwk_8-cJmTdXRNdCmHXKQZdPyTBHV2FKJn+=AoQ@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 3 Dec 2026 09:58:38 +0000
X-Gm-Features: Aa3M54qoEF8-vuj16kKznU6r1VCHk-3k-oqtSyYRicOJPKDj6Jlqd3NP8IkX60w
Message-ID: <CAFEAcA9G0H4FJa=CwnCH8jdEKPr+R5VuTB+sOfxTCfaZc+SdUQ@mail.gmail.com>
Subject: Re: [PATCH v5] hw/net: at least one TX queue and RX queue
To: xmphyr <xmphyr@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 04:19, xmphyr <xmphyr@gmail.com> wrote:

> > Migration happens for the whole VM regardless of the state of
> > the device. So in this case if there's a vmxnet3 device plugged
> > into the VM but the guest hasn't set it up yet when the migration
> > happens, the incoming data will say "device_active is false".
>
> I think my confusion came from me conflating device emulation (i.e.,
> --device) with device_active. I guess that QEMU can be launched with
> a VMXNET3 device, and the device may or may not be active. Therefore,
> vmxnet3_post_load() is run simply because a VMXNET3 device is registered;
> whether the device is active or not depends on the incoming state.

"device_active" is purely an internal part of the vmxnet3 state,
and it tracks "has the guest enabled the device via the
VMXNET3_CMD_ACTIVATE_DEV command?". A vmxnet3 device starts
out in the "device_active = false" state on startup, and at
some point the guest can enable it, but it doesn't have to
(and it can also manually deactivate it, and a QEMU system
reset also puts it back in deactvated state).

In other device models the equivalent thing usually is some
kind of "enable" bit in one of the control registers.

-- PMM

