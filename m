Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E771606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TBRT/SCK;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dm2Cnv1t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbHTM-0002IE-Tj; Wed, 09 Dec 2026 08:12:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbHTL-0002HK-6V
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 08:12:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbHTI-00015A-Bc
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 08:12:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796821954;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 b=TBRT/SCKpYkWmeAPVbJI8AhmzKDO9dop8YbzEqyCpM8kQWs5hKkPLsdajCEplT4piJXaWS
 yQ4QjZN1bSVpndUKIrkjNhxlrilSeSrOMcxsoyybJ/vg2DT9FHQsCsGNQePmoJbOXwpWFb
 HQPqpvKQX7fp6fTo+yMOCe1qWSFYut0=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-F0EEAPwkNxKYMgdQkAwNsQ-1; Wed, 9 Dec 2026 13:12:33 +0000
X-MC-Unique: F0EEAPwkNxKYMgdQkAwNsQ-1
X-Mimecast-MFC-AGG-ID: F0EEAPwkNxKYMgdQkAwNsQ_1796821952
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce13c91257dso488086a12.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 05:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821952; cv=none;
 d=google.com; s=arc-20260327;
 b=HlajgSLiwmHpDol6VGomuIKE8Z09qQ9NjnDuSt/oyDsz32EB53hoOFSaLkhzUxN2z4
 r+jgFXa6OSuf3IOVMbMDVbw0VFjXSJ02sfJD8jdnbvH7vnURS6QTyVC/vTXIzXfVWTae
 D/97GVxUy9O376Cyf3pfOVS1XnU3wbR3Wgc1WZNZQS6dk6wn+St4oZNo7fReTI3w44Kw
 VGSFLfmwoV7eioePza0rNgpIRfG5pmAXd5MS8Zkb8zuY9ENAJdxDQwjShAkuN10PZ3cc
 +KcqDBDdAm1/UC1yMjAnT6K6plZ6N9wOPCnKHaTKWeKFSyHEA7lKi4snS/LKqvXwhLbI
 PreA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 fh=xMTKHlVYsz5r4R+J0tGQ2IUzbJBSSBffqXkNVv0etW4=;
 b=DjLlLodgxthDFJU4RVXiaJ3w1qpmzaN69MisJAVFLwE6NaiDDTRDV0l9sNA5tDqP5V
 V65voPtLBu8jWGGFGMMeuNuQdUL+wrDaABTimQSkRH2RpDV8BHLiXOtGQGrJgzaDWo+u
 wj33ThPmjfxZjtMdQ8iNL/4dx/8HceF0kMRH5zC5tb6mPItFZTIX3P136w7JnyclTlbA
 3LHG2jGOp5KKalEmyBD9FmeN9rrcJV5DMTHrh7Q5noN5Obc9+MVaDCnEwAE0TOO7xaCM
 GRk9Jk4ZAJelrXOIApy7d+M2VVdCx9kVj6o4fJeHVwMFYzqUtvvdVdsfL7K/haHH3ps3
 6wrA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796821952; x=1797426752; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 b=Dm2Cnv1tFfgwUyWgphp7LFMTm+efG6ByKny+skM4RjZumAf8OB159LsxTcSXjLp9nH
 IpP5qg7OVh1h1HGmA5etgOqR4r6WlQGWtXTozR2w0vClCn+le/8kuwqLuGd5E15Sn/+r
 AWRWWK4JKZ7rCBSOoTKLDKoOvJAN+wci0SOefOzZ4gH4Fu1NIm0YaQMfX/6m9eXHqSs3
 Yt1CwdYLZWg+JPQloM1r8d1qE4XitepfBqqpw5YbIdlHe80CXVAGqoIL1bbP5H8hkHnw
 o/wnT8AakDcd7VyLAl1qIGJqKTP9sNjvKVH/P2CfXXX8ljPlKtMsGg9FjrlAlGyTbMWp
 5fOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796821952; x=1797426752;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 b=Axj2toD0GTdgmK3G1hFCztcb9XqUcJS1jvhpHzRQKhGwk4Uo/cj0++Or1DxVIvtRZq
 HtKxlTnElee+4oOMXlCIZ7PjnlvhX9uXstiC+jQiAiKcqyZatsBI/KChFxbGD6yYGVlO
 7LZfkCeWaTSHrcEvV7Pgef8moOvDy3mo0qjt3QQqLIi28pbxyh67NWr9gNn3THEL/Oy5
 vwrqxIYzObgCLZQuiS1a4sjoQkIC3I/JlNpx2Ns9Cn2IATEIN+EY70R1JdRKJmq8WntN
 n9NZoviNoOxGAQ6mqAcesDn9tueUiIcBCDyiXcdghSSyoAMJ+plDp5EWMJY78PI/Rt2J
 2bOQ==
