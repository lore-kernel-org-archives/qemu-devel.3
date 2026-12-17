Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A7C606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CyZALtkI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe95T-0007Si-1C; Thu, 17 Dec 2026 05:51:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe95Q-0007SH-U7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:51:48 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe95O-0005P0-UG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:51:48 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-680a9acf9d3so516437d50.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:51:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797504705; cv=none;
 d=google.com; s=arc-20260327;
 b=gcBsMbRCE0F5rEZ4KOd22UycjjSmAgTKQHGHRaAosjf7y1kaRbEaJDZuHk3+DdH4dQ
 75P2w3aP52FmQnlDj6yDmiZMsCtn8NwwmpRK1+qySnWeT3X/NMFMKzrqMsMvxiL5tBGf
 Gf18+LO37PT6GtowZUM81l2k6GVzwhZO3ZZkpcn6QVZ0Zcbjon0EK7ubHGze0fGVeL/b
 21PXKnKm6Jbgl32Nx+mXGx3/VATyaCiVJiiC2/Y/qUZqYWpgtHAAUqfjAbqFuyK1xvyV
 AcdNTpg5IRNGZu+1loC4DT2InngL9NlZGNJOSa2DzTXc3QH0i2KSfgzlptxuSZmWdpno
 DUnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=50tnuSfODwNI0lOSoMLV2zzK/ac/tduhSLIdgbo1P0Y=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=HV5a1b3b2uajNnbmakdAOhTJesFR4py57IDJtV8mQJuxN44EsUonsVqKKwNZy8OrTK
 exgpodt7rejSBIbMyG3ZiNmxk2CidEtO1bsI75/eDIXctMO9EEoC5JZZwkECqzaFySci
 tzD6Jd5IA6m5NbOXdU+o9XLyeJnLH4Bkp3Vo17VWWSLORs+wGBl+7eJHlNqvn+UvPrcM
 9MsksF9eVanSm/VHlAkjYgGXKUAlypIkBr8iHQiy7c6uQ//3Bmmg5p7YPdM83z6fEt5Q
 PfmaOtUf7ABYdFXjAbAOnKEShcZje4uSXPu2C++aPRx0zpNThyOdaRII7As7Y9m/SRLX
 6mQw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797504705; x=1798109505; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=50tnuSfODwNI0lOSoMLV2zzK/ac/tduhSLIdgbo1P0Y=;
 b=CyZALtkIXiPN8bNqLdrougq0G2izmH8PmDFWr9ESJpnIPku3reur6Xxa3qj7ULKLri
 iiC+UWfzScNkXbXNLfiOapQkLFyC6h2/ktaA9YtOzAv/XL2a9ZzN0Q3sInE/L7IQeYvU
 M+/+oVkyejhTfVn8zTDu9TaOmNURF5o/0PO3YP7UfdLBZFNEf7q7Vg9Xf642Ywc8NHMN
 DEKfibNNCrvf80rO7RmdXWTZK58phmYafHI71Jaa6jtHVlwwV3SzApY/ZEpw1sGGA1vV
 MZVRJLCqLeqgrDTvHJ/kLI0pIZs6MMjP/2aYP6t5+LnOcxTBiTU+225R/sMPlFnajsU0
 vU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504705; x=1798109505;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=50tnuSfODwNI0lOSoMLV2zzK/ac/tduhSLIdgbo1P0Y=;
 b=irehsGQHfQWHxmRc5flNL2fuuLm1BLAK2RbGCn5x0JRoZ3sGrj8kM6/Gn+cEPa+QHI
 PPxehmLEzGrqLTavFmJA/bxpHfqs5FuODIAW6Ou/FktSHeabT5UTzfQETHg7bxEVj07U
 zFGjfFKUyoC1Hc8kfjh5nH+spIDP8FswHZeMEMyOTIr4LKLf/2gWdOJdO40IvcfUYLN8
 vd6TzNpu8FN4qe0e973KkYDMMdq6KCkAuM8bwjyPxk1aLKmpiuU6/ZbmkPcdtZuIxCKQ
 ZnxBGOR4s3SEfstRBRp2SyJVnHOqHtYXXnGobsa4Al0W05rYNTY1jIm0cVUCtNK7zQij
 yVRg==
X-Gm-Message-State: AB4q+uGAyUaTrtDRn+IMwCetyW/ZXJJzKuDCncaU8NFbKQDESvR5uQCz
 DqJ5LhBcvjLeoKbHSVOeepKh9FQcZQNQIXzObi5iq13v6F2eH4mXG3F6bHzaRLxwWTJIA5fbabk
 a12Cr+aaRgasPKIjEeT3ff2cbW0o+hlLm9ULa5OKnHw==
