Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A56606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zxl9fnnm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe12Q-0008QR-AK; Wed, 16 Dec 2026 21:16:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xe12O-0008QB-F1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:16:08 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xe12M-0004kL-82
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:16:08 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c559930c761so38459166b.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797473764; cv=none;
 d=google.com; s=arc-20260327;
 b=a0aFuAAfnw1FfLPWVRk+9m11xTDMaf4prDX4sGFlvr/82qiTQ7JvKeKV0D59AcqsLb
 L162zPI9Ue8ykAC62+YuPFiSHK+rEjOeG7gj69Qs548i7rW/kvYTKG66SnywSS2JyK1i
 xdeJsDQ4J1/9ULifpcuGLw+NYKakiPaZV7QzRhnL5+6LudMJtg9CWmmZ2v7mtG0XkoXZ
 RKAi7cjUl8CC1+3KX0DdrwSMq11w5kDHUGsYtFdbkW0WwENACFUtlVsZwdX50GMj7LbV
 DG5y4xuM0Ll5GkGDSkA3LFZMpkbG10Mv3hpCkpzztjE40DBLqlbS6E+hxlGN2kdMEwLv
 cTVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=NY0S9+vENnxmgLaDcn7HNPfmSnIRuJd/9EMsxlwAcN4=;
 fh=kTGOT8kkYvLhoxXZA58bZpg2XUtdW+7C2z1EcG6R2DI=;
 b=PZcoFUAY4+I8x7fVEaFDZ0RUe1SFEIaFdkU+FhVnMaeMnB7ImEPiJNftu/DqKH2lhA
 BMuyKRyv8K12I186S8LGc3D+GWONLGkuTSBMNmjjweFzPbgLbSuAJpeZp1pGN66E7sgT
 fpGbCbR6yWy05GVzqFeG4IDJHQyG0w2wzznUKRE3DBL2odIBfRWh47AE/4nO+hL0vei9
 2dUhyUtfPSzQCoDuQJAlejwpDLHfqCFyaND7c+IKG2QXMFcBzbLv9aXOv7mNh14FWIsG
 ozB/rTQD1zPTIP3LESePtYmc91lNvunB9HtInz3YwjL1KmZIuezA7UDrHseGgsLZ1KJL
 ftuw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797473764; x=1798078564; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NY0S9+vENnxmgLaDcn7HNPfmSnIRuJd/9EMsxlwAcN4=;
 b=Zxl9fnnmH9O48v7ge2UkHXhjYGw9VME/+4X+UcqIiQk8r/Bj7/WhsTwdzQX6NpjonZ
 qtokRcsDGCgLP6tN3ocRWwlUHRZLlHRQbgr+ET2aoGRm+fUw/YQnaQPQ5Ze8aJnePVE/
 LSCFckhno11md4IPeJvOh/ZJVj8MDZ0aEZ53sZ8f2oMI3zRcx1r638cdAvSMWMRI1mop
 m8AEF/FkhZ8aLBKYF2ZJh4vEo6UZDdNbmBIprRV40fUKx6ikJdFSxvZ/KJ2wRLJUnqrj
 C2bg+OhLMAYxmQIwmEgiE6PaeLPZ8536pC5PPu9G1C1q8maN6mu6t1w/NlbrxZH4jcpy
 ryJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473764; x=1798078564;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NY0S9+vENnxmgLaDcn7HNPfmSnIRuJd/9EMsxlwAcN4=;
 b=r3dr4r9UhXWnV7dfOVe/b86HjKYW8OOS3i9iJ4wbD8MLz+q16S4ohTjdbP9XHlI0Vo
 2VCdPD57PhilTqh3vZBqJsRaZ8TXikDgtBzJxIZb5142gZ04g6hmnmEZNW/YX1EbQyfo
 C7Kj7FwpLgK9QL8jj3Lm1KPWneGBrj54+RvRxorkmb3uEGsIpSxByrlDiMvd36KjRlTS
 jkjCLoqh/394T+T+4GjilrBJvg7sJPn4RfOHeLSnjae9cPx6pNlkM9c6QSPkbh4p/ISP
 +CVQuzF6JsajRJsDGPlimqDN6SI5W2MKRVHgWS9hXiTP3o46l9d+71e97ItwZrFGyVz4
 iIHg==
