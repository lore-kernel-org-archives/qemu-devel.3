Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD4E606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bsm+WUhV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbipm-0003ma-FI; Thu, 10 Dec 2026 13:25:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbiph-0003ju-Qj
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 13:25:34 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbipf-0006Sb-UQ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 13:25:33 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so557717b3.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 10:25:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927130; cv=none;
 d=google.com; s=arc-20260327;
 b=XBP8tvrOq2aDlwdzqiCcVE4SJOvBsIIwKOKzYifQWO8fHZbCYDYKWnuPfb6Bu9q6uG
 dfLwijG40lsCMdw4kqliRf/SbFoia7UdtNlJTN+BF5eNMbS5XyWzOcM2lQ67cSNZyydo
 efSgHLZdWJE1o4x+FUVHOAP9DU89CwtIfhPEvGTdvIjUQjxD1k/2kovJ0Qe25OuWcr6I
 ojIA8Zi98zT6X4W5QPg1ityNSCLrpmRJ3fUt59V6E2exIRVvvBrH/tK9vCfx4Xj+CCow
 hUIEZe94IeXvZzeD09T0f16DieYniEdTRkzbWIINbO5FaTMyf+TDdHs+jHL9+KAa1BWa
 PfQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=nSAIA5hBH9SmHeiM3OCcmj2dZBmifgZKyEi4P+fFnAc=;
 fh=eMu5L2oVILDyJVupzMMgqWuk3iYzLk5q1f3c0OCyWk0=;
 b=g0TtI0xZTV6RZf31pLg3cBlFChKl5eirph1JtYTVRj+LZGvAl7FjDNz8EcUsPT52n3
 ynyCW4X6wt7Cqu2T2THQu5lHuoQyzEgaQP++fbhXLdzqlhAlST8G+ZwsXN5yL7cGjfo6
 xGHi5SWCl3FxvuC8tvCrocVFGv/8MbI/i/IAqOjlFyrKpNyCr5EWHXHfZSVtJKMC0YFN
 bT9YX51QQYcoICplBkAkrpTMsAkwzfmxHAB5cy34bDJaJvMbh/rIke2nG3diz40TCjhM
 DPTt445/0/NZj6kowYVez3FK6V6S3lzqGjNkVCG/RW791OOyv4KE+k8vFitO4Xbu57Q/
 NqiA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796927130; x=1797531930; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nSAIA5hBH9SmHeiM3OCcmj2dZBmifgZKyEi4P+fFnAc=;
 b=bsm+WUhV4w6Pi1lKOoHyG+3gRuMh+ZevErVhaoTcfn681aVwJBC2vTnZSId1Ox3VVd
 rBzIN1Jv+YvM9WshJ2jkRF92Ta4QarvygSJE04SWSK8ddVP97BpzalJTuF3LyrL+AEEm
 5t9X0GPQokrmOkpAsm/937aMn2Kil/XgwELw8ESHX5/oUsKf46RQMmChSPhdatNnC23K
 LOvJmQwpKQp9X5Q+7ahzVWiQh5GJgsRznUSd+4UzqXDUcM7yILWhryw4bdxj0znKb85W
 OHqrBrgqsZ+y8Zr2utkyM2OSes0gSajc7WllhFf26aML+id899N2VRS6ogRuhClErWba
 0meg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796927130; x=1797531930;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nSAIA5hBH9SmHeiM3OCcmj2dZBmifgZKyEi4P+fFnAc=;
 b=Wa/Q/9XpDz6Iat6PWFjdNQAvCsdHX+6bM4g4m1qHYWWmJKicMEtiKhy92hR/A1FyZ6
 SpIAKKn81ci+LuFAn+6Yd1wAnkzt3clZqyqkI+ae0clFG0kFUVZ7n/KoT7ZtIsqWxavz
 7o105ixmbIPCTh2GbFZgBRApwPN1bMSE/CGnI/EQsSgCStz052bfCJtRz3ROE5X0eayZ
 ZbTksKAWp0uLT73A5OGDin/Fj4TH8ETfvFC4EGF5tZ+B8g/ifrnukbvWuJszKCi7OhbU
 Y4bAC2qJ5U3czomRYEFB0l67JhOX9AUC4AIchpsjkhHrEyIQoXNOGxpfplSndLZgnFM9
 ILpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFtkRqDIowSDSSiAGfzF3P0xy/N4ypAWl57qvgPdZuoXDx1vXi9L0YmxF6xNabNDX3GLhLEzuOmx1C2@nongnu.org
