Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398C3606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gzWrTHRC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kDF1yi68
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFlH-0001Dz-0j; Wed, 09 Dec 2026 06:23:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbFlC-0001DG-2U
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:22:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbFlA-0003C2-3b
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:22:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815370;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
 b=gzWrTHRCcfzfgp4OqJQEXfAlqutDV2WxLFp+em/R47xdsO0WONRQE2P4Ddes7qfCUap24L
 KjzjKozY68ofpfqDuGf04BTF8WP9lk0b3vnoGZEJQAjhu3tDRnfZYyas/nVvpsWVmKWxhc
 PnNeZ7jXxO4ol+YCEIpnyZMNC9FX9G8=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-82-1EUmtRLSPuGzGrIG80Fa9g-1; Wed, 9 Dec 2026 11:22:48 +0000
X-MC-Unique: 1EUmtRLSPuGzGrIG80Fa9g-1
X-Mimecast-MFC-AGG-ID: 1EUmtRLSPuGzGrIG80Fa9g_1796815368
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cd60e4e8bc3so413988a12.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 03:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796815367; x=1797420167; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
 b=kDF1yi68Bp5k1y71p2oEQyhG3K8D3/vkrSZWyjNyEFxG9AtyGNRFcRvKRvhPwYSDUH
 9ySoYD8jDxJv2cffDAOl+tIZlB9uHYR16dXqip9XhYPv8MUk6gYuODwHig+wEZuRNqYI
 Y1JEkCynsKS2V12GgC1wSshiDtZTtWNqsZWbxzvloMfz1GGPQseqXaaO9IBc+dt3dsku
 +Dx9ERUgjTbXVUNnhnplaryiEhSxXNTrNvqY5Y73pZtujBobFVED5YKJogrjyny8gFJE
 o15fElmFXVe6Y43SkjaoXKMvZ4CL+llFEkIM89odB1YppKUWGoZ9jPGlLGCZvQgBerbV
 lMtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796815367; x=1797420167;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
 b=JaOKba2zyxmXmD9joiCoxlI0xtjQACiUbNP96e0uLzqay7HdqNMVUrm29ekR1JPIsA
 k06W+yRP5SeNU9eYYx1rWSl6Oqn9/CQ1Y0JMmp2c9Re4iIquXrwLdzB4tzSy5qRE0aco
 +WTeqijNR73vRhWaiPUeB9HrYIYDWAznvJiWhuT0JElI5NSLQt3D5rZi8WZMyvbrTfk4
 /V+YHhYqV/DlX+dskBtezxdo53uIDy2rgcSDmRTW5ma8UFzsRg5BLIeLp13KEOSzI1Jv
 MhbzEjTmgGxugSn18WnA9VmBoPD/2BQcY7DXwVEQtpvtN0GBGFH9Qm2MpAzdLtoN17fb
 OPrg==
X-Gm-Message-State: APuU4Z81kb+G3qghAZc/pvd6ZmrWRjmsXEplC8x4LvlZX5CaZa+Suozl
 A7t8+duaCHg3Wg6UiNEbjcO9pIFmY+zgrSRBdWnM0or4apC+uizM/g1WlCR87F233YfA3tTecP9
 pecXeR+8p2qjJKYrW/czR0BJo6HYnppDb7RGk6NWu/BPmMrpHVNV5/tor
X-Gm-Gg: AZFdTZc3dIOsHh3jjpnLcgLTT+vcUO0cOMxQ/e1WupZLP32jVW6KivU44tphkLjwXbD
 XskJifK0+CpAaSFkXhm3j4TNzbXCAqMMQ+H3K5v7yZPTeFGNO+A4sweysIjsz+j1P8mRdpEU7SL
 AqpT1PxM8rngY31jqTt8J5qeAhmj/ILic2ZPyszVAwf8kUyQ7V/i4CJjuyoNNQDD7krynhtqr/E
 f6CNk98AHoDCV8gjuxlIO/DSiTIFpzrZGXjjuNOPHrNWcW0f8UYPBrNpomCKDXD/OUZkXshe1M6
 Y7yXFKt7VxNfdOY3/MFa8bS7ZfAQ9zb6hIYqRR2BSGpxFaykUnvXRNebnRzEp+Oq/kHeYhJDnJk
 /+G791/TQ/9T/M80XarcnIqtFSbBRYDGRFGveUzoohbT895srgQbcwE17LD8mRUPWETWwdVUXDf
 pR8piSm+vEqJtbX7ESdxvtilIb
