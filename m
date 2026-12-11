Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B925D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tA4VpmFt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xby7X-0000hy-NC; Fri, 11 Dec 2026 05:44:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xby7W-0000he-Jv
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:44:58 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xby7U-0005ME-Rd
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:44:58 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4e2fcc300so7783347b3.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:44:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985895; cv=none;
 d=google.com; s=arc-20260327;
 b=b8+jzLQvYe2+HWfLhMvj7uK8dJF3hNvAa5ZYdf6akQn4G74QPazrInW951mQcEihBU
 XkRRid8+Vl+CY9uqwgTE9i9r1nW5KZPFpExIFaCfvmnmCYK/4p+CiAluJmZyaKiMwQ7P
 sucq3m1Lt1QhSOHVh4nyTnRFwRVz7CSV0nh9h8rhzOQJW/w8i5TIkm04xbnui0aVdJXv
 VivMxlbjQIoBGIJdPuHjW/VyQ0UbMOCOyPBROwsawqS2oQiZjwM9btOY3PZ/CaodIu8E
 olj6iDa/a3IxfwGC8MZw2kbQRnv+h38tVsu3fdo5zW6UsXZq8+OMowYF7Hi0Iwd4QgMq
 P0PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=3tkCFJ/7XI6rQv3y8Au/USBdq5jaWwcync7srqs0QUg=;
 fh=rL2eurF4iZbDnqRUGlPAUA6MCcDOxlfAOyFEq+nclI4=;
 b=lOLyQWh22i0+YYqlW6fB/1en1wa52ovA3gbjUgzIxyyM4i2kfh7+mQK2rjFX7Qs6aE
 MkB7ZmquJ2RXyGn7X1jpf4QJ33iAn06fqh0P4GMbZruWOUGSL3WKlByF0hteloxE1VAs
 s7KRzT885wVFjA4/6UzspHSqTkC3REGGMwkFmD0NLGSm97in55kD6tL6Ljq9JJlR+Pr0
 vUF3rt63A0vKy7c6oyelBCYyceRHE0r0FNBfQ99T8UHMFIKBLdKkc6XVxXWHh5PFpEiM
 4pC4NwVvos7DdFgazIbOQYrBxCbNmTuaWk8tLpozkiGE/FucQMDt8tEkhAWpC0wqEMMN
 O2SQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796985895; x=1797590695; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3tkCFJ/7XI6rQv3y8Au/USBdq5jaWwcync7srqs0QUg=;
 b=tA4VpmFtkYXr2uTnEaDrIGLSviCm+y854zRdwKWZLGWi7a1P64FHgttFY6x6WU9wAp
 zO189J9s/wgJd7L0nj8bYHlb3aIDOtDSDcdImH4969XAMzqDxiEO6LkctOxjkLJCPMXW
 g4ErKQxD9m5Rjl9HyLDWxC919v1f1OcF55xsEBOPkhBk4YAilYPoHA6F014BRWIh7m6U
 NmfV+9keE9ChP0aNDyTOw7ZJbL5QQR3rJ2HIl3+zH9ToOYgVOrHQwMcacVvdeu4Fpld6
 bTQYklYKOGi32x5IyY4EHy9R5PlxjAiiAJ8sLs0bivNpf/vWU+0fJwAjJUzjkB/erd96
 xGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985895; x=1797590695;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3tkCFJ/7XI6rQv3y8Au/USBdq5jaWwcync7srqs0QUg=;
 b=Xffd9BorGF2CiGS8R1ixhbCHM0lSuF6lkhbA9nbOhPgFv6Z+yA6T0ZFoXx/VbTCPoI
 KFdKR1b/qbWM3sThs2kzQRi4Izeas9zUPs56T1bT9AevWLYidndHhsYERQbsbFvxk5QP
 ylf4/h/2V/nssmeuEM3+ZGutC1tTlY8Pl5ucWV8PBqg4GbYDtAKnt41InUtqKvIL7rr8
 78qgOxF0dlb8s6acPYPynxXTBaz06Ry7a5GxRI1EmSu8O61wdKhyY1N47HEm5ZnEe1+d
 5PTSyi6fJRTRAekZhvh9AsQ1MV7A5oUXXjA6l0aR3y+2CXjpLFZzE5oJfzrrh0vdgdWu
 hqcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLRIhthGwdL3WKFruFb4t7wdbN8Tq27MjFOvO4Wt4DUQwhxc+8X1d2wZEllQRGX7cLL0XmCpwQkTKr@nongnu.org
X-Gm-Message-State: APuU4Z8o5KCYiPca6oGgdBNwdjYn0/uXvfyCcrRfsMGZOEvvZc2QCgwp
 S0qWzL0KWKljtRBG+zqbZyzoE1zqoPfa/KywZ7ZYNYUpVMhMOrPew6/KdFu7R4XM/CafX/PJYnJ
 0NJ5L3chxV02M9QCWn1xMlifvlGeK23Pm+9fnwr2xcA==