X-Gm-Message-State: AB4q+uEvc5YFknwoYyrVxvRsbj7F9NgbadXDId4mUpNHftfZ/6EmYcm+
 OvaoZX41qAkYgwvdypZePLb/qxjreqMunR8L5k8mzXHC5vES/Vvzl4DmcHeadsTxCwKNTefTIMn
 2HJi1uV4kA/pQ/rhb9lMrKdrzxMv7RVn7BTJNEmI+8oY6fjbqZRa4g2r7RNXrlIWR+kwF+w9WNQ
 LOr5PbrrPt/yPKNE5DPXh9aNrCboLJo90=
X-Gm-Gg: AZFdTZde5frNKyRc+tu+ldWbHe/NvGN/xRxVqbduo8Tm3nyOdKEKhKqj5yxzafKae66
 EtFFSKM6zXNaTCb3XKkvXv7YfTkWXANPxfvtDUreb6jtJy7/kuoNGDFmn2YpsBqCXgTcChnybf3
 RkV7BKN9BOXxqAOTkiMJSn4Ntpg+sVcFF99FGFMWNTrpX1txGCLD+YTUUXokBj5XWQSMb8y+NRS
 nbK2vpPdBBn5Tmgmij1pEsPCEqgJeLITyyRGeXIZj1ST7xrb2V0QT9byn4iJNYcLQ5Ln9klcxSQ
 VA==
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr2990137a91.24.1796821951917; 
 Wed, 09 Dec 2026 05:12:31 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr2990096a91.24.1796821951324; Wed, 09 Dec 2026
 05:12:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261022-query-reg-v3-0-7ad902b9a7cf@redhat.com>
 <20261022-query-reg-v3-13-7ad902b9a7cf@redhat.com>
 <9b038f45-04f7-4753-9ac9-d1836d16058a@vivier.eu>
In-Reply-To: <9b038f45-04f7-4753-9ac9-d1836d16058a@vivier.eu>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 9 Dec 2026 17:12:19 +0400
X-Gm-Features: Aa3M54qyB3Q41ZTt_To7-P7952Abk8GWVCUw3O8-wT6q1bnMXQ5_SMyWrNYPZ0E
Message-ID: <CAMxuvaxLqnNYA+VjTmY8V5THtKq2NytC30i=KxFxi6afC7ULhw@mail.gmail.com>
Subject: Re: [PATCH v3 13/18] target/m68k: expose system registers to monitors
 via gdbstub
