Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E97606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L58/5hqK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyI4-0003gB-OD; Wed, 02 Dec 2026 23:19:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYyI1-0003fw-G4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:19:25 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYyHz-0000EQ-Lr
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:19:25 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-3acef9307c7so117726921fa.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:19:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271560; cv=none;
 d=google.com; s=arc-20260327;
 b=P2eCx2Bl1wdNoNFgLyZGQAuf20gmp1BP5VBmwqTwpRBMZ0rzfhAduLCrod4u4JvUc9
 akrBHKaedY9ZhuhuDKdPv63PpAU/SmlHKLZz9b485uxdUIT2aDMLkQM6KD0Pmw/n2OaJ
 YGOuSbn+PbID7O5SkTmvoOLSFdov2ArV1ziMMpVZ02YHhXLsNSPwx4I+UYEBxUllHFba
 +TNki6jcwuLnBRiTXjC9BdpTyDxVIHxEGA9MFBr0PjikKxmmI6ACMc5Ra/k6G9An8p6V
 3WkYaEuRdi15USK9swsiy+Rwjyg1v0jZth0SkHnaS5AE+RvKpVswNfPXvHTkPeuYJFHj
 Ja4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MymXSADg1ySK18Gvco4iWsWujgsiBpJBxceu3F3zrrA=;
 fh=L1zyfCxquXsQhAjk1U0CZznXpwg393slmKq4cLl4B8Y=;
 b=IhteNuXVJmfnVhSPBAm6qFHq8Yef8dXYZ9q1om+LLznuOhayLl/2hfmOG9uh4BC+V1
 Rk1CNs8YhFw+SpDmNm3TvCTZ8LvI0w1x5dFjDDpCCPwL0drBKaeP03hjN/uoJBa0dcdt
 VuJqfEVKCEUXJjB+5q/zU0QYTnhdH+Ace6lOQuzrgGbWBELLvxdZoyhjpsqMomq/Vhzs
 fZIoj+xnLaH19dt4JJHqS8kfmhobbQGx4VR/U1S/DJ5mWTokplw4/1YueOat5O9nP6oK
 Lq1fQgwqvhgH0u9LGCI6xBaBxzqLavB6Y7luInRIiekQ14OGNkBJNTfHwe6qi0xP5NP5
 Cjyw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796271560; x=1796876360; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MymXSADg1ySK18Gvco4iWsWujgsiBpJBxceu3F3zrrA=;
 b=L58/5hqKh8vErprt+xeMuUit9voS1p11S4UpLEvIvILvVrbv+R7j8UIByqV1BXD6YQ
 S8SpUUCmx9b066ppFEz+HMru2j/zKxRnbR18kH1g/SZDSiODDVAkh/9PtWxzPn9nCCbt
 HdcOoxgMZiU0AY+hKUI3/cDgHNpJHz2VQ2yXLaM76eWVFyiMJav28eyUsfBGx6+nPwpA
 ZRThFiR9CPxWlLsptK+/cHaIk3uzbGu6kvb87Tv/8YuPTbAV2RK47NnPa77Mr1pjFqiy
 dHGTZBIPi+BGZ1Wsbmu82vsP+l0h1RxGKfmqoHBj5qMteGKqna0PLA0pFAUzjNFkRMgI
 3nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796271560; x=1796876360;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MymXSADg1ySK18Gvco4iWsWujgsiBpJBxceu3F3zrrA=;
 b=n1aKczxV8Y46HEvdRfinup5aZV/3CkDjAtdVxvfPdqap6A4oiVqHoH5axUFHIqtkXa
 LCDoQTT/npPnKXDxtRPCbqQYUNN+72MFhLeUPiDD+pcJ4rYOjc7qR5ww50NV0LOQOIy5
 ZNHflhcI6dSdQCv9YK3lKjf+QOEiPMYjqaPOtCkq0nD2KS1XYoxDDgVC3C1/gfbvxvGc
 U3PpjryNx6NE+APujvDaMlWwRAw4tbJT7HVrSP1aBZ6mBXFLLORSghjybYUmdjrLzH2T
 uegp0vhVVCxn5gMOEUo78cMq10ZBdVsNvIDH9Z+xmnAt72fxVknBmsDIfnLtOYjMGw+4
 NK2g==
