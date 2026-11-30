Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A8B606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:14:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY41E-0007tJ-Fr; Mon, 30 Nov 2026 11:14:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xY41C-0007mr-3W; Mon, 30 Nov 2026 11:14:18 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xY419-0001L3-0u; Mon, 30 Nov 2026 11:14:16 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id A190660C706;
 Mon, 30 Nov 2026 17:14:11 +0100 (CET)
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id U0_93KmSg1EQ; Mon, 30 Nov 2026 17:14:09 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 8710860C54E; Mon, 30 Nov 2026 17:14:09 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 8511C13B53E;
 Mon, 30 Nov 2026 17:14:09 +0100 (CET)
Date: Mon, 30 Nov 2026 17:14:09 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Alejandro Lucero <aleszlucero@gmail.com>
cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, 
 Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH 0/8] hw/ppc: Convert remaining PPC devices to Resettable
 interface
In-Reply-To: <CAHDi9tp9OzVfsZ=cLM-=zN1v+LUyDY-gBPOWs5ObNAwk-ykxuw@mail.gmail.com>
Message-ID: <26728aa4-873f-7d76-ecdc-02eb7532aef1@eik.bme.hu>
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <882a09bc-e39b-deee-53d2-6298dc0fcb87@eik.bme.hu>
 <CAHDi9tp9OzVfsZ=cLM-=zN1v+LUyDY-gBPOWs5ObNAwk-ykxuw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-369840053-1796055249=:43546"
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-369840053-1796055249=:43546
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Mon, 30 Nov 2026, Alejandro Lucero wrote:
> Hi Zoltan,
>
> In docs/devel/reset.rst ("Converting devices to Resettable") and the

Thanks for clarifying. I don't see such section or mention of this in 
reset.rst in master. Are we looking at the same version?

> doc comment in include/hw/core/qdev.h, device_class_set_legacy_reset()
> is explicitly marked as deprecated and intended only as a temporary
> compatibility wrapper while migrating existing devices to
> ResettableClass.

There's indeed a comment but revising the comment is always an option too 
if we change our minds.

> The goal of converting the remaining devices is to eventually drop
> legacy_reset and do_legacy_reset() from DeviceClass once no callers
> remain in the tree, leaving a single consistent reset mechanism across
> all devices.

My concern is that there are a lot of simple devices that don't need to 
care about multi-phase reset and this brings unneeded complexity to them. 
It would be simpler if there was a simple function to set the reset 
function of a simple device without having to know about Resettable unless 
necessary. All in all this conversion introduces more lines than it 
removes so I'm not sure it's an improvement. We could consider converting 
the DeviceReset functions to ResettableHoldPhase type and and have a 
device_class_set_reset_hold convenience function to get rid of DeviceReset 
legacy_reset in DeviceClass but keeping Resettable hidden from simple 
devices. But maybe that's not much less lines than open coding it so if 
nobody else cares I can accept this change but I don't like the additional 
complexity it brings.

Regards,
BALATON Zoltan

> Regards,
> Alejandro
>
> El lun, 30 nov 2026 a la(s) 9:14 a.m., BALATON Zoltan
> (balaton@eik.bme.hu) escribió:
>>
>> On Mon, 30 Nov 2026, Oscar Alejandro Sánchez Lucero wrote:
>>> This series converts the remaining PowerPC device models in hw/ppc/
>>> (pnv_psi, ppc4xx_devs, ppc4xx_sdram, ppce500_spin, spapr_cpu_core,
>>> spapr_iommu, spapr_pci, and spapr_vio) from the deprecated
>>> device_class_set_legacy_reset() to the three-phase ResettableClass
>>> interface.
>>
>> How is this different than what do_legacy_reset does calling a single
>> reset function at hold phase? While device_class_set_legacy_reset is
>> called legacy it does not mean it's deprecated for simple devices which
>> does not need multi-phase reset. Is there anything that this conversion is
>> needed for that cannot be done in do_legacy_reset keeping
>> device_class_set_legacy_reset as a convenience function for devices that
>> don't need multi-phase reset and avoid all this churn? If you're bothered
>> by the name it could be renamed to device_class_set_simple_reset or
>> device_class_set_reset_hold but that probably isn't worth the churn
>> either.
>>
>> Regards,
>> BALATON Zoltan
>>
>>> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>>> ---
>>> Oscar Alejandro Sánchez Lucero (8):
>>>      hw/ppc/pnv_psi: Convert to Resettable interface
>>>      hw/ppc/ppc4xx_devs: Convert to Resettable interface
>>>      hw/ppc/ppc4xx_sdram: Convert to Resettable interface
>>>      hw/ppc/ppce500_spin: Convert to Resettable interface
>>>      hw/ppc/spapr_cpu_core: Convert to Resettable interface
>>>      hw/ppc/spapr_iommu: Convert to Resettable interface
>>>      hw/ppc/spapr_pci: Convert to Resettable interface
>>>      hw/ppc/spapr_vio: Convert to Resettable interface
>>>
>>> hw/ppc/pnv_psi.c        | 24 +++++++++++++++++-------
>>> hw/ppc/ppc4xx_devs.c    | 27 +++++++++++++++++----------
>>> hw/ppc/ppc4xx_sdram.c   | 17 +++++++++++------
>>> hw/ppc/ppce500_spin.c   |  9 +++++----
>>> hw/ppc/spapr_cpu_core.c | 13 ++++++++-----
>>> hw/ppc/spapr_iommu.c    |  8 +++++---
>>> hw/ppc/spapr_pci.c      | 14 ++++++++------
>>> hw/ppc/spapr_vio.c      |  8 +++++---
>>> 8 files changed, 76 insertions(+), 44 deletions(-)
>>> ---
>>> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
>>> change-id: 20261130-ppc-resettable-d073d385443e
>>>
>>> Best regards,
>>> --
>>> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>>>
>>>
>>>
>
>
--3866299591-369840053-1796055249=:43546--

