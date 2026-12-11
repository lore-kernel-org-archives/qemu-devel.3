Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05914606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QNCD/1lI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qJEdNX5e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvAr-0002FM-HO; Fri, 11 Dec 2026 02:36:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbvAe-0002DK-1e
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 02:36:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbvAb-0006AK-Nq
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 02:35:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796974556;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
 b=QNCD/1lI1ACiVLHOuG7snjtVxn2IzPl3d5TGpesvhLpdT6IwTLPSIvw68X5at3+75VF4rt
 Zr9yZ4frGZa9rNFqn9VI6ASdKJfmrYiuFvgfu36DoHsz+9fMk+m37R10AP9KIMZm0X+cr1
 MRb7Kzccx9jQdT5+YyfPjDwZwWGAACM=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-YbqwxlRqPC2QsIlTkQRciQ-1; Fri, 11 Dec 2026 07:35:53 +0000
X-MC-Unique: YbqwxlRqPC2QsIlTkQRciQ-1
X-Mimecast-MFC-AGG-ID: YbqwxlRqPC2QsIlTkQRciQ_1796974553
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so708387a91.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 23:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796974553; x=1797579353; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
 b=qJEdNX5eryAfsR40BXlxQL/JPJKtsrCimM5vMAu9WgUGATTUa3CkxwmD+iV2gkBlAx
 VVdEvNuW4Td4rQ5qs5AJuOriI4xkrxVKYChj2R5crLreHMmcH0x3tWgSXUGBNbXGE2MJ
 u0utah41lmMKoE40NgRb4ppdLVQ8xSK65d4LfYYUFjjdDYvQwPxMcSnSJ9yTneKuzAL9
 47Ps2JQDSZuct3l2zy8rMkAh1CkpGM/O2twSEBIFRIkjLF5lHh3FFVjltGhG37dSjFVm
 7rpVSRHID5EtDXhZNODEjPwnMoNxYkO+IAby9+rRjMDCZrgZrg8eFgPi3fbyGWogU+mm
 QmvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796974553; x=1797579353;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
 b=jkErtqd3gIIGlWRZiX54EUlzaHcwUah11hkoY2ee2Mm+t/qftYawdPxP49QcDNZIMF
 8dRXzlj+DeK6sUS7r8PILAvLNwge1B2TG5RyLz4ym3w8ghqmi0TAsWWU8wNm0uuOSiXT
 ajLh3/GZzfyyhumRlL+H0b425WrI9kKyMTZ6tdWihmW+8dCJJd0VsxhlrjCH4qVydJ0V
 4vWnY8ah4py/88FZ1Jo5drjzCd922L7jdat/JW/KatP5Oj3gTkqHGl0YkHuUqek6xGMg
 ri6cCuWE9OqvwJNnf/ExANgIVxLfMPKCaDNLrjwi0FD1ijP1MM17hPkPAj8S8L2qP1rq
 rMOg==
X-Gm-Message-State: AB4q+uHUbcgkeY2kvu9nHQNkqo7IAUiw2fl7hSAbUZ0rml5XIPqcfBdJ
 eY5X7WQC1Fu1O6egvEm43jNFE7mq9uEMu2r66S52ZO1E6ELMr2UsMSCsOdXg7LdncAGSBTsmKtx
 RdoHOjqLFibjSu9VxuDRmi6vdU9LXwtHytsvlHY0APktabipksJKKAxIv
X-Gm-Gg: AZFdTZcltmWUtMIgTCmZQtMZtEOCLTFym4+bu3xpe/R2M+mS6+ywQVznl+HT/qbYB4Q
 ZE9Amb6sAu6t5bL+0EyL0Ef9wJBj2HfZRhFoAc4/qg8cSGvLQIgjnulF1ojEhDXj5OGLt3tpJ/P
 sT97Vz7Rc3uufsc/Qqss6PAUPNOlpnRE2ijyGACST5FXCfyGUsXCeVG8DOUuhCvRLF/khWFieZP
 abOcP/l3ZqNQ8yOIJZRW5urgcayHtBJzKE61kifAoATmxXqiUIr+g6EinnIqCIaalHo6cPDQxiP
 uJ7KYMwWdBYKxXTTgFU+BNZAUWx/6COFQvPTpTxOfjXyBVyhYqk6RJmGpB8qIW24My+AAn6kCcY
 ylsFKN2e24+TU/d5/8UD3hTbmIQXx1Vc+StQXec1J5lNCC+6Vprjk8RPvYsxUvw+CtW+oXLcgpv
 b3H1ya573TO+rK+zUEWTOc49y5gQ==