X-Gm-Message-State: APuU4Z/NxDvcEx5wmohSnbRAz9BynRrsCYpn1OewCwAINXc+jJHEIYzk
 eVGTgbSriMWPpMPAYj4VmYrvOj1jDcYn6qzZb6Uxr6VbUw6WIQ2HgUnUEIw+HeEgKaeSvODFWUr
 jyY2qXkeW5/c0MSTxk6R0BOVXvXvOqT8=
X-Gm-Gg: AZFdTZeQwcN+N9F8FysZYPc1l/SJaOY/AaWO+rAQBqeZW1vgfehJG/yu+wzDkgHsfQg
 Kl1/LuJN9FbU++ovd7t7dO3ERvYdC8DM5X8WR8IK4Z+N2/gvV8RHpLmbwiRWtvl1k/WrFN/eJwu
 UsPLYcLjV7kGLBkzO42VN4tEX3xGF/ufP5rDJeJpWNzIt6i2jDnHDUb5xwdWejiEwW0V1K7ysjN
 OUKXtL6lctRQ29L+QMSRxkR9bc1+jIrIIpBEUBtUgXGZJwcJ/t+gtbMWUnxQXrPenk1snaENEUE
 GkLI3dRKjXzsxrJX8UMQI2QQRzBBp13pRKLvRQEqcteJU1XuPVTXfjaAz+9nO3VL3SnuEUy/HSe
 trfkOw/Mt7vUDx6r+H+9INkhKr28VhMu2xrQ=
X-Received: by 2002:a2e:bcc6:0:b0:3af:ef91:e010 with SMTP id
 38308e7fff4ca-3afef91e33dmr2805331fa.14.1796271559654; Wed, 02 Dec 2026
 20:19:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
 <CAFEAcA-g9n41-XKPEQefbsWA0yawC0mRnsZkVOKE-+4usskWog@mail.gmail.com>
 <CA+hLWEFvL0hyiZpNgASqsaSUegS5P4LM+arTR5mYUO4RCGyLKg@mail.gmail.com>
 <CAFEAcA_pEwqw1NQOw6Qm_pSMX-h_2KpgzVjLwgTb2-Q=FOGAUg@mail.gmail.com>
In-Reply-To: <CAFEAcA_pEwqw1NQOw6Qm_pSMX-h_2KpgzVjLwgTb2-Q=FOGAUg@mail.gmail.com>
From: xmphyr <xmphyr@gmail.com>
Date: Wed, 2 Dec 2026 22:19:08 -0600
X-Gm-Features: Aa3M54qvjm6PPRGoz5RiGyDDEZ6C29oKhhv40AVReDcfzCvGz9AC9Kh1ibetWow
Message-ID: <CA+hLWEFf9z6Mwk_8-cJmTdXRNdCmHXKQZdPyTBHV2FKJn+=AoQ@mail.gmail.com>
Subject: Re: [PATCH v5] hw/net: at least one TX queue and RX queue
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=xmphyr@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The post_load function is registered as part of the VMStateDescription
> that says "how is the state of this device saved and loaded when
> migrating a VM?". Our developer docs on this are here:
> https://www.qemu.org/docs/master/devel/migration/main.html#saving-the-state-of-one-device
>
> but essentially the post_load function runs after data has been
> loaded on an incoming migration, and is an opportunity for the
> device to do any special handling it needs to do.
> All the VMSTATE_* fields in the vmstate struct define which fields
> in the device struct have their values copied across, and when
> post_load runs the struct fields have already been written with
> the values from the incoming migration data stream.
>
> The post_load hook is useful for several possible reasons:
>  (1) where some parts of the device's state can be calculated
>      and don't need to be transferred, the post_load hook can
>      do that calculation and set up the fields that weren't
>      simply copied across
>  (2) if a field is "this is a 32-bit integer" but some values
>      aren't actually valid, we can sanitize them here and refuse
>      the incoming migration for invalid data
>  (3) where we need to care about migration compatibility across
>      different QEMU versions, the post_load hook may need to
>      handle "the incoming data isn't in the form we want it,
>      so clean it up to what this QEMU uses at runtime".
>
> Migration happens for the whole VM regardless of the state of
> the device. So in this case if there's a vmxnet3 device plugged
> into the VM but the guest hasn't set it up yet when the migration
> happens, the incoming data will say "device_active is false".

I think my confusion came from me conflating device emulation (i.e.,
--device) with device_active. I guess that QEMU can be launched with
a VMXNET3 device, and the device may or may not be active. Therefore,
vmxnet3_post_load() is run simply because a VMXNET3 device is registered;
whether the device is active or not depends on the incoming state.

---
Thanks,
Andrew Nguyen

