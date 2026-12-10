Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51686606A33A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZlgNp1N7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbMV-0007HY-1o; Thu, 10 Dec 2026 05:26:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbbMS-0007HL-SG
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:26:52 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbbMR-0003Rj-4D
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:26:52 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4dd5cb4f6so13958917b3.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 02:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898409; cv=none;
 d=google.com; s=arc-20260327;
 b=YnWiGLOnybO1o2GLAdPvrVjGwFrX0sx6/wBw+j2HtxuRDpqFhhFpc/0bmgFlV1eTRg
 pUm2ISLEAGaxQfgmEzUo3yvtR6Npf7R3naMy8g388YiC/bt2yTvzz2B5Pepf07JCmAYx
 g13oiN7Zb01iQBysS9qRNv+3xyWdLhzxFz+SwUxKGZDqLiWx3GIaSkHMpHGrmr6CHHaO
 aYWKX1JzHmua3yBcD0CPBKTPBfwq23wTrK5Xcez3eRCCtCN3isJEP2ydCiFiu7AHnxZ1
 +g8GhQfITWiHCMTTU9PXG60Eqqqbrzl5UnYu0jMoCy0/JJ/KBu/4OkNt57muYPQQeuQz
 LD+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=DemHNguV2egAExTOW2qgi+5b7cTgH3h532GdJfQQBhg=;
 fh=vtitqlI29RTN924J4h+8tBUPmQjCX/JdOBJbMe5TbcE=;
 b=Sf+NQs4h52rDnpN5/qVQHeJf+HOX1OA+DAswGAR+1Wk+YxvR0+y0fttTXjwzVrsgkj
 EXRIT+KGJ6ha7BEl3qN3ELy7BZcDSpm2lHDZq1enk/FI9oTE9j3zYLO5A1vKBKU2WGQH
 SK7WJSeKzJm/7s2UFQeHMoOOQf9nJjWHg4N7qDBhUhj/kfho86XPQXbgvaC7LMfBmmzn
 f0CYyq/lmKUUpu24gs/nzojuJDpKzw2powGzqrrex8XayWnUBIhbzf5szG1yCzVO6Rkb
 gSmgQwGfJI0LBhXT5VunhkXgNmS0UwO/acn36/kz1mMiKBfKo0YpqmriKOwzWnCGwBwt
 R15A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796898409; x=1797503209; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DemHNguV2egAExTOW2qgi+5b7cTgH3h532GdJfQQBhg=;
 b=ZlgNp1N7hpdRFKj396nbGHuIHQpuvZkHTfoUhk19Oc6FnSqerPP1FHTIULGtusvqsf
 x7BXuinu8y38bc47QY8t7UHwgJcMT5XR/3xPHvzbRfOM85gna08DWKfMCMhzNV+7Sl6K
 /CcJShnXVtr+VTiMeMjtsAd5x40/tlc8ICAk6464U6YE2J058JWz9cUk2XX22jvu3XuQ
 43c9xJJUU6SQJQCcyWNu56LCwrqtdlFruvm73ZKy7Waws1JiQoj/aA3/4iqRjC1Gu351
 1FncZTmlpVGXFMQTEo5DK+2YNamaZU0UJvtLu1GPcQwlM8sKaeO5zqzPGOprhFqKN4g6
 +BFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796898409; x=1797503209;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DemHNguV2egAExTOW2qgi+5b7cTgH3h532GdJfQQBhg=;
 b=EtEqatnvvTAEWYiM6AV3nA7rkPVUtkuBB/Fz4ZhWrM8sArOsYoqYbrIGrT1i1vACuS
 0AJg7z5qYTV+s9GcXFLbL+fTQ1UbgjLAWdQyyFKoCzHPDqlYgMB+OAcmdY8qS9tkcyRX
 iFNikdJ6D9CpDwhuCgN4+N32FY7H4AmF7qlc2YJTW7odggEZprf82dm9CWZR4keNcFHK
 KEHiKGgi3tB1SXsw9OLscgqE2pddzXOdiCBD8KIZzyY8eQ4dlDZsndgwnFuRXIeOYM5w
 MYl5GYSEOAJQRFWPY4BVYBeMqHvvytF892xwnVv0/+fs4vKWykZJV4m6eTKT3pRywvQj
 5e6w==
X-Forwarded-Encrypted: i=1;
 AL+hErEiLBjp7OOgk6waScA4CvLMmp1EqAonQj4ZDPRy4dCBQQqaY2v5dRiAWdqLn06Stluwaag4I1c5HohK@nongnu.org