To: Laurent Vivier <laurent@vivier.eu>
Cc: qemu-devel@nongnu.org, "Dr. David Alan Gilbert" <dave@treblig.org>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Glenn Miles <milesg@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Max Filippov <jcmvbkbc@gmail.com>,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Mon, Nov 2, 2026 at 4:00=E2=80=AFPM Laurent Vivier <laurent@vivier.eu> w=
rote:
>
> Le 22/10/2026 =C3=A0 12:56, Marc-Andr=C3=A9 Lureau a =C3=A9crit :
> > Replace the HMP-specific MonitorDef with a GDB feature that exposes
> > supervisor stack pointers (ssp, usp, isp), function code registers (sfc=
,
> > dfc), MMU registers (urp, srp, dttr0/1, ittr0/1, mmusr) as read-only
> > system registers through the internal GDB coprocessor interface.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   configs/targets/m68k-softmmu.mak |  2 +-
> >   gdbstub/gdb-xml/m68k-system.xml  | 32 ++++++++++++++++++++++++++
> >   target/m68k/cpu.c                | 22 ------------------
> >   target/m68k/helper.c             | 49 +++++++++++++++++++++++++++++++=
++++++++-
> >   4 files changed, 81 insertions(+), 24 deletions(-)
> >
> > diff --git a/configs/targets/m68k-softmmu.mak b/configs/targets/m68k-so=
ftmmu.mak
> > index 0bc889f326e3..f3ac9b74c862 100644
> > --- a/configs/targets/m68k-softmmu.mak
> > +++ b/configs/targets/m68k-softmmu.mak
> > @@ -1,4 +1,4 @@
> >   TARGET_ARCH=3Dm68k
> >   TARGET_BIG_ENDIAN=3Dy
> > -TARGET_XML_FILES=3D cf-core.xml cf-fp.xml m68k-core.xml m68k-fp.xml
> > +TARGET_XML_FILES=3D cf-core.xml cf-fp.xml m68k-core.xml m68k-fp.xml m6=
8k-system.xml
> >   TARGET_LONG_BITS=3D32
> > diff --git a/gdbstub/gdb-xml/m68k-system.xml b/gdbstub/gdb-xml/m68k-sys=
tem.xml
> > new file mode 100644
> > index 000000000000..0a91be0edc00
> > --- /dev/null
> > +++ b/gdbstub/gdb-xml/m68k-system.xml
> > @@ -0,0 +1,32 @@
> > +<?xml version=3D"1.0"?>
> > +<!--
> > +  SPDX-License-Identifier: GPL-2.0-or-later
> > +-->
> > +<!DOCTYPE feature SYSTEM "gdb-target.dtd">
> > +<!-- System-register values are read-only; writes are ignored. -->
> > +<feature name=3D"org.qemu.gdb.m68k.system">
> > +  <reg name=3D"ssp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"usp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"isp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
>
> I think ssp, usp and isp can be type=3D"data_ptr"

Yes, let's treat them like "sp"