X-Received: by 2002:a17:90b:1d46:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b8ba81cb93mr1545399a91.37.1796974552599; 
 Thu, 10 Dec 2026 23:35:52 -0800 (PST)
X-Received: by 2002:a17:90b:1d46:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b8ba81cb93mr1545372a91.37.1796974551998; 
 Thu, 10 Dec 2026 23:35:51 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf487facsm2146071a91.5.2026.12.10.23.35.47
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:35:49 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
Date: Fri, 11 Dec 2026 13:05:34 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 10 Dec 2026, at 11:29=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
>> Hi Michael,
>=20
> Hi Ani,
>=20
>>=20
>>> On 9 Dec 2026, at 12:11=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>=20
>>> Currently the reset vector for APs (non-boot vCPUs) is scanned for =
(in
>>> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves =
the
>>> result in the AP's VMSA structure, along with the vCPU's reset-time
>>> register state. sev_es_set_reset_vector() will then later sync that
>>> VMSA state to the actual vCPU state prior to launching the guest. So =
the
>>> guest launches with the vCPUs in the expected reset state, and the
>>> measurement of that register state as recorded by the host will =
match
>>> the expected measurement based on the VMSA values.
>>>=20
>>> However, on confidential reset, the firmware will be reloaded and
>>> re-scanned for the reset vector via sev_es_save_reset_vector(), =
which
>>> will then be sync'd into the VMSA for the vCPU along with all the =
rest
>>> of the vCPU registers. However, the vCPU will not be in a reset =
state at
>>> this point, so stale register values from before the reset will be
>>> stored into the VMSA. Then when sev_es_set_reset_vector() is called
>>> later, these stale VMSA values will be synced back to the vCPU =
register
>>> state prior to re-launching the guest. This causes the measurement =
to
>>> potentially change after each reset, which is generally a fatal
>>> situation for the guest owner.
>>>=20
>>> Fix this by 1) no longer relying on the VMSA to store the reset =
vector
>>> and instead storing it in the sev-es-guest/sev-snp-guest object =
common
>>> state, and 2) always doing an explicit reset of the vCPU before
>>> initializing a fresh VMSA structure so that the VMSA will contain =
the
>>> reset-time vCPU state just like it did for the boot-time launch of =
the
>>> guest.
>>>=20
>>=20
>> I can see what you are trying to do. I am wondering how this works =
with IGVM with respect to the reset.
>> Recently I sent a patch there to fix cpu state not getting pushed =
into KVM
>>=20
>> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
>>=20
>> Do we need to do anything else here?
>=20
> It sounds like in your case you needed to defer all the way till the =
end
> of igvm_reset_hold() in order to load in the final VMSA state to the
> vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
>=20
> I saw that IGVM was still calling the sev_apply_cpu_context() via
> sev_es_set_reset_vector(),

With or without IGVM, I see this code path being called on SEV-SNP =
reset:

pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> =
x86_cpu_reset_hold() -> kvm_arch_reset_vcpu().=20

With IGVM, this is called after igvm_reset_hold(). Given this ...