X-Received: by 2002:a05:6a20:d505:b0:3e1:9071:acb6 with SMTP id
 adf61e73a8af0-41c5cfa5f49mr3075029637.46.1796815367599; 
 Wed, 09 Dec 2026 03:22:47 -0800 (PST)
X-Received: by 2002:a05:6a20:d505:b0:3e1:9071:acb6 with SMTP id
 adf61e73a8af0-41c5cfa5f49mr3074999637.46.1796815367081; 
 Wed, 09 Dec 2026 03:22:47 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.34])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17949c806sm641176a12.18.2026.12.09.03.22.44
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:22:46 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <20261208184129.24960-2-michael.roth@amd.com>
Date: Wed, 9 Dec 2026 16:52:32 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.133.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

> On 9 Dec 2026, at 12:11=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves =
the
> result in the AP's VMSA structure, along with the vCPU's reset-time
> register state. sev_es_set_reset_vector() will then later sync that
> VMSA state to the actual vCPU state prior to launching the guest. So =
the
> guest launches with the vCPUs in the expected reset state, and the
> measurement of that register state as recorded by the host will match
> the expected measurement based on the VMSA values.
>=20
> However, on confidential reset, the firmware will be reloaded and
> re-scanned for the reset vector via sev_es_save_reset_vector(), which
> will then be sync'd into the VMSA for the vCPU along with all the rest
> of the vCPU registers. However, the vCPU will not be in a reset state =
at
> this point, so stale register values from before the reset will be
> stored into the VMSA. Then when sev_es_set_reset_vector() is called
> later, these stale VMSA values will be synced back to the vCPU =
register
> state prior to re-launching the guest. This causes the measurement to
> potentially change after each reset, which is generally a fatal
> situation for the guest owner.
>=20
> Fix this by 1) no longer relying on the VMSA to store the reset vector
> and instead storing it in the sev-es-guest/sev-snp-guest object common
> state, and 2) always doing an explicit reset of the vCPU before
> initializing a fresh VMSA structure so that the VMSA will contain the
> reset-time vCPU state just like it did for the boot-time launch of the
> guest.
>=20

I can see what you are trying to do. I am wondering how this works with =
IGVM with respect to the reset.
Recently I sent a patch there to fix cpu state not getting pushed into =
KVM

https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html

Do we need to do anything else here?