X-Gm-Message-State: APuU4Z9rWsYm4/5t1Ni6Hkndqc0ehzwNCBN0Di3NPLa4r14uIBuMaO6t
 jEBlS2rTaukdvY/WuXdH0qaWwgsH44pHHWxtE0EgnmFZ4/az1Thsq1cKfYmaGQ8h8e626xtGbmj
 G6iE++oKreUHu1MuR6/1hzb5Bep7NGcIj262dkituJw==
X-Gm-Gg: AZFdTZdWFOra0/ndxWDAuD/DdPnjXuuns2FDaH4VYdVJcvtw5RNNCdYCQ1sxxLLVDnz
 s12pHkZYiFlpQxvgS0z8KvrkK79lbFAw3PncuO7USjZ36f95fNMz0CVko4IsXBXf3Jp/vjmpgW6
 ze20ontY3wF548kkSTuRzai2oq4IHyG7nQnHP32SD+kCvmESEmBR6awqp5b4tvsjjNNNWaCUwTn
 b08yohTLSdQ2OlnGp7Dv0Tap/qmNBuikQk0qO45bRXIdfKCmauoLz6CRk5qa22/ryrnMKeDHgm2
 YrJgi7y0QyTQNwbAQUrqF4jc4+JOhM+yozo0fliOSELM+LdlwiOjVQMcDdbcX853d7MPsMq7V0T
 JszDP5sxlt03sycIYkTaFE03YL/gOStFZW3SwRKlmwzNkyktzLpux/1bAo9RL95fq6q+uUPnRIF
 ask5smfN4zn7m70VTIseF3Ow==
X-Received: by 2002:a05:690c:39b:b0:8b4:c71b:e4e5 with SMTP id
 00721157ae682-8b735b37834mr31016217b3.25.1796898409135; Thu, 10 Dec 2026
 02:26:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
In-Reply-To: <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 10 Dec 2026 10:26:37 +0000
X-Gm-Features: Aa3M54o60c9oPpOTcWcJZWsx4Ix26WcUj4XeD3keS9xSLUwiEj95K5Wq7sx_L04
Message-ID: <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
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

On Wed, 9 Dec 2026 at 12:25, Mark Cave-Ayland
<mark.caveayland@nutanix.com> wrote:
>
> On 08/12/2026 22:57, Pierrick Bouvier wrote:
>
> > This series is the first step to remove address_space_memory and
> > physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
> > there is no notion of global memory anymore.
> > The long term goal is to get rid of get_system_memory also.
> >
> > The plan will be the following:
> > - create a private address space for each device access global memory.
> > - When device is non user creatable, pass global memory region as a mandatory
> >    property. When device is user creatable, keep a fallback to create the address
> >    space from get_system_memory().
> > - Once all the devices converted, we can add a safeguard in get_system_memory()
> >    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
> >    global memory is not set, you just get an empty address space.
>
> FWIW I think that this is moving in the right direction, although I'm
> interested to debate whether each individual device needs its own
> AddressSpace.
>
> During some of my previous modelling work, I've been thinking about
> whether a BusState should always have its own AddressSpace which should
> be inherited by each device (DeviceState) that is connected to it. This
> was in the context of PCI and ISA buses on x86 but the same principle
> should apply everywhere.

I think that where the bus we're modelling has a concept of "devices
on this bus can issue memory transactions", we should typically handle
that with bus-specific code. We already do that for PCI (usually device
use pci_dma_write() and friends, which work by getting the AddressSpace
for the PCI device using pci_get_address_space(); the AS is set up
appropriately so the devices (ideally at least) see what they ought
to see.)

Where the device we're modelling is just something that can issue
memory transactions and isn't on a particularly well-defined bus,
the best way to model that is for it to have its own AddressSpace
(initialized by passing it a MemoryRegion* that defines what it
can see). This is likely to be the case for anything that today we
model as a SysBus device. I think of this as the outgoing-transaction
equivalent to the "expose some MemoryRegions" interface that these
devices use for their incoming transactions. (The way an SoC or
board model can wire the MRs up is very roughly modelling an
"interconnect".)

And for a lot of bus types, the idea of an AddressSpace isn't
relevant: think of SCSI, or IDE. So baking the AddressSpace into
the BusState base class is probably not the way to go.

(For both incoming and outgoing sides, the support code in PCI
is working with ASes and MRs under the hood, and providing
bus-specific more convenient functions to the device.)

thanks
-- PMM