X-Forwarded-Encrypted: i=1;
 AL+hErHvbehGKNw7UZn7yvw6IPx3+MY1fbSUG2fTyqjpNl7MeQYaKc2bNLxYOCsXN/17j1EINhQ3Mqrz8dJM@nongnu.org
X-Gm-Message-State: AB4q+uFdwRQFOIVihi5tq69726jnaw8SE9ZtUTUdZatIwpCvADNTDlVN
 fJkserXHSkiWrGHtd5A+K5dtZIsQNJEXMB6OUyKNInNMKHlW0AM1Yydg45zjiYk7O3Ht1D2H84z
 nrRq6ur+gGx3r+rutnL4ybg0RuDawS/w=
X-Gm-Gg: AZFdTZdWNJp6JL8fZeHv78QUU9JfKE1iJPLVOMUyLmtynzWBGiDtDQwBLm8jz9v3MDE
 quK5NfvvWDfC77U8s8iz2tuy6Ei7uWwZ4RLjUhhyGcoBjgYSECznJu1KIykvZPpdrYnYQhT+Ds9
 g8D4s7IgaOfgZ7HBjvbyPDFNMUHY6uO+xS4EhhHsD7PWuooCm6xswuiyWTPTZR2mn5weeecItha
 CHQqq2a4tVYkBatlx4v3DbbCxd4RQqnqJd0EC1cWa1+ZX1DNLPLQ+ZasstB5kvmOUyyWx/gWI3P
 xHG+/vYmkG8Dj0Hv9VgGJJbQTIbIsNUq0ZxXLexOxQve815Z53cs2nG852RHJKs4Ps9Iqn4Nt3Z
 JfkXHx5DxDoSAAnilzXku/lVqvYax+m2+obOvvoHryUcpFbA13UW5JXLE0g==
X-Received: by 2002:a17:907:3e20:b0:c55:8609:1d33 with SMTP id
 a640c23a62f3a-c56a35c6496mr20199666b.24.1797473764162; Wed, 16 Dec 2026
 18:16:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-50-berrange@redhat.com>
 <CAE2XoE_hMqOYE3uBZ6z140k+oLaf6bFA34yJUR3k+vft2ySsHA@mail.gmail.com>
 <3fa549ef-8d61-489c-99b1-b05659da1cd2@oss.qualcomm.com>
In-Reply-To: <3fa549ef-8d61-489c-99b1-b05659da1cd2@oss.qualcomm.com>
From: Yonggang Luo <luoyonggang@gmail.com>
Date: Thu, 17 Dec 2026 10:15:50 +0800
X-Gm-Features: Aa3M54qfK5UiV_0WJOdEDDqNsoO9KI9YbBhX90rC-_xoNDb7uCxFnhy95_4PKno
Message-ID: <CAE2XoE9pcansSjnNf7WmfoCAAd6A2mE2Szb8UnPWa1hOTZq8yA@mail.gmail.com>
Subject: Re: [PATCH v3 49/49] hw/virtio/virtio-mem: unconditionally expose
 'unplugged-inaccessible'
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=luoyonggang@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: luoyonggang@gmail.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

