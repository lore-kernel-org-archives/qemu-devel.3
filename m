Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F52606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=aIIypUTn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgth-0002GM-VA; Mon, 21 Dec 2026 12:10:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xfgtf-0002Fz-78; Mon, 21 Dec 2026 12:10:03 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xfgsi-0000Ap-EK; Mon, 21 Dec 2026 12:10:02 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 71DBBC9336; Tue, 22 Dec 2026 02:08:57 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
 s=bambi; t=1797872937;
 bh=ttUf12rXGDkNQ9Cgja7hKjAliKoI8N4xK20XE5l7EBg=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=aIIypUTnub52C5oNodmUN1kljzJSzFo+629nzFJe2Am5cHPSe5u99FXgSmueqUrde
 pWLFA81C1m6FpzdI3gDNr0oh7eGa/8FKc2C1uEERLVeCW7v8rSRo/3/0gIQQIGk7Sp
 EDSNvMcRTvWyt1iJjIVw0RTJEpjj1oYtrQkmnjWlAT7xKPmXtjbe86O4VPoGQ5s4bY
 3YTg3Y6nXuqYCMZFuWVK9YvSoD7DZcqzY7Si+U+0UeuhP6C0tOoLn8PVb2iCwEeTEK
 hRO4HPdQQVrQR97P3GwiTcg6UQ6mL+Fw5SE+md1kgpWVuECGXmHERn0Eh9U3TZR0VM
 bcP8MxvxE1RUQ==
Date: Tue, 22 Dec 2026 02:08:55 +0900
Message-ID: <reply05.1797872935.a96aa6c5@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, zakinko@snowrabbit.org
Subject: Re: [PATCH 05/10] hw/ppc/mac_newworld: Run the 970 in hypervisor
 state as Apple's do
In-Reply-To: <6a0bdcd1-12c4-d8d9-df82-01042abd15af@eik.bme.hu>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
 <db4b486c045c45e8e045c82f499233bc9082373c.1797010849.git.zakinko@snowrabbit.org>
 <6a0bdcd1-12c4-d8d9-df82-01042abd15af@eik.bme.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

On Sat, 12 Dec 2026, BALATON Zoltan wrote:
> On Sat, 12 Dec 2026, Showta Ishizaki wrote:
>> @@ -127,6 +128,11 @@ static void ppc_core99_reset(void *opaque)
>>     cpu_reset(CPU(cpu));
>>     /* 970 CPUs want to get their initial IP as part of their boot protocol */
>>     cpu->env.nip = PROM_BASE + 0x100;
>> +    /* A system reset puts a CPU with hypervisor state into it */
>> +    if (!kvm_enabled() && (cpu->env.msr_mask & MSR_HVB)) {
>> +        cpu->env.msr |= MSR_HVB;
>> +        hreg_compute_hflags(&cpu->env);
>> +    }
>> }
[...]
>> +        cpu->lpes_read_only = !kvm_enabled();
>
> Is this the best place to patch CPU behaviour? If this is a behaviour of
> the 970 CPU and not specific to Apple these should probably go somewhere
> in target/ppc/ as part of the CPU emulation not here in machine emulation.
> Or is it something only Apple does?

Thank you for looking at this. It is a bit of both.

Entering hypervisor state on reset belongs to the CPU: a System Reset
sets MSR[HV] (Power ISA 2.02 Book III 5.5, Figure 35), and Apple has
nothing to do with it. ppc_cpu_reset_hold() already builds its MSR with
HV set, but hreg_store_msr() keeps HV clear when the old MSR has it
clear, so a CPU only came out of reset in hypervisor state if it had
been in it before. pnv_core_cpu_reset() sets it again afterwards, and I
had followed that for mac99. For v2 I have moved it into
ppc_cpu_reset_hold(), for TCG, and dropped the mac99 hunk. pseries is
unchanged, as the virtual hypervisor takes HV out of msr_mask before
the first reset.

LPES0 and LPES1 staying 0 is Apple's. On their machines the 970 always
runs with MSR[HV] set, and Linux tells it apart from a 970 that can run
partitions by whether LPES1 can be set (969391c58a4e). So I would keep
lpes_read_only on mac99, unless you would rather see it elsewhere.

Regards,
Showta Ishizaki

