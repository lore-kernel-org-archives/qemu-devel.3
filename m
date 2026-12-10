Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FB8606A327
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7YpVKDF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhHM-000815-RH; Thu, 10 Dec 2026 11:46:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbhGv-0007mW-5m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:45:49 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbhGt-0004V7-8E
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:45:32 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4d6981c67so17524827b3.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:45:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921129; cv=none;
 d=google.com; s=arc-20260327;
 b=Tu+EJSMH/Q9+pYohGxb14NgTALqBnDa9eTyNTHHtGk9gLyK6ti7KsK3jTnkyo7DKfD
 jF5a/ftNLuXD+RlDcZhucp7jKvjwXXiMSexZwmitLAcMJTt3xl8i2Lfo6wj3wGbTI7dt
 dXcd4mTgR7WBVy2TSY/KRfjh8kM2Ws20RwMU9JpPamQU6APjzTmRcbF4uRNzKRvIvpCy
 KhUW/BQlAC4yhxWkJzFMj7lBrpSP1gEGTEimDxAEc3mclSUKaFviboznHROLqUDY2yIW
 s9X8VgsLlo0AjIbujLHd9rNT9bbtKa9MqwI4VJr/OvkqAVE7HNa2iYz9BoYbR+m3Q6Jz
 NR3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gDJV9Bjz1FEdmrdfNQtcoH/yMWTNdKa5fYEQhdG3c3o=;
 fh=jgDXTZV0GtmbK1LMnl1rT3zLjtfNK0gNI+W3WQ/qJJk=;
 b=WCcwHi9n1IKXfMwjfl2GL9fUB+DBnj6qEf42iXT0Jbt3jJ/Lbj6cHLqBBYhkZx71DX
 ZPaw4R6CoCb9p30k0+GPPa1qZa4O+l5Mw+UdT/V2OQiuT0G+P37X/MYbtFBx9xujvVFB
 Vlq4HC8e5QYusrP+j3YDxyuDq/ikJMZz8QKTTmODQdDme0TTHYN8Wqnxu3TMHFwjLtn+
 32VGCQQRl76+MQLLnVKWete/fIXgz5LhrgYWFpH/PIx1F2RjRdQAmJauy1I/iYAx4Sf7
 D7nniY97YEbnA+EpKL8/pgPR2GIXSFpbQJWobVr9uyYOfPBccy0SjTGw/2WnrE5qxsuY
 1JGA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796921129; x=1797525929; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gDJV9Bjz1FEdmrdfNQtcoH/yMWTNdKa5fYEQhdG3c3o=;
 b=X7YpVKDFj2XkmtWJ++jC/z7ls13DKwhX1Zd6/389eQyAa9rNsfaSScOp2v/JAnxfyL
 xusf/+ZJEmEOBTzVcUHALKqOXA8a9/eo0gwiGpKarALQvVIgUX4sL3BOPqcZoEs6om+x
 k4T8J5Nk8IED5gWfeqjy+vl7MfN3xYFHzfr3DVHH2P9g1Iaace2ZcKs4AOCddmzo+FN5
 JDnQfhUUCJ9v81dQ85LRNV9RBb8JKL0nkfjYS/KbzAOQMf2h1n/ub32SB7OHtNdASO61
 pnlR1KVa35Wr6SvCM017zVCkDO8JZoM+Jd6oUCOs6sT9V7MIQT9nH8K1X/Q/pkrB+E/p
 qpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921129; x=1797525929;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gDJV9Bjz1FEdmrdfNQtcoH/yMWTNdKa5fYEQhdG3c3o=;
 b=B+Ho0Mw3Zeo4fGJ6KaQutCSjZdqtqolFWzqy140rfouSkKMetZslbkQH6ATo7OOQQl
 pmbl51O2N/VCPT7qNVhzUeoqCd90oz24ldr+x8QLPnpLJgg/bIteqoyUBkzuSwK1zex8
 Neu0fgfKQ3QZ1v45Pmu40Qr0/6AiS6fJrVzocxjW5kYVxnbQg7EDGzMGcvbEToL2jQr1
 nb2ROFe0yuMEkjsOJlhlrO6xBhwxiZxgqLzwkRW9Cbq2l20yJnWNFNxtGHM+MAjKKCrG
 TygS8v4ZTsGmXJcrcZDZFpvu9jXmNBkZ4OZ7FKw6hZg4mmJyxgFoyoHHiZQpn5PwPUuJ
 8+pA==
X-Forwarded-Encrypted: i=1;
 AL+hErGUwlDxIBQMkGQ9ulBXz1Dr/lH8Aj3mu0p3iKkGc6tybRvyIrIeVt/m5U2hq9wvYtOpvdFRq/pTCfXM@nongnu.org
X-Gm-Message-State: APuU4Z+Ml98NBfDI3auDzeuHxo9X4m/rmM9Xdheq6bwfL1aSORWN0iK/
 O1H1a6OT2DnIf8MxXlGk2TMAQ1PC1hwbpO6SYR/bIEaXsggtMgXwdgGIlMiYOFupzbAqZcD8dAs
 Tj8zLeXLOMagUKREG1JNJQ5tENNWz7ZecNJuUh4dUsA==