> but from the looks of it that is too soon for
> IGVM (in the reset case at least, not sure if it has any relevance at
> initial boot), and it'll just get re-written later.
>=20
> So your patch seems sufficient for IGVM, and as far as this patch...
>=20
>>=20
>>>=20
>>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
>>> index 411f28dde2..2ccda083eb 100644
>>> --- a/accel/kvm/kvm-all.c
>>> +++ b/accel/kvm/kvm-all.c
>>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
>>>     * for confidential guest, this is the last possible place where =
we
>>>     * can call synchronize_all_post_init() to sync all vcpu states =
to
>>>     * kvm.
>>> +     *
>>> +     * That also means this is the last chance to reset vCPUs prior =
to
>>> +     * relaunching the guest, so go ahead and do that here too =
since the
>>> +     * normal reset that happens later will be too late for =
confidential VMs.
>>>     */
>>>    if (ms->cgs) {
>>> +        CPUState *cpu;
>>> +
>>> +        CPU_FOREACH(cpu) {
>>> +            cpu_reset(cpu);
>>> +        }
>>> +
>>>        cpu_synchronize_all_post_init();
>>=20
>>=20
>> I think when IGVM is used, we do not need to do either cpu_reset() or =
cpu_synchronize_all_post_init() here.
>=20
> Yes, I think they can be gated behind !IGVM, with your patch to =
igvm_reset_hold
> callback being the actual fix for the IGVM case.

Is explicitly calling cpu_reset() here still needed?=20

>=20
> Though I wonder if it makes sense to implement an analogous
> sev_reset_hold to cover the scenario in this patch in a similar manner
> as you did.

There is already sev_handle_reset() to handle the reset case. This =
callback is called on reset.exit() plaze so all state is locked in at =
this point.
=20
>=20
> I'm not sure who would still be relying on the
> cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
> maybe? I guess it would just become the defacto sync point for anyone
> that doesn't implement a reset_hold callback.

Since we are regenerating the state of the vm, from KVM perspective =
it=E2=80=99s a new VM. So that is why reset_vmfd() needs to call =
cpu_sync just like it does when a new VM is started.

>=20
> Thanks,
>=20
> Mike
>=20
>>=20
>>>    }
>>>    trace_kvm_reset_vmfd();
>>> diff --git a/target/i386/sev.c b/target/i386/sev.c
>>> index 604c2255ac..852899367c 100644
>>> --- a/target/i386/sev.c
>>> +++ b/target/i386/sev.c
>>> @@ -139,6 +139,8 @@ struct SevCommonState {
>>>    int sev_fd;
>>>    SevState state;
>>>    ResettableState reset_state;
>>> +    uint32_t reset_addr;
>>> +    bool reset_addr_valid;
>>>=20
>>>    QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
>>> };
>>> @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState =
*cpu, struct sev_es_save_area *vmsa)
>>>    vmsa->rflags =3D env->eflags;
>>> }
>>>=20
>>> -static void sev_es_set_ap_context(uint32_t reset_addr)
>>> +static void sev_es_set_ap_context(CPUState *cpu, uint32_t =
reset_addr)
>>> {
>>> -    CPUState *cpu;
>>>    struct sev_es_save_area vmsa;
>>>    SegmentCache cs;
>>>=20
>>> +    if (cpu->cpu_index =3D=3D 0) {
>>> +        /* Do not update the BSP reset state */
>>> +        return;
>>> +    }
>>> +
>>>    cs.selector =3D 0xf000;
>>>    cs.base =3D reset_addr & 0xffff0000;
>>>    cs.limit =3D 0xffff;
>>>    cs.flags =3D DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | =
DESC_R_MASK |
>>>               DESC_A_MASK;
>>>=20
>>> -    CPU_FOREACH(cpu) {
>>> -        if (cpu->cpu_index =3D=3D 0) {
>>> -            /* Do not update the BSP reset state */
>>> -            continue;
>>> -        }
>>> -        initialize_vmsa(cpu, &vmsa);
>>> -        seg_to_vmsa(&cs, &vmsa.cs);
>>> -        vmsa.rip =3D reset_addr & 0x0000ffff;
>>> -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
>>> -                            sizeof(struct sev_es_save_area),
>>> -                            0, &error_fatal);
>>> -    }
>>> +    initialize_vmsa(cpu, &vmsa);
>>> +    seg_to_vmsa(&cs, &vmsa.cs);
>>> +    vmsa.rip =3D reset_addr & 0x0000ffff;
>>> +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
>>> +                        sizeof(struct sev_es_save_area),
>>> +                        0, &error_fatal);
>>> }
>>>=20
>>> void sev_es_set_reset_vector(CPUState *cpu)
>>> {
>>>    if (sev_enabled()) {
>>> -        sev_apply_cpu_context(cpu);
>>> +        SevCommonState *sev_common =3D
>>> +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
>>> +
>>> +        /*
>>> +         * For non-IGVM APs, update the CPUState fields relating to =
initial
>>> +         * reset vector. For others (IGVM/BSP), the value will come =
directly
>>> +         * from the VMSA.
>>> +         */
>>> +        if (sev_common->reset_addr_valid && cpu->cpu_index !=3D 0) =
{
>>> +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
>>> +        } else {
>>> +            sev_apply_cpu_context(cpu);
>>> +        }
>>>    }
>>> }
>>>=20
>>> int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
>>> {
>>> +    SevCommonState *sev_common;
>>>    uint32_t addr;
>>>    int ret;
>>>=20
>>> @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>>>        return 0;
>>>    }
>>>=20
>>> +    sev_common =3D SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
>>> +    if (sev_common->reset_addr_valid) {
>>> +        return 0;
>>> +    }
>>> +
>>>    addr =3D 0;
>>>    ret =3D sev_es_find_reset_vector(flash_ptr, flash_size,
>>>                                   &addr);
>>> @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>>>        return ret;
>>>    }
>>>=20
>>> -    /*
>>> -     * The reset vector is saved into a CPU context for each AP but =
not for
>>> -     * the BSP. This is applied during guest startup or when the =
CPU is reset.
>>> -     */
>>>    if (addr) {
>>> -        sev_es_set_ap_context(addr);
>>> +        sev_common->reset_addr_valid =3D true;
>>> +        sev_common->reset_addr =3D addr;
>>>    }
>>>=20
>>>    return 0;
>>> --=20
>>> 2.43.0



