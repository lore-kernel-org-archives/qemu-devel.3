Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91DF606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=ZcefRYuj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcMsb-00045s-2U; Sat, 12 Dec 2026 08:11:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xcMsW-00045V-5x; Sat, 12 Dec 2026 08:11:08 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xcMsT-0007Fo-5r; Sat, 12 Dec 2026 08:11:07 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 4899A60C167;
 Sat, 12 Dec 2026 14:11:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797081061;
 bh=jfC9ZR8Vc/9e4t+QTSPHL0ujh0GZwID1NoykGX96pmc=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=ZcefRYujcEtAsBDYSR1qadYaHmpWShMLFFjM0ZFNaPdMDiQ3s5oyE91KyQaUipnFN
 BJfdQgej1zwkgnvlWgqG/hqE05EXTMfGtU5n3Zlbr/65N+hs/kEHpDjwRYDqY0UfMW
 QL62DdBvoGlwwbzhSl4/qo6WVVcHeBpcA1mV0sFQCPMgRjE2alRh5SnqyOGaRL6Tcy
 CxxtJLHxWD9ZZwPyRSOtHO8J2CT1MmIqpaqIsa62YbTbfrylEWsjWZ+Bk8o2MJGusT
 5ocRBUfQzDAdD8fIq0preKiPUXW9nOjU98VhVCB4lh/b6PGNoYNJY/mIRLXAs50Be/
 +migRU9nB7Prg==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id yOPaPBNMKJiA; Sat, 12 Dec 2026 14:10:58 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id E54C260C0C9; Sat, 12 Dec 2026 14:10:58 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id E32211398B0;
 Sat, 12 Dec 2026 14:10:58 +0100 (CET)
Date: Sat, 12 Dec 2026 14:10:58 +0100 (CET)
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
In-Reply-To: <db4b486c045c45e8e045c82f499233bc9082373c.1797010849.git.zakinko@snowrabbit.org>
Message-ID: <6a0bdcd1-12c4-d8d9-df82-01042abd15af@eik.bme.hu>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
 <db4b486c045c45e8e045c82f499233bc9082373c.1797010849.git.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Showta Ishizaki wrote:
> The 970 in Apple's machines runs with MSR[HV] set, and LPES0 and LPES1
> in HID4 always read 0, so there is no supervisor state with HV clear.
> Linux describes this in 969391c58a4e ("powerpc, KVM: Split HVMODE_206
> cpu feature bit into separate HV and architecture bits") and tells such
> a 970 apart by whether LPES1 can be set; xnu's start64 builds its first
> MSR with HV set.
>
> A System Reset interrupt sets MSR[HV] (Power ISA 2.02 Book III 5.5,
> Figure 35).  ppc_cpu_reset_hold() asks for it, but hreg_store_msr()
> does not set HV from a state without it, so a machine has to, as
> pnv_core_cpu_reset() does.  Do that on mac99 for a CPU that has the
> bit, and keep the LPES bits of HID4 at 0.  Both are for TCG only:
> under KVM the host decides the MSR and HID4 of the guest.  None of
> mac99's CPUs has the bit yet.
>
> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
> ---
> hw/ppc/mac_newworld.c   | 14 ++++++++++++++
> target/ppc/cpu.h        |  1 +
> target/ppc/mmu-hash64.c |  3 +++
> 3 files changed, 18 insertions(+)
>
> diff --git a/hw/ppc/mac_newworld.c b/hw/ppc/mac_newworld.c
> index 3680d96ed3..e738a868b9 100644
> --- a/hw/ppc/mac_newworld.c
> +++ b/hw/ppc/mac_newworld.c
> @@ -71,6 +71,7 @@
> #include "qemu/error-report.h"
> #include "system/kvm.h"
> #include "system/reset.h"
> +#include "helper_regs.h"
> #include "kvm_ppc.h"
> #include "hw/usb/usb.h"
> #include "hw/core/sysbus.h"
> @@ -127,6 +128,11 @@ static void ppc_core99_reset(void *opaque)
>     cpu_reset(CPU(cpu));
>     /* 970 CPUs want to get their initial IP as part of their boot protocol */
>     cpu->env.nip = PROM_BASE + 0x100;
> +    /* A system reset puts a CPU with hypervisor state into it */
> +    if (!kvm_enabled() && (cpu->env.msr_mask & MSR_HVB)) {
> +        cpu->env.msr |= MSR_HVB;
> +        hreg_compute_hflags(&cpu->env);
> +    }
> }
>
> /* PowerPC Mac99 hardware initialisation */
> @@ -164,6 +170,14 @@ static void ppc_core99_init(MachineState *machine)
>
>         /* Set time-base frequency to 100 Mhz */
>         cpu_ppc_tb_init(env, TBFREQ);
> +        /*
> +         * The 970 in Apple's machines runs with MSR[HV] set, and LPES0
> +         * and LPES1 in HID4 stay 0.  Linux tells this apart from a 970
> +         * that can run a partition by whether LPES1 can be set
> +         * (969391c58a4e); xnu starts with HV set.  Under KVM the host
> +         * decides both.
> +         */
> +        cpu->lpes_read_only = !kvm_enabled();

Is this the best place to patch CPU behaviour? If this is a behaviour of 
the 970 CPU and not specific to Apple these should probably go somewhere 
in target/ppc/ as part of the CPU emulation not here in machine emulation. 
Or is it something only Apple does?

Regards,
BALATON Zoltan

>         qemu_register_reset(ppc_core99_reset, cpu);
>     }
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 0223df9da3..c190403424 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -1532,6 +1532,7 @@ struct ArchCPU {
>     int32_t node_id; /* NUMA node this CPU belongs to */
>     PPCHash64Options *hash64_opts;
>     bool rtas_stopped_state;
> +    bool lpes_read_only;    /* HID4 keeps LPES at 0 */
>
>     /* Those resources are used only during code translation */
>     /* opcode handlers */
> diff --git a/target/ppc/mmu-hash64.c b/target/ppc/mmu-hash64.c
> index 9c3c781ff1..6673e6f313 100644
> --- a/target/ppc/mmu-hash64.c
> +++ b/target/ppc/mmu-hash64.c
> @@ -1232,6 +1232,9 @@ void HELPER(store_970_hid4)(CPUPPCState *env, target_ulong val)
>     PowerPCCPU *cpu = env_archcpu(env);
>     target_ulong lpcr;
>
> +    if (cpu->lpes_read_only) {
> +        val &= ~(HID4_970_LPES0 | HID4_970_LPES1);
> +    }
>     env->spr[SPR_970_HID4] = val;
>
>     /* Under a virtual hypervisor the machine owns LPES, not the guest */
>