> Fixes: 98884e0cc109 ("accel/kvm: add changes required to support KVM =
VM file descriptor change")
> Cc: qemu-stable@nongnu.org
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Marcelo Tosatti <mtosatti@redhat.com>
> Cc: Zhao Liu <zhao1.liu@intel.com>
> Cc: Ani Sinha <anisinha@redhat.com>
> Cc: kvm@vger.kernel.org
> Signed-off-by: Michael Roth <michael.roth@amd.com>
> ---
> v2:
>  - Fix uninitialized use of 'sev_common' variable
>=20
> accel/kvm/kvm-all.c | 10 +++++++++
> target/i386/sev.c   | 55 ++++++++++++++++++++++++++++-----------------
> 2 files changed, 45 insertions(+), 20 deletions(-)
>=20
> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> index 411f28dde2..2ccda083eb 100644
> --- a/accel/kvm/kvm-all.c
> +++ b/accel/kvm/kvm-all.c
> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
>      * for confidential guest, this is the last possible place where =
we
>      * can call synchronize_all_post_init() to sync all vcpu states to
>      * kvm.
> +     *
> +     * That also means this is the last chance to reset vCPUs prior =
to
> +     * relaunching the guest, so go ahead and do that here too since =
the
> +     * normal reset that happens later will be too late for =
confidential VMs.
>      */
>     if (ms->cgs) {
> +        CPUState *cpu;
> +
> +        CPU_FOREACH(cpu) {
> +            cpu_reset(cpu);
> +        }
> +
>         cpu_synchronize_all_post_init();


I think when IGVM is used, we do not need to do either cpu_reset() or =
cpu_synchronize_all_post_init() here.

>     }
>     trace_kvm_reset_vmfd();
> diff --git a/target/i386/sev.c b/target/i386/sev.c
> index 604c2255ac..852899367c 100644
> --- a/target/i386/sev.c
> +++ b/target/i386/sev.c
> @@ -139,6 +139,8 @@ struct SevCommonState {
>     int sev_fd;
>     SevState state;
>     ResettableState reset_state;
> +    uint32_t reset_addr;
> +    bool reset_addr_valid;
>=20
>     QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
> };
> @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState =
*cpu, struct sev_es_save_area *vmsa)
>     vmsa->rflags =3D env->eflags;
> }
>=20
> -static void sev_es_set_ap_context(uint32_t reset_addr)
> +static void sev_es_set_ap_context(CPUState *cpu, uint32_t reset_addr)
> {
> -    CPUState *cpu;
>     struct sev_es_save_area vmsa;
>     SegmentCache cs;
>=20
> +    if (cpu->cpu_index =3D=3D 0) {
> +        /* Do not update the BSP reset state */
> +        return;
> +    }
> +
>     cs.selector =3D 0xf000;
>     cs.base =3D reset_addr & 0xffff0000;
>     cs.limit =3D 0xffff;
>     cs.flags =3D DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | =
DESC_R_MASK |
>                DESC_A_MASK;
>=20
> -    CPU_FOREACH(cpu) {
> -        if (cpu->cpu_index =3D=3D 0) {
> -            /* Do not update the BSP reset state */
> -            continue;
> -        }
> -        initialize_vmsa(cpu, &vmsa);
> -        seg_to_vmsa(&cs, &vmsa.cs);
> -        vmsa.rip =3D reset_addr & 0x0000ffff;
> -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
> -                            sizeof(struct sev_es_save_area),
> -                            0, &error_fatal);
> -    }
> +    initialize_vmsa(cpu, &vmsa);
> +    seg_to_vmsa(&cs, &vmsa.cs);
> +    vmsa.rip =3D reset_addr & 0x0000ffff;
> +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
> +                        sizeof(struct sev_es_save_area),
> +                        0, &error_fatal);
> }
>=20
> void sev_es_set_reset_vector(CPUState *cpu)
> {
>     if (sev_enabled()) {
> -        sev_apply_cpu_context(cpu);
> +        SevCommonState *sev_common =3D
> +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> +
> +        /*
> +         * For non-IGVM APs, update the CPUState fields relating to =
initial
> +         * reset vector. For others (IGVM/BSP), the value will come =
directly
> +         * from the VMSA.
> +         */
> +        if (sev_common->reset_addr_valid && cpu->cpu_index !=3D 0) {
> +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
> +        } else {
> +            sev_apply_cpu_context(cpu);
> +        }
>     }
> }
>=20
> int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> {
> +    SevCommonState *sev_common;
>     uint32_t addr;
>     int ret;
>=20
> @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>         return 0;
>     }
>=20
> +    sev_common =3D SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> +    if (sev_common->reset_addr_valid) {
> +        return 0;
> +    }
> +
>     addr =3D 0;
>     ret =3D sev_es_find_reset_vector(flash_ptr, flash_size,
>                                    &addr);
> @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>         return ret;
>     }
>=20
> -    /*
> -     * The reset vector is saved into a CPU context for each AP but =
not for
> -     * the BSP. This is applied during guest startup or when the CPU =
is reset.
> -     */
>     if (addr) {
> -        sev_es_set_ap_context(addr);
> +        sev_common->reset_addr_valid =3D true;
> +        sev_common->reset_addr =3D addr;
>     }
>=20
>     return 0;
> --=20
> 2.43.0
>=20
>=20