X-Gm-Gg: AZFdTZcCDUtdlj5vcxzR4C5cIxYwPymMQXFGlV+89Vzd7YPNYOwS07MpeRYVI4Nf1HQ
 z2nVvFbN/zF66uLFNWDP/UUhoYesnJI5HAuHtcuuWBdCe3Az3I3gx+RAwWQpvPaF3ce1gejXQIj
 2upEdZc44ZvmAEyLoW0AD0iJHTLAhcZ3yxTyfAkdZOhiWKseI/p5nSuR5QJ5aET2iD84UvOGX46
 NF69m03Uji5uWtmPvI2Ei3/JHyXxoT2oSiZXJAacTMYUyDdnANRNTqsJlgFKiCfhSJ38m5r7QRv
 n5b0KhXaKYFgCvDElJG9FY08DyvMiOVOhA9UwNHAR+kmT0dkeogsDgw1Q60xeJ0W1FJBDcwCvS4
 lIhOzcBkF50ynkLtRLZ5VkMKuiphiLXWsRWVUI4i0Y7R1+Vau6FLjmnzON9SDp4sUrsJFS1d53f
 6QyJHQF5Ah6MIens+ujpeb
X-Received: by 2002:a05:690c:e:b0:8b7:5e5c:6d77 with SMTP id
 00721157ae682-8b75e9a0838mr10302527b3.1.1796985895040; Fri, 11 Dec 2026
 02:44:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
 <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
 <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
 <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
 <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
In-Reply-To: <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 11 Dec 2026 10:44:43 +0000
X-Gm-Features: Aa3M54pR6kSqPF_HRBHa9dBusfIMs__5T_W7ysvJ-Nx44LPfgJOFudT5Sea8bDM
Message-ID: <CAFEAcA8yJ9n723oXWqM7OkQXxt3J2jTuDLGy9-fDNC8-aFXyUg@mail.gmail.com>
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

On Thu, 10 Dec 2026 at 21:59, Mark Cave-Ayland
<mark.caveayland@nutanix.com> wrote:
> I do understand the aim of this series is to completely remove
> address_space_memory and physical_memory_{read,write}, and I also agree
> this is a good thing. The part I was querying above was this part in
> Peter's reply:
>
>  >>> This is because you don't
>  >>> know if the object you're passing the MR to is going to directly
>  >>> use it as its target for doing DMA, or if it's just using the MR
>  >>> and assembling more things into it and passing it on (like what an
>  >>> SoC does).
>
> Specifically the question is what are these SoCs doing which means it
> isn't possible to pass in a (mostly shared) AddressSpace and simply
> dispatch the access via address_space_write() and address_space_read()?
>
> The suggestion above is that each MMIO-mapped device requires a unique
> AddressSpace due to some dynamic memory region mappings that are being
> implemented somewhere in a SoC. A device on a PCI bus can already manage
> this using various QEMU IOMMU APIs on the shared PCI AddressSpace, so
> I'm curious to understand why the SoC world is different here.

Consider a simple board model with a few devices, and an SoC
object which also has some internal devices. To create this
the board model creates a MemoryRegion, and adds its devices to
that. Then it passes that MemoryRegion to the SoC. The SoC creates
a container MemoryRegion, which has its own devices in it and also
the board's MR, so it see can both lots of devices. Then it will pass
that MemoryRegion to the CPUs; where it has devices that do DMA it
will pass the MR to those as well. Or perhaps those DMA devices
don't have the same view of the world that the CPU does; in which
case it can construct a different container MR to build up the
view of the world that those devices need.

If the board passed an AddressSpace to the SoC, we couldn't do this,
because the APIs for "make this MR visible at this address in
this other MR" are all operations on MemoryRegions.

In theory we could say "I know that this specific device doesn't
need to do any extra manipulations to construct its view of the
world, so we could pass it an AS" versus "this device is going to
be adding extra mappings first so we must pass it an MR". But that
then means that the code creating and assembling devices needs to
care about "some of these want MRs and some of these want ASes",
which is awkward (and now the board or SoC code needs to also
construct AddressSpaces sometimes even though it doesn't care
about doing anything with them).

It's awkward because that's not how the design is intended to
work: the expected approach is that we assemble the view of the
world using MemoryRegions, and it's only when you really know
that you're going to be generating memory transactions and you
need the APIs for "I am sending memory transactions into this"
that you create the AddressSpace from the MemoryRegion that you
want to deal with. The AS is essentially a view into the MR data
structure, that provides the operations you need for that in
an optimised way.

thanks
-- PMM