X-Gm-Gg: AZFdTZdxsGgmmJXx1n38VYH01Qx3RWk/Q8QtBiCAL9voG2y5NT1yjfDgRtaun3eMMu7
 LiIisRDb7D1jWGYOPPBs5M65OzfrCEcPIBbLXsHxS8GwO0QZKHdfHMzhv8o0hnNuPp5hPiYaucZ
 cP8/dEG9CCZpszHRg7x4MR7AQrly6Ey6c29qQCInZ9tPGv5ge9Lfh1QxIsLTq2HUhg1k0xG/ZKU
 8mXwowlvCD2cAvlSrNKn7Q2wIRvaYa3tcMWDAHuYa7VeqKBpLDTYDhu08AXptEid5cunrGO6O0T
 xjsdlZa4OolixiNHAxbsnmAJ48tCLnR1DE5TSXnUARkX9nJQkUCKjzYjvpeYqbD2VCUO6ssmZhJ
 ZjjauVT4lEWKpo8bOsbMB1PgmvynEgwYw9OgKdvqOYSPgZGJ01lm+3a2sGqsTRIqM2uEYJTUFfO
 R0PHxYhZjpP3Rv8vARsnj1
X-Received: by 2002:a05:690c:a0c4:b0:887:f4fc:ed49 with SMTP id
 00721157ae682-8b735b923e4mr29753457b3.50.1796921128221; Thu, 10 Dec 2026
 08:45:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <9f80b5f4-e793-4f14-8006-185dd575b05a@oss.qualcomm.com>
In-Reply-To: <9f80b5f4-e793-4f14-8006-185dd575b05a@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 10 Dec 2026 16:45:15 +0000
X-Gm-Features: Aa3M54oIXkmL5eUfUmcHeHA4igaLu4Mtu2nKf6zVRmKmM8bqc0TQUvX1G3_8K4U
Message-ID: <CAFEAcA_7sSKn1uV98mStiHUhRQgKXiJ8AahoZquN0yW+RMzu3w@mail.gmail.com>
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>, qemu-devel@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1132.google.com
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

On Thu, 10 Dec 2026 at 16:24, Pierrick Bouvier
<pierrick.bouvier@oss.qualcomm.com> wrote:
>
> On 12/10/2026 2:26 AM, Peter Maydell wrote:
> > On Wed, 9 Dec 2026 at 12:25, Mark Cave-Ayland
> > <mark.caveayland@nutanix.com> wrote:
> >>
> >> On 08/12/2026 22:57, Pierrick Bouvier wrote:
> >>
> >>> This series is the first step to remove address_space_memory and
> >>> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
> >>> there is no notion of global memory anymore.
> >>> The long term goal is to get rid of get_system_memory also.
> >>>
> >>> The plan will be the following:
> >>> - create a private address space for each device access global memory.
> >>> - When device is non user creatable, pass global memory region as a mandatory
> >>>    property. When device is user creatable, keep a fallback to create the address
> >>>    space from get_system_memory().
> >>> - Once all the devices converted, we can add a safeguard in get_system_memory()
> >>>    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
> >>>    global memory is not set, you just get an empty address space.
> >>
> >> FWIW I think that this is moving in the right direction, although I'm
> >> interested to debate whether each individual device needs its own
> >> AddressSpace.
> >>
> >> During some of my previous modelling work, I've been thinking about
> >> whether a BusState should always have its own AddressSpace which should
> >> be inherited by each device (DeviceState) that is connected to it. This
> >> was in the context of PCI and ISA buses on x86 but the same principle
> >> should apply everywhere.
> >
> > I think that where the bus we're modelling has a concept of "devices
> > on this bus can issue memory transactions", we should typically handle
> > that with bus-specific code. We already do that for PCI (usually device
> > use pci_dma_write() and friends, which work by getting the AddressSpace
> > for the PCI device using pci_get_address_space(); the AS is set up
> > appropriately so the devices (ideally at least) see what they ought
> > to see.)
> >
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
> >
> > And for a lot of bus types, the idea of an AddressSpace isn't
> > relevant: think of SCSI, or IDE. So baking the AddressSpace into
> > the BusState base class is probably not the way to go.
> >
> > (For both incoming and outgoing sides, the support code in PCI
> > is working with ASes and MRs under the hood, and providing
> > bus-specific more convenient functions to the device.)
> >
>
> Thanks for the insight Peter.
>
> Regarding the current series (and its concerned devices), do you have
> suggestions on how to make it better?

No; I haven't looked in detail at the patches but from the
cover letter and a quick glance through it looks to me like
it's the right approach.

On this bit:
> When device is user creatable, keep a fallback to create the address
>    space from get_system_memory().

do you have examples to hand of devices that are user-creatable
and doing DMA to the system address space? "Fall back to using
get_system_memory()" will work, but maybe in some specific cases
we could do something neater.

thanks
-- PMM

