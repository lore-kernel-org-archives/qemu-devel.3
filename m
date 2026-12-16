Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B16606A331
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XasPfMmc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtNp-0008G5-9g; Wed, 16 Dec 2026 13:05:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xdtNl-0008Fk-JT
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:05:42 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xdtNj-0003qk-CP
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:05:41 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso333865666b.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:05:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444337; cv=none;
 d=google.com; s=arc-20260327;
 b=d8H3kw+gDKC7dcJUAQvS4yRl0CoqUXvD3GuU+3Si1ZHqqs7C2q8nnYtI+h3VG6NPWI
 fvkPM2vqs3WFDSG/60vvmdOCbdX+Y0ZDQY/jk4YG0sUN+NlMvuEfmwBd1fOeFeN6r0LI
 B7nPVKMiRTx5NhyFnfULRCHw2onD/LRzYCfBBV2W8gcqH75zRDOYUm0udP9xi8WD2EyT
 13QULrxFkjQxo3r5gWvD+X45DBlAYTc/VqBemtvz5DcFe3nqAtUN6YmnXtF0ZXTxTb9q
 KpCoZ0ClUGAfE5gC9M+rD/faZXunC0nYooSiTKIyi7SHiuwo4umyCETa70PeJhdN6lC2
 0udQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=aNrg3CfjrxvZmtMmGTOyghyt4jB0j4WjCrK+4zpX7mA=;
 fh=ZD7XTb2IL552RlSZEYIxsEpG8ZPDeqv5hUTassm9hj8=;
 b=TJRWsKAkMvkBdcSkFWtrCU1tgJb8tKOHTQpzp+dikjnh2AAsPMCrgft1lfqtIXqqkz
 jLTgbbIc0T+zK5zDX0miH1CUKxFB8/f0hBHYScFbTz6gtglhg/u6fLnyd2XSENIuzPma
 5aiEWwWrQyBO2YQ6sWuEcj0LFT+Wb/dXYxKYm/Ie79o4ope/kKJnKO5JnY0Yub7nCwwu
 nkXRlmy/UhtyciM8jfrhbnw6ZtcWDX9XwU9l+V7ezcgccDcII1SIWjS0PKRdLg/2Th5z
 yGS462Akrfz0Zsd+SGhaAnrkdnRL24qotzD1jc9znZjf9641S2DAXn8Yx733iAPMSUJf
 e/Vw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797444337; x=1798049137; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aNrg3CfjrxvZmtMmGTOyghyt4jB0j4WjCrK+4zpX7mA=;
 b=XasPfMmcbpu1S6oNeEleyK5xhUKQvHmf7oPhHdGLWIH5M26/SCJo19qDJflq4dIGa3
 nQAvetodkXK2nMqu9jvwyu7h+j8lvEkdvU7zS5g26nosiaEgIZAtCP9AjpU9s1x4UodV
 DbcM+68ZHuX4avD0sI5SUrEhYj1tgEx25YHAxYSZ1tIaEY4kE6nUeJ4j73sW/zZvl9MM
 ZqxhTOQYrOuab4zZmlB4xYMmqc044B4pJ3FgH5sBE0CzSsE9FeuAKTP9hr55mG65kS8G
 HYpd7Xf6qBsNGso+obHPMkVX09kInuwwIfknkfmwzAEk54XHCjLrqeKPwUpbaT/lkN2K
 TudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444337; x=1798049137;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aNrg3CfjrxvZmtMmGTOyghyt4jB0j4WjCrK+4zpX7mA=;
 b=RB7VijlXQg4KTR4/CV5DbrauFE/uOF8+0cpT8VfSQq5Qcy15V9pgQ+ct4YN/HFymzM
 dy+l9mtdjx585ivcX6RsayCj5hpzgIm2a/REldr5je5O31jnVSDUM6R4dSggKWyQX1RZ
 TAh29CeBX8XfQIbe4iJ08V/1pHmNmUNeyh1Zyuee6EB6Br0CZwfwsaIDjPhjcdVTp+3Q
 xKKc5nRx8qa+Keh+TPkczib54D+MlrPUwIM2AHG9KozDdFveB1UQRNwah90Scm7o4oDs
 q8fEHUmyYltVLyfQtFDptg5sDhDeW/GuY5YqVIaQmSRFqWGksQecG7NDlvLrD9PeIR83
 jK3A==
X-Gm-Message-State: AB4q+uGAm49UfyxLmqhASB4o8tQssviuGL/T9t1+y0yPJXPlrlCudInR
 IPj7RMvgSTHn7PzE2zXPXJ1JXF8cWL5/oMNYo6SdroJFsB50S0BYiqHVy57ECbbTHRvzvbugwSZ
 O26y4eij2/3JZv7u2QAajTuiBcRdmNQ8=