X-Gm-Message-State: APuU4Z+y3qxO6Lc3Wog32lL5l0Kx4RS4kwA0bkst2IKZcDfwuFY34JER
 boUxQ7F6UwTF3jGIH8mJ1RrggKo68eyS9Pn9dInGUzoM0qusEm9DVDI/NxrYeiDsusWc77ode4E
 LFUm4c4hLfIYwfcEkZvHE6Ud8znY0UxDUVrQ/ND3eHg==
X-Gm-Gg: AZFdTZcvPEPwOCX3LnCfTtjF5B4KReR59op040ONyHPHAfCAV0OLP+W/zJ81rSYep5l
 HLy5jqDxvWln9E0yt1WwwVLik+hMLJcfaom6ZvuzOblN8EsQ200bk80fARVeLVg2ezmqjjcjiBL
 fAheTj/+O+66LEyLaLKxfUfrQkE1XiF1srv2ncIXS5v9nfKxcLw76zJVi9a0B6ZPPwI64YQUU/I
 hAw8ftbsS7bNlXG+4WHd2o5pxsX+05npVCI6Pa7/YgkJr1pHswf4AQmUUQD5Q4ZiVVUrIag8O+T
 4yEwldkucs6ESphoTy/e79h3A84WmtIP7eRPSRxcy1tqO5k8gwVhRrnyLJuMdDJiJZ9Al3JvbNe
 XkVefzG0XyKFYd4KmGX/ZkKYqgc877NzduJ4GDr3CYi/cEMGP2oEIPrMO2JZTsD4e63qXW7SmN6
 vwBw6PXCEYCwqdjDHAqMtz
X-Received: by 2002:a05:690c:38b:b0:8b7:35f2:4ea4 with SMTP id
 00721157ae682-8b735f257damr37386607b3.29.1796927130118; Thu, 10 Dec 2026
 10:25:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
In-Reply-To: <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 10 Dec 2026 18:25:17 +0000
X-Gm-Features: Aa3M54qJOxfw49YSTL8yHW-EFHIq2eCZf907xqQmDpAhko8J39AJx8CgXR_P59E
Message-ID: <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org,
 Chao Liu <chao.liu@processmission.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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

On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
<mark.caveayland@nutanix.com> wrote:
>
> On 10/12/2026 10:26, Peter Maydell wrote:
> > I think that where the bus we're modelling has a concept of "devices
> > on this bus can issue memory transactions", we should typically handle
> > that with bus-specific code. We already do that for PCI (usually device
> > use pci_dma_write() and friends, which work by getting the AddressSpace
> > for the PCI device using pci_get_address_space(); the AS is set up
> > appropriately so the devices (ideally at least) see what they ought
> > to see.)
>
> Yes: this was certainly one of the examples I was thinking of.
>
> > Where the device we're modelling is just something that can issue
> > memory transactions and isn't on a particularly well-defined bus,
> > the best way to model that is for it to have its own AddressSpace
> > (initialized by passing it a MemoryRegion* that defines what it
> > can see). This is likely to be the case for anything that today we
> > model as a SysBus device. I think of this as the outgoing-transaction
> > equivalent to the "expose some MemoryRegions" interface that these
> > devices use for their incoming transactions. (The way an SoC or
> > board model can wire the MRs up is very roughly modelling an
> > "interconnect".)
>
> I'm just about in agreement here, although I'm wondering why does each
> individual device require its own address space? In the PCI example you
> mention above, there is a single AddressSpace which is stored in PCIBus
> which is passed to all the devices.

If every device on a bus has the same view of the world, sure,
we can do that. But where they don't, we can't. And "sysbus"
isn't a bus, it's just a (rather bad) set of QEMU APIs: not
every sysbus device has the same view of the world, so they
can't share an AddressSpace.

> Can we not use a similar approach and pass the AddressSpace into the
> device? For a set of SysBus devices they should also effectively share
> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
> QOM-ify AddressSpace" series?).

This isn't how the design is intended to work. You pass in
MemoryRegions, not AddressSpaces. This is because you don't
know if the object you're passing the MR to is going to directly
use it as its target for doing DMA, or if it's just using the MR
and assembling more things into it and passing it on (like what an
SoC does). It's only within a device which is an initiator of memory
transactions that you create an AddressSpace. The AS is effectively
the API for "I can do outbound memory transactions".

(I vaguely thought we had some provision for "if two ASes are
both working with the same root MemoryRegion then share some
of the internals", but can't find it. Maybe it was just a proposal.)

> Another approach I've seen in the i8257 ISA DMA controller
> (hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses:
> maybe this would be a better for more dynamic scenarios such as hotplug
> and IOMMU?

i8257.c seems to do DMA by direct calls to physical_memory_read()
and physical_memory_write(). This is the kind of "assume every
device has the same view of the world" that we want to remove.

-- PMM

