Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BA7606A6A1
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=R+/XGoiK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd5qw-0007LG-09; Mon, 14 Dec 2026 08:12:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xd5qf-0007KY-Ng; Mon, 14 Dec 2026 08:12:14 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xd5qb-0007DV-LP; Mon, 14 Dec 2026 08:12:13 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 3595960C093;
 Mon, 14 Dec 2026 14:12:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797253924;
 bh=m8ZOgW2UCkuwsy6C99c40PGgagzFLRWKIw/OLx+UvHE=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=R+/XGoiKMTSSwL4nRepXz+0G2B5uEQZCYQCrTk/G1a6XdSXnZmdnZ0Pfbs29YXW9W
 mdqBhauA8tP5YwdcI3FUCbUX6S31737jfEKyEJeTwEXGylYjxwFKumvZ96FqOG1dd7
 YeDReLSGR3CfrEykrimzxvp0y8U3BoQhEYYyefgn3gn0tsk80KTvpLe6bhy4I9mgYk
 7Sd+tBD98rQsNiJ5A4mcufBEnVWMAkRpr7PGR7bBhqD+owC5WZ06HTVuRSzDRyFMRZ
 zs35b/ZNILgC/ETGZeArsTXcXljfk4uMtskWxUsil04EVHsJZ8p8IXJRMHsS10UXYr
 2LOTKqowJKCkA==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id doY8bXC88ZJ8; Mon, 14 Dec 2026 14:12:02 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 1EDE860C092; Mon, 14 Dec 2026 14:12:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 1D084139BDE;
 Mon, 14 Dec 2026 14:12:02 +0100 (CET)
Date: Mon, 14 Dec 2026 14:12:02 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Peter Maydell <peter.maydell@linaro.org>
cc: =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 qemu-devel@nongnu.org, qemu-ppc@nongnu.org, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal
 PCI regions
In-Reply-To: <CAFEAcA_OUBx7qQqOm5biBN=KwGzoeiNBO5STLh22ztfdPtb6ZA@mail.gmail.com>
Message-ID: <9ad71907-7f8e-1696-d9c2-02233b84f463@eik.bme.hu>
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
 <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
 <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
 <33afe20f-794c-4d04-98c2-cf28a9808d1f@oss.qualcomm.com>
 <CAFEAcA_OUBx7qQqOm5biBN=KwGzoeiNBO5STLh22ztfdPtb6ZA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-1340249863-1797253922=:48489"
Received-SPF: pass client-ip=2001:738:2001:2001::2001;
 envelope-from=balaton@eik.bme.hu; helo=zero.eik.bme.hu
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-1340249863-1797253922=:48489
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Mon, 14 Dec 2026, Peter Maydell wrote:
> On Mon, 14 Dec 2026 at 12:00, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> On 14/12/26 12:49, Philippe Mathieu-DaudÃ© wrote:
>>> On 14/12/26 12:08, Peter Maydell wrote:
>>>> On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daudé
>>>> <philmd@oss.qualcomm.com> wrote:
>>>>>
>>>>> The AGP and internal host bridges pass their pci_mmio and pci_io
>>>>> regions to pci_register_root_bus() without initialising them, so
>>>>> mapping anything on either bus (PCI bridge, device BAR) crashes.
>>>>> Initialise them as the main host does.
>>>>>
>>>>>    $ qemu-system-ppc -M mac99 \
>>>>>      -nodefaults -display none -S -monitor none \
>>>>>      -device pci-bridge,chassis_nr=1,bus=pci.1
>>>>>    Segmentation fault: 11
>>>>
>>>> Does this mean PCI has been completely broken on this machine type
>>>> for years, or do simple uses of PCI devices work by luck?
>>>
>>> Board devices and -devices work when using the main bus (no 'bus='),
>>> the problem is when specifying AGP or internal bus, IIUC it has always
>>> be broken (since v3.0.0).
>>>
>>> Reading further, my patch only prevents the SEGV but the devices remain
>>> unusable as the CPU can not reach the BARs.
>>
>> OpenBIOS only uses the config registers at 0xf2800000 (the main bus)
>> and never probes pci.0 / pci.1, so I'd classify this bugfix as a QEMU\
>> CLI one, not trying to implement something nobody will ever use.
>>
>> We could report GUEST_UNIMP in by replacing the I/O config space
>> handler (pci_host_data_le_ops), checking for AGP/internal bus and
>> warn otherwise call pci_host_data_le_ops.write.
>
> If the buses on the real hardware aren't something you can
> plug devices into (I guess "internal bus" at least suggests
> maybe that's true), are they candidates for using qbus_mark_full()
> to ensure the user doesn't try to plug something into them ?

On real machine AFAIK the internal PCI bus has the on-board ethernet or 
some other built-in devices, the AGP bus is the AGP port where usually a 
display board is connected and the main PCI is the PCI slots on the 
motherboard (behind a PCI bridge from the internal bus if I remember 
correctly). QEMU only emulates the main PCI bus without the bridge (it 
used to have the bridge but the device model was incomplete and dropped). 
As it is emulated today works with OpenBIOS but not with the original 
board firmware because of the missing bridge and different numbering of 
buses. I think people already fixed that using LLMs recently so probably 
there are working implementations somewhere off-tree in a fork already but 
I haven't followed those efforts. Marking the not emulated buses full 
likely would fix the segfault and may be the simplest fix for now.

Regards,
BALATON Zoltan
--3866299591-1340249863-1797253922=:48489--