X-Gm-Gg: AZFdTZdhy89tj36lT3GDGLSXfV6LaQu50sSlVz4GgRRroeQlgY9v4PmYHBiG2O/JBqV
 l8yO0b0qEgB2qGV4S4yoQ5/vVlmA1d6MjBfU1k077yaUwgHlhXJgho5ahAE/tI8HrxiPP+PhPPJ
 K8CVFuweASNVjog9TpG7mZdguHr20krGB3WBQKlOCSP3l91w6KI4JNUsg7VemiOlvcHCUE3bzBg
 tKr/uNsvXZUnflaQv4XN5dkzPl+5tatMRBah6AJJikUMM06VC5m9DmVrYoQAAI2Rlt7Z6f2bq86
 dmE1npRE9YpGF2sxJbWn/kvRN6LF2gi4/eYTkCFxNFnUSNGtl5AHVCJ3k+r9a+6YvEwZDN9hOkY
 eByltvXHNBKehWvBLRShTkto32gV3XCvZeuuo33UsXXWqwEL+lRVxkbzWUw==
X-Received: by 2002:a17:907:1611:b0:c56:9465:ea0d with SMTP id
 a640c23a62f3a-c569465eac8mr35263066b.4.1797444336707; Wed, 16 Dec 2026
 10:05:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-50-berrange@redhat.com>
In-Reply-To: <20261216154249.1633998-50-berrange@redhat.com>
From: Yonggang Luo <luoyonggang@gmail.com>
Date: Thu, 17 Dec 2026 02:05:22 +0800
X-Gm-Features: Aa3M54p4JOWTTVeFFl_jx0rFrr8PvE0widFtbXfx0-NK9nReizuq-iuZO9Lc4EY
Message-ID: <CAE2XoE_hMqOYE3uBZ6z140k+oLaf6bFA34yJUR3k+vft2ySsHA@mail.gmail.com>
Subject: Re: [PATCH v3 49/49] hw/virtio/virtio-mem: unconditionally expose
 'unplugged-inaccessible'
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=luoyonggang@gmail.com; helo=mail-ej1-x62b.google.com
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