w

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Pierrick Bouvier
<pierrick.bouvier@oss.qualcomm.com> wrote:
>
> On 12/16/2026 10:05 AM, Yonggang Luo wrote:
> > On Wed, Dec 16, 2026 at 11:44=E2=80=AFPM Daniel P. Berrang=C3=A9 <berra=
nge@redhat.com> wrote:
> >>
> >> With the multi-target work, the goal is to move to a single
> >> unified QOM tree that applies universally across all targets.
> >> This complements the migration away from instance level
> >> properties to class level properties, which again aims to
> >> ensure a statically defined stable QOM object model for each
> >> class.
> >>
> >> This requires that properties are either unconditionally
> >> registered in the class, with invalid options rejected
> >> at runtime (for example, during realize()), or that distinct
> >> subclasses are used for specialized use cases that need a
> >> distinct impl for some targets.
> >>
> >> It is harmless to have the 'unplugged-inaccessible' property
> >> registered unconditionally so take the simple option.
> >>
> >> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> >> [DB: check virtio-mem legacy support on the machine instead
> >>      of using 'target_i386()']
> >> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> >> ---
> >>  hw/i386/x86.c                  |  2 ++
> >>  hw/virtio/virtio-mem.c         | 37 +++++++++++++++------------------=
-
> >>  include/hw/virtio/virtio-mem.h |  2 ++
> >>  3 files changed, 20 insertions(+), 21 deletions(-)
> >>
> >> diff --git a/hw/i386/x86.c b/hw/i386/x86.c
> >> index 5f842351daf..08d8fc3be47 100644
> >> --- a/hw/i386/x86.c
> >> +++ b/hw/i386/x86.c
> >> @@ -37,6 +37,7 @@
> >>  #include "hw/i386/topology.h"
> >>  #include "hw/core/nmi.h"
> >>  #include "kvm/kvm_i386.h"
> >> +#include "hw/virtio/virtio-mem.h"
> >>
> >>
> >>  void init_topo_info(X86CPUTopoInfo *topo_info,
> >> @@ -437,6 +438,7 @@ static const TypeInfo x86_machine_info =3D {
> >>      .class_init =3D x86_machine_class_init,
> >>      .interfaces =3D (const InterfaceInfo[]) {
> >>           { TYPE_NMI },
> >> +         { TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS },
> >
> > Do we ensure all x86 machines ensure this.
> >
> >>           { }
> >>      },
> >>  };
> >> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
> >> index b8780982ff1..55cf33e9b0e 100644
> >> --- a/hw/virtio/virtio-mem.c
> >> +++ b/hw/virtio/virtio-mem.c
> >> @@ -36,20 +36,10 @@
> >>
> >>  static const VMStateDescription vmstate_virtio_mem_device_early;
> >>
> >> -static bool virtio_mem_has_legacy_guests(void)
> >> +static bool machine_virtio_mem_supports_legacy_guests(void)
> >>  {
> >> -    /*
> >> -     * We only had legacy x86 guests that did not support
> >> -     * VIRTIO_MEM_F_UNPLUGGED_INACCESSIBLE. Other targets don't have
> >> -     * legacy guests.
> >> -     */
> >> -    switch (target_arch()) {
> >> -    case SYS_EMU_TARGET_I386:
> >> -    case SYS_EMU_TARGET_X86_64:
> >> -        return true;
> >> -    default:
> >> -        return false;
> >> -    }
> >> +    return object_dynamic_cast(OBJECT(current_machine),
> >> +                               TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS=
) !=3D NULL;
> >>  }
> >>
> >>  /*
> >> @@ -860,7 +850,7 @@ static void virtio_mem_device_realize(DeviceState =
*dev, Error **errp)
> >>      rb =3D vmem->memdev->mr.ram_block;
> >>      page_size =3D qemu_ram_pagesize(rb);
> >>
> >> -    if (virtio_mem_has_legacy_guests()) {
> >> +    if (machine_virtio_mem_supports_legacy_guests()) {
> >
> > Yeah, here is the right place to access the machine. Basically the
> > machine somewhat
> > means target, so I didn't see the advantage.
> >
>
> This removes dependency on target_info, by adding directly in QOM type
> system the information that a given machine supports this or not.
>
> Long term goal is to eliminate target_info from anything out of vcpu
> context.

Good looks fine, loadparm patches can be changed like this. Do the
checks in object instances.


Reviewed-by: Yonggang Luo <luoyonggang@gmail.com>


>
> >>          switch (vmem->unplugged_inaccessible) {
> >>          case ON_OFF_AUTO_AUTO:
> >>              if (virtio_mem_has_shared_zeropage(rb)) {
> >> @@ -880,7 +870,11 @@ static void virtio_mem_device_realize(DeviceState=
 *dev, Error **errp)
> >>              break;
> >>          }
> >>      } else {
> >> -        vmem->unplugged_inaccessible =3D ON_OFF_AUTO_ON;
> >> +        if (vmem->unplugged_inaccessible !=3D ON_OFF_AUTO_ON) {
> >> +            error_setg(errp, "'%s' must be 'on' for this machine",
> >> +                       VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP);
> >> +            return;
> >> +        }
> >>      }
> >>
> >>      if (vmem->dynamic_memslots &&
> >> @@ -1573,9 +1567,6 @@ static const Property virtio_mem_properties[] =
=3D {
> >>                       early_migration, true),
> >>      DEFINE_PROP_BOOL(VIRTIO_MEM_DYNAMIC_MEMSLOTS_PROP, VirtIOMEM,
> >>                       dynamic_memslots, false),
> >> -};
> >> -
> >> -static const Property virtio_mem_legacy_guests_properties[] =3D {
> >>      DEFINE_PROP_ON_OFF_AUTO(VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP, V=
irtIOMEM,
> >>                              unplugged_inaccessible, ON_OFF_AUTO_ON),
> >>  };
> >> @@ -1640,9 +1631,6 @@ static void virtio_mem_class_init(ObjectClass *k=
lass, const void *data)
> >>      RamDiscardSourceClass *rdsc =3D RAM_DISCARD_SOURCE_CLASS(klass);
> >>
> >>      device_class_set_props(dc, virtio_mem_properties);
> >> -    if (virtio_mem_has_legacy_guests()) {
> >> -        device_class_set_props(dc, virtio_mem_legacy_guests_propertie=
s);
> >> -    }
> >>      dc->vmsd =3D &vmstate_virtio_mem;
> >>
> >>      set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> >> @@ -1680,9 +1668,16 @@ static const TypeInfo virtio_mem_info =3D {
> >>      },
> >>  };
> >>
> >> +static const TypeInfo virtio_mem_supports_legacy_guests_info =3D {
> >> +    .parent =3D TYPE_INTERFACE,
> >> +    .name =3D TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS,
> >> +};
> >> +
> >> +
> >>  static void virtio_register_types(void)
> >>  {
> >>      type_register_static(&virtio_mem_info);
> >> +    type_register_static(&virtio_mem_supports_legacy_guests_info);
> >>  }
> >>
> >>  type_init(virtio_register_types)
> >> diff --git a/include/hw/virtio/virtio-mem.h b/include/hw/virtio/virtio=
-mem.h
> >> index 5d1d19c6bec..d0a9b1b457d 100644
> >> --- a/include/hw/virtio/virtio-mem.h
> >> +++ b/include/hw/virtio/virtio-mem.h
> >> @@ -29,6 +29,8 @@ OBJECT_DECLARE_TYPE(VirtIOMEM, VirtIOMEMClass,
> >>
> >>  OBJECT_DECLARE_SIMPLE_TYPE(VirtioMemSystemReset, VIRTIO_MEM_SYSTEM_RE=
SET)
> >>
> >> +#define TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS "virtio-mem-supports-l=
egacy-guests"
> >> +
> >>  #define VIRTIO_MEM_MEMDEV_PROP "memdev"
> >>  #define VIRTIO_MEM_NODE_PROP "node"
> >>  #define VIRTIO_MEM_SIZE_PROP "size"
> >> --
> >> 2.56.1
> >>
> >
> >
>


--
         =E6=AD=A4=E8=87=B4
=E7=A4=BC
=E7=BD=97=E5=8B=87=E5=88=9A
Yours
    sincerely,
Yonggang Luo