X-Gm-Gg: AZFdTZc/n2mzQhTjTea1E+3LSnTYSMKnTot9RJIBSW9H06LoMc/d01Vt4Toxe5C/NcI
 iGTzUEWYUApGoUufYkRymp/adLlS/SNHo6fzhM8nZ0oIc9UNBENvCU6fXqHrpnEvLHJz7YY9lew
 VgcpDxGocHlIgKxM251jYRUpFFzppzmTR5Y0Ijvi9AswXCesG5uFYLB7gY+REaV5aee9nVl9qKC
 cjKhg5YLYV85bplFFGhAc8aY2oYTXgHe8RzCaIEhH1rFDoUF+nuRDu/NRr6WyTPhFXTQuG65PwH
 7T/3ngCv9eXAl0mnkSmx4KDGxIQnXqfQJC7kT/YsFyaRReM6zEM6bP2WOgFxaC9YEwi1qfB9eQU
 LXIWKJLxfd5xVKnzx/6b9giEFo9Xp+Fi37xAEEGkU9sN5ltBC8H0mZgEdqlIdZdD+rt7uT6PCQL
 F2+xoMj4o9tPLTt0xJLsYqYHvMF3dlffsMv0GAxezoOAPJJxtg93KQ9s5zWwT/Lmk=
X-Received: by 2002:a05:690e:4808:b0:67e:4934:63dd with SMTP id
 956f58d0204a3-680bd377762mr356584d50.15.1797504704485; Thu, 17 Dec 2026
 02:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
 <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
 <20261217053225-mutt-send-email-mst@kernel.org>
 <CAFEAcA_DPV=26dMXRnBfyS0ErAKnRs-uy3HJ4u21zHSxJ38BfA@mail.gmail.com>
 <20261217053850-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261217053850-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 10:51:32 +0000
X-Gm-Features: Aa3M54pGbTpmQulQP5qYcthEuw-cfg8PsTMLgNH8TtPyYafzH9lOTcD_ZmAv53s
Message-ID: <CAFEAcA8623HyV=JM6_UMDcCXH3gCU1m_x=k+Rqbt_8v_oNb+3g@mail.gmail.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject,
 self-reset via MemRentrancyGuard
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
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

On Thu, 17 Dec 2026 at 10:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:37:21AM +0000, Peter Maydell wrote:
> > On Thu, 17 Dec 2026 at 10:33, Michael S. Tsirkin <mst@redhat.com> wrote:
> > >
> > > On Thu, Dec 17, 2026 at 10:30:51AM +0000, Peter Maydell wrote:
> > > > On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > > But how then do we use this to fix virtio reset without breaking pci config cap?
> > > > >
> > > > >
> > > > > virtio PCI config cap can be a memory write through ECAM and doing reset
> > > > > through that is fine.
> > > >
> > > > But the virtio device itself isn't expected to do that write, is it?
> > > > The reentrancy guards only trigger if something further up the
> > > > callstack was already inside the device.
> >
> > > CPU writes into config cap and that writes into BAR.
> >
> > You're going to have to point me at some specific code: I don't
> > know what exactly the PCI config cap is or how it's implemented.
> >
> > -- PMM
>
>
> Apologies.
> This thingy:
> virtio_write_config:
>     if (proxy->config_cap &&
>         ranges_overlap(address, len, proxy->config_cap + offsetof(struct virtio_pci_cfg_cap,
>                                                                   pci_cfg_data),
>                        sizeof cfg->pci_cfg_data)) {
>         uint32_t off;
>         uint32_t caplen;
>
>         cfg = (void *)(proxy->pci_dev.config + proxy->config_cap);
>         off = le32_to_cpu(cfg->cap.offset);
>         caplen = le32_to_cpu(cfg->cap.length);
>
>         if (caplen == 1 || caplen == 2 || caplen == 4) {
>             assert(caplen <= sizeof cfg->pci_cfg_data);
>             virtio_address_space_write(proxy, off, cfg->pci_cfg_data, caplen);
>         }
>     }
>
> and similarly:
> virtio_read_config
>
>         if (caplen == 1 || caplen == 2 || caplen == 4) {
>             assert(caplen <= sizeof cfg->pci_cfg_data);
>             virtio_address_space_read(proxy, off, cfg->pci_cfg_data, caplen);
>         }
>
>
> so we can have:
> ecam->config read/write->address space read/write
>
> and it's valid.

I think that should be OK, because writing to the ECAM doesn't
engage the guard for the target PCI device, it only checks it.

Do we have a test case somewhere in tests/ that exercises this
so we can be confident we don't break it by accident?

(But also if we need to we can add something to the MemReentrancyGuard
API to do "temporarily disable this guard, we know this specific
recursive access is safe because we validated its offset and
length and we know the callee can handle it".)

-- PMM