On Wed, Dec 16, 2026 at 11:44=E2=80=AFPM Daniel P. Berrang=C3=A9 <berrange@=
redhat.com> wrote:
>
> With the multi-target work, the goal is to move to a single
> unified QOM tree that applies universally across all targets.
> This complements the migration away from instance level
> properties to class level properties, which again aims to
> ensure a statically defined stable QOM object model for each
> class.
>
> This requires that properties are either unconditionally
> registered in the class, with invalid options rejected
> at runtime (for example, during realize()), or that distinct
> subclasses are used for specialized use cases that need a
> distinct impl for some targets.
>
> It is harmless to have the 'unplugged-inaccessible' property
> registered unconditionally so take the simple option.
>
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> [DB: check virtio-mem legacy support on the machine instead
>      of using 'target_i386()']
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  hw/i386/x86.c                  |  2 ++
>  hw/virtio/virtio-mem.c         | 37 +++++++++++++++-------------------
>  include/hw/virtio/virtio-mem.h |  2 ++
>  3 files changed, 20 insertions(+), 21 deletions(-)
>
> diff --git a/hw/i386/x86.c b/hw/i386/x86.c
> index 5f842351daf..08d8fc3be47 100644
> --- a/hw/i386/x86.c
> +++ b/hw/i386/x86.c
> @@ -37,6 +37,7 @@
>  #include "hw/i386/topology.h"
>  #include "hw/core/nmi.h"
>  #include "kvm/kvm_i386.h"
> +#include "hw/virtio/virtio-mem.h"
>
>
>  void init_topo_info(X86CPUTopoInfo *topo_info,
> @@ -437,6 +438,7 @@ static const TypeInfo x86_machine_info =3D {
>      .class_init =3D x86_machine_class_init,
>      .interfaces =3D (const InterfaceInfo[]) {
>           { TYPE_NMI },
> +         { TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS },

Do we ensure all x86 machines ensure this.

>           { }
>      },
>  };
> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
> index b8780982ff1..55cf33e9b0e 100644
> --- a/hw/virtio/virtio-mem.c
> +++ b/hw/virtio/virtio-mem.c
> @@ -36,20 +36,10 @@
>
>  static const VMStateDescription vmstate_virtio_mem_device_early;
>
> -static bool virtio_mem_has_legacy_guests(void)
> +static bool machine_virtio_mem_supports_legacy_guests(void)
>  {
> -    /*
> -     * We only had legacy x86 guests that did not support
> -     * VIRTIO_MEM_F_UNPLUGGED_INACCESSIBLE. Other targets don't have
> -     * legacy guests.
> -     */
> -    switch (target_arch()) {
> -    case SYS_EMU_TARGET_I386:
> -    case SYS_EMU_TARGET_X86_64:
> -        return true;
> -    default:
> -        return false;
> -    }
> +    return object_dynamic_cast(OBJECT(current_machine),
> +                               TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS) !=
=3D NULL;
>  }
>
>  /*
> @@ -860,7 +850,7 @@ static void virtio_mem_device_realize(DeviceState *de=
v, Error **errp)
>      rb =3D vmem->memdev->mr.ram_block;
>      page_size =3D qemu_ram_pagesize(rb);
>
> -    if (virtio_mem_has_legacy_guests()) {
> +    if (machine_virtio_mem_supports_legacy_guests()) {

Yeah, here is the right place to access the machine. Basically the
machine somewhat
means target, so I didn't see the advantage.

>          switch (vmem->unplugged_inaccessible) {
>          case ON_OFF_AUTO_AUTO:
>              if (virtio_mem_has_shared_zeropage(rb)) {
> @@ -880,7 +870,11 @@ static void virtio_mem_device_realize(DeviceState *d=
ev, Error **errp)
>              break;
>          }
>      } else {
> -        vmem->unplugged_inaccessible =3D ON_OFF_AUTO_ON;
> +        if (vmem->unplugged_inaccessible !=3D ON_OFF_AUTO_ON) {
> +            error_setg(errp, "'%s' must be 'on' for this machine",
> +                       VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP);
> +            return;
> +        }
>      }
>
>      if (vmem->dynamic_memslots &&
> @@ -1573,9 +1567,6 @@ static const Property virtio_mem_properties[] =3D {
>                       early_migration, true),
>      DEFINE_PROP_BOOL(VIRTIO_MEM_DYNAMIC_MEMSLOTS_PROP, VirtIOMEM,
>                       dynamic_memslots, false),
> -};
> -
> -static const Property virtio_mem_legacy_guests_properties[] =3D {
>      DEFINE_PROP_ON_OFF_AUTO(VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP, Virt=
IOMEM,
>                              unplugged_inaccessible, ON_OFF_AUTO_ON),
>  };
> @@ -1640,9 +1631,6 @@ static void virtio_mem_class_init(ObjectClass *klas=
s, const void *data)
>      RamDiscardSourceClass *rdsc =3D RAM_DISCARD_SOURCE_CLASS(klass);
>
>      device_class_set_props(dc, virtio_mem_properties);
> -    if (virtio_mem_has_legacy_guests()) {
> -        device_class_set_props(dc, virtio_mem_legacy_guests_properties);
> -    }
>      dc->vmsd =3D &vmstate_virtio_mem;
>
>      set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> @@ -1680,9 +1668,16 @@ static const TypeInfo virtio_mem_info =3D {
>      },
>  };
>
> +static const TypeInfo virtio_mem_supports_legacy_guests_info =3D {
> +    .parent =3D TYPE_INTERFACE,
> +    .name =3D TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS,
> +};
> +
> +
>  static void virtio_register_types(void)
>  {
>      type_register_static(&virtio_mem_info);
> +    type_register_static(&virtio_mem_supports_legacy_guests_info);
>  }
>
>  type_init(virtio_register_types)
> diff --git a/include/hw/virtio/virtio-mem.h b/include/hw/virtio/virtio-me=
m.h
> index 5d1d19c6bec..d0a9b1b457d 100644
> --- a/include/hw/virtio/virtio-mem.h
> +++ b/include/hw/virtio/virtio-mem.h
> @@ -29,6 +29,8 @@ OBJECT_DECLARE_TYPE(VirtIOMEM, VirtIOMEMClass,
>
>  OBJECT_DECLARE_SIMPLE_TYPE(VirtioMemSystemReset, VIRTIO_MEM_SYSTEM_RESET=
)
>
> +#define TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS "virtio-mem-supports-lega=
cy-guests"
> +
>  #define VIRTIO_MEM_MEMDEV_PROP "memdev"
>  #define VIRTIO_MEM_NODE_PROP "node"
>  #define VIRTIO_MEM_SIZE_PROP "size"
> --
> 2.56.1
>


--=20
         =E6=AD=A4=E8=87=B4
=E7=A4=BC
=E7=BD=97=E5=8B=87=E5=88=9A
Yours
    sincerely,
Yonggang Luo