>
> > +  <reg name=3D"sfc" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dfc" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"urp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"srp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dttr0" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dttr1" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"ittr0" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"ittr1" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"mmusr" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +</feature>
> > diff --git a/target/m68k/cpu.c b/target/m68k/cpu.c
> > index 9b52ad5fc234..ad7303305848 100644
> > --- a/target/m68k/cpu.c
> > +++ b/target/m68k/cpu.c
> > @@ -25,7 +25,6 @@
> >   #include "disas/capstone.h"
> >   #ifndef CONFIG_USER_ONLY
> >   #include "migration/vmstate.h"
> > -#include "monitor/hmp.h"
> >   #endif
> >
> >   #include "cpu.h"
> > @@ -666,32 +665,11 @@ static const VMStateDescription vmstate_m68k_cpu =
=3D {
> >       },
> >   };
> >
> > -#ifdef CONFIG_HMP
> > -static const MonitorDef m68k_monitor_defs[] =3D {
> > -    { "ssp", offsetof(CPUM68KState, sp[0]) },
> > -    { "usp", offsetof(CPUM68KState, sp[1]) },
> > -    { "isp", offsetof(CPUM68KState, sp[2]) },
> > -    { "sfc", offsetof(CPUM68KState, sfc) },
> > -    { "dfc", offsetof(CPUM68KState, dfc) },
> > -    { "urp", offsetof(CPUM68KState, mmu.urp) },
> > -    { "srp", offsetof(CPUM68KState, mmu.srp) },
> > -    { "dttr0", offsetof(CPUM68KState, mmu.ttr[M68K_DTTR0]) },
> > -    { "dttr1", offsetof(CPUM68KState, mmu.ttr[M68K_DTTR1]) },
> > -    { "ittr0", offsetof(CPUM68KState, mmu.ttr[M68K_ITTR0]) },
> > -    { "ittr1", offsetof(CPUM68KState, mmu.ttr[M68K_ITTR1]) },
> > -    { "mmusr", offsetof(CPUM68KState, mmu.mmusr) },
> > -    { NULL },
> > -};
> > -#endif
> > -
> >   #include "hw/core/sysemu-cpu-ops.h"
> >
> >   static const struct SysemuCPUOps m68k_sysemu_ops =3D {
> >       .has_work =3D m68k_cpu_has_work,
> >       .get_phys_addr_debug =3D m68k_cpu_get_phys_addr_debug,
> > -#ifdef CONFIG_HMP
> > -    .monitor_defs =3D m68k_monitor_defs,
> > -#endif
> >   };
> >   #endif /* !CONFIG_USER_ONLY */
> >
> > diff --git a/target/m68k/helper.c b/target/m68k/helper.c
> > index 5f91d206f596..1a29eaaf37f6 100644
> > --- a/target/m68k/helper.c
> > +++ b/target/m68k/helper.c
> > @@ -123,6 +123,48 @@ static int m68k_fpu_gdb_set_reg(CPUState *cs, uint=
8_t *mem_buf, int n)
> >       return 0;
> >   }
> >
> > +#ifndef CONFIG_USER_ONLY
> > +static int m68k_gdb_read_system_register(CPUState *cs, GByteArray *buf=
, int n)
> > +{
> > +    CPUM68KState *env =3D cpu_env(cs);
> > +    static const int stacks[] =3D { M68K_SSP, M68K_USP, M68K_ISP };
> > +
> > +    if (n >=3D 0 && n < ARRAY_SIZE(stacks)) {
> > +        int sp =3D stacks[n];
> > +
> > +        return gdb_get_reg32(buf, env->sp[sp]);
> > +    }
>
> Why do we need stacks[]?
>
> Could it be:
>
> > +    switch (n) {
>
>         case 0: case 1: case 2:
>             return gdb_get_reg32(buf, env->sp[n]);

yes, thanks for the suggestion

>
> > +    case 3:
> > +        return gdb_get_reg32(buf, env->sfc);
> > +    case 4:
> > +        return gdb_get_reg32(buf, env->dfc);
> > +    case 5:
> > +        return gdb_get_reg32(buf, env->mmu.urp);
> > +    case 6:
> > +        return gdb_get_reg32(buf, env->mmu.srp);
> > +    case 7:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_DTTR0]);
> > +    case 8:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_DTTR1]);
> > +    case 9:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_ITTR0]);
> > +    case 10:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_ITTR1]);
> > +    case 11:
> > +        return gdb_get_reg32(buf, env->mmu.mmusr);
> > +    default:
> > +        return 0;
> > +    }
> > +}
> > +
> > +static int m68k_gdb_write_system_register(CPUState *cs, uint8_t *buf, =
int n)
> > +{
> > +    /* These registers are exposed for inspection only. Ignore writes.=
 */
> > +    return 4;
> > +}
> > +#endif
> > +
> >   void m68k_cpu_init_gdb(M68kCPU *cpu)
> >   {
> >       CPUState *cs =3D CPU(cpu);
> > @@ -135,7 +177,12 @@ void m68k_cpu_init_gdb(M68kCPU *cpu)
> >           gdb_register_coprocessor(cs, m68k_fpu_gdb_get_reg, m68k_fpu_g=
db_set_reg,
> >                                    gdb_find_static_feature("m68k-fp.xml=
"));
> >       }
> > -    /* TODO: Add [E]MAC registers.  */
> > +    /* TODO: Add [E]MAC registers. */
> > +#ifndef CONFIG_USER_ONLY
> > +    gdb_register_internal_coprocessor(cs, m68k_gdb_read_system_registe=
r,
> > +                                      m68k_gdb_write_system_register,
> > +                                      gdb_find_static_feature("m68k-sy=
stem.xml"));
> > +#endif
> >   }
> >
> >   void HELPER(cf_movec_to)(CPUM68KState *env, uint32_t reg, uint32_t va=
l)
> >
>
> Otherwise it looks good to me.
>
> Thanks,
> Laurent
>

