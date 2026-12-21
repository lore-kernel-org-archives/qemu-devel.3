Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CC0608FD15
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=MkIPRUW1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfhX0-00041p-4u; Mon, 21 Dec 2026 12:50:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xfhWa-0003yb-Le; Mon, 21 Dec 2026 12:50:22 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xfhWW-0007NL-7I; Mon, 21 Dec 2026 12:50:14 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id B7D6F60C09B;
 Mon, 21 Dec 2026 18:50:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797875406;
 bh=g6+VaO8ByWeqsm6IIh8GNHYU8ynmD+DK8+EjVYFabZA=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=MkIPRUW1pWYu5uRxvtze4U1lAuADb3esMqc8onJLlCOqlas38QOHxA18XUavwQPlS
 qVKVOZXHLtY55ca8j+IN04CVomIEWW1S/wA0b70/A0FLkpJ/hjUTUbKYqGROMvBjvr
 gIFjfE66tXNecnglUI/yyXRH80Iv+7fHs3DP5JmfnqflQy9Vr9hC/YKS+ZokEUZrHM
 DNiAa7ApfQpIBU9PV4zjTI6gsLE/6QE0froaAq5FjpTWGwnCloQy0crVR/ZM5d5F1O
 g/PEloOCqRVgF8GMQzjPyN4atGIcNjM2Qz38c5m6mW8lOttN4uRDl69wzYqdemuVh7
 Uys+tA/q6+DJw==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id 5EHs08FyrevT; Mon, 21 Dec 2026 18:50:04 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id A838060C099; Mon, 21 Dec 2026 18:50:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id A6969139C0A;
 Mon, 21 Dec 2026 18:50:04 +0100 (CET)
Date: Mon, 21 Dec 2026 18:50:04 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Showta Ishizaki <zakinko@snowrabbit.org>
cc: qemu-ppc@nongnu.org, qemu-devel@nongnu.org, 
 Nicholas Piggin <npiggin@gmail.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
Subject: Re: [PATCH 05/10] hw/ppc/mac_newworld: Run the 970 in hypervisor
 state as Apple's do
In-Reply-To: <reply05.1797872935.a96aa6c5@snowrabbit.org>
Message-ID: <ebb2d749-ebf0-8508-1fdb-2897a4c787d5@eik.bme.hu>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
 <db4b486c045c45e8e045c82f499233bc9082373c.1797010849.git.zakinko@snowrabbit.org>
 <6a0bdcd1-12c4-d8d9-df82-01042abd15af@eik.bme.hu>
 <reply05.1797872935.a96aa6c5@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Showta Ishizaki wrote:
> On Sat, 12 Dec 2026, BALATON Zoltan wrote:
>> On Sat, 12 Dec 2026, Showta Ishizaki wrote:
>>> @@ -127,6 +128,11 @@ static void ppc_core99_reset(void *opaque)
>>>     cpu_reset(CPU(cpu));
>>>     /* 970 CPUs want to get their initial IP as part of their boot protocol */
>>>     cpu->env.nip = PROM_BASE + 0x100;
>>> +    /* A system reset puts a CPU with hypervisor state into it */
>>> +    if (!kvm_enabled() && (cpu->env.msr_mask & MSR_HVB)) {
>>> +        cpu->env.msr |= MSR_HVB;
>>> +        hreg_compute_hflags(&cpu->env);
>>> +    }
>>> }
> [...]
>>> +        cpu->lpes_read_only = !kvm_enabled();
>>
>> Is this the best place to patch CPU behaviour? If this is a behaviour of
>> the 970 CPU and not specific to Apple these should probably go somewhere
>> in target/ppc/ as part of the CPU emulation not here in machine emulation.
>> Or is it something only Apple does?
>
> Thank you for looking at this. It is a bit of both.
>
> Entering hypervisor state on reset belongs to the CPU: a System Reset
> sets MSR[HV] (Power ISA 2.02 Book III 5.5, Figure 35), and Apple has
> nothing to do with it. ppc_cpu_reset_hold() already builds its MSR with
> HV set, but hreg_store_msr() keeps HV clear when the old MSR has it
> clear, so a CPU only came out of reset in hypervisor state if it had
> been in it before. pnv_core_cpu_reset() sets it again afterwards, and I
> had followed that for mac99. For v2 I have moved it into
> ppc_cpu_reset_hold(), for TCG, and dropped the mac99 hunk. pseries is
> unchanged, as the virtual hypervisor takes HV out of msr_mask before
> the first reset.

Thanks, at least this avoids needing to include helper_regs.h and having 
to poke into the CPU emulation from machine code.

> LPES0 and LPES1 staying 0 is Apple's. On their machines the 970 always
> runs with MSR[HV] set, and Linux tells it apart from a 970 that can run
> partitions by whether LPES1 can be set (969391c58a4e). So I would keep
> lpes_read_only on mac99, unless you would rather see it elsewhere.

This would still need adding the lpes_read_only field to the CPU and tweak 
it here so I wonder if that could be avoided too. Does the 970 actually 
implement these bits or how does the Mac make them read only? The 970FX 
documentation I could find did not explain it. The LPES bits are 
documented in the HID4 register but not much is said about how they work. 
Maybe it's documented somewhere else? Since we do not emulate any other 
machine currently which uses 970 that could use LPES I'd say we could just 
make this unconditionally read only for 970 for now matching the Mac with 
a comment about it in HELPER(store_970_hid4) and only think about making 
it configurable if we ever add another machine that needs different 
behaviour. Or is there a use for non-read only LPES on 970 now? If not IMO 
just keep it simple.

Regards,
BALATON Zoltan

