Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787B2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaFbAQrr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtJs-0005h5-GC; Wed, 16 Dec 2026 13:01:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xdtJR-0004vD-Kd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:01:15 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xdtJP-0007D8-Mo
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:01:13 -0500
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6c9883dbd62so1471452a12.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:01:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444069; cv=none;
 d=google.com; s=arc-20260327;
 b=OnOSfwY8ggWCVHEM99kbsp3wzK99fQEmVxAEqks9THsMs9tyNL8NVcsCK9TC6N1sW2
 pCURbQdCAJMBov4dfU+DeyU9SZ3F/q03I2utsLdfKNzHrpKHIq0kNP1/gLuog+vpPBqf
 /Y8nEMPrgv5iaPg4x6glzpnz55+xARmJfUkg+OQQcULg7yk1noYoYPzJEp/ieNB9e/yy
 k+PNTRMtiQQ346oDASmW2VENxRRLmrJTcXuM559cwt2LZLOgpMTjwPooBXJ3s+TWzUNZ
 Q4zoLu5Bsr+GuG3/i077cjd8gcBu98MJl3joo7Vip7ML6pGmOAahFPEZSyzJqgtzu0jm
 EwiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=oIfckKyZX4HhKor3gBUHcnW0i0l54+xhKuGA1Uj0A6M=;
 fh=ZD7XTb2IL552RlSZEYIxsEpG8ZPDeqv5hUTassm9hj8=;
 b=gWWwEkhOBPifo13o7HLWcMf0WQ/gDCuoAa2VaUN/Hxdx38ycbDdDi8RulT/rtSzrJR
 CEkEqWtHbhCF/R4+dcy7bPL9vRKLDCvbO39fjRkocYOmUZAUPCfCWUU3wL3Wv35UPlWu
 8uab/b3z7caXlMdKYX/eDM2uWG2o+t48RwaKa+A3Zl3JNMWvRTYqoZpksLbkp7K5lxCR
 DTKo/4i1yfgZiFc4PvNjbwp4BYpipRmoszPbsOrLZZXhF6qX4v8j2wYMinsD0VYVikmh
 4jbAEkqDDCTfBPgypte6scZM1SAjLVxfxtQCqYuh1yYEUt8/eQEKtvKHI/AIt5h70ARR
 ZBeQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797444069; x=1798048869; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oIfckKyZX4HhKor3gBUHcnW0i0l54+xhKuGA1Uj0A6M=;
 b=FaFbAQrrUoHwGUaVTln0Sk1omLo3Y0qqvtkF3zsvzF41JDOty9ki92cdlGBu/qWgjl
 batQ7tn/R9qQdkcAvfeB/OqEvwpnJRpGwJDNbD9kTBLlE8J+PLDe+NrYMU7/Ml8Jv7Vb
 soUxA3m2umaoQO+W9c3TjvDDENLzD4QjZE5FzJh5BkoasJ6RtkVTA23UhlHMKlRyCqJ2
 g9HKmogSire/U2GyqbTDB5zaHVE/Nv4WdWze81s5OGnB0Fi/FE6nKdLzyO/ygrrxd8rE
 KiSdbHmCYru9CyWrmMWhQpLwgW71gWop8fEzckY2HPSL9zkKxNRda+btiFOwJ9tSXAjD
 p4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444069; x=1798048869;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oIfckKyZX4HhKor3gBUHcnW0i0l54+xhKuGA1Uj0A6M=;
 b=NPBfeEhf+9EJ1CNSe51T7fifER3XkyUMMX+p0n8XXuVII9hwt/o2MnEl9fXBtM6cmx
 qIH9IrjrAzqzIjIMpCzRVaIZqcH8pLHZoPQMo3tPsJhS/k6Z0asg3ufD84fEmjh7MMZZ
 UMO2EZ7vWnutclje0oMm2Pgv9pHog6auyEkL/BKDwHNDGfN10NTbzYWrHEv1e91KvlgM
 BxmxQvWyIsk3nSHo1Ro8ysky5ZF9ybdnpYfCXGjzVOSP4/meOEJ7kl6cgQPTkFpTIynQ
 Q1HfV0KI1WtYEu8oeXvN7aXDEbd7yxrra1G9bkZIIrmX+z7OlyUZk4uPdGQ2haV0B5As
 CKIA==
X-Gm-Message-State: AB4q+uHaBGkFr7Ykwe1yaa3xHCRm8A1Sg3I1Vu9VUDqcFBzo1lRQNbua
 SjQiPaIHGekAatwHIigm3JOK+dF5rBxulERe24iVNm8FMh0WJXHkdU5fYKDwfktma15bQZL7dIw
 V1nyw4zY4D+8kfZPHyP39cb25361z4PA=
X-Gm-Gg: AZFdTZeGG83mqgZ1WbeaL3UB+u0pwZRl8E50euFRQM/dIYZ5zjelqcwI9aXm5XQYJzo
 cMpetL/Ambzj2yJqtoWCbokwk+iHhF6EidlXPtaazHGMmgQfE7JNgd1xzK/7YJC0gd0AT0BfoM1
 4Rcfh/C6YskvWIbcoUFFTh6MvWNA5fL4GE23c9J4gtjxfvhEQR2pzg+CEvIZ1PdIVdWOb2Ds+cy
 hH1aHYk26COpjZK0HsOaSGCRR/+q8ZBuxvNlhFE1lcPDNGlu2m5931pB+dvxEYSzGkG+WMugECx
 H314SRB7SlqkzXUFH6mxS/4OPgqGGaRHgzuHO/7sOnRN39t3rnmIaRBFCSHCHED544/IXe25816
 tINh0Z+4CVTLlgq78iay+Ec81So+DP3oQENkYhh6yJGwH6C+kB3MFCYpPQA==
X-Received: by 2002:a05:6402:ce48:20b0:6c7:3fa0:80f7 with SMTP id
 4fb4d7f45d1cf-6c932f315f3mr1950787a12.37.1797444068196; Wed, 16 Dec 2026
 10:01:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-48-berrange@redhat.com>
In-Reply-To: <20261216154249.1633998-48-berrange@redhat.com>
From: Yonggang Luo <luoyonggang@gmail.com>
Date: Thu, 17 Dec 2026 02:00:54 +0800
X-Gm-Features: Aa3M54pnc7hM-YKJI1TODan1c1RPIoC2NsMI-qeSr5kdnnz8BsYRAmcNRbZE2Qg
Message-ID: <CAE2XoE-y-CHkbDsdOs_SKpma8iT8MFcnh80T8OX6CT5mEUyHwg@mail.gmail.com>
Subject: Re: [PATCH v3 47/49] hw/pci: unconditionally expose the 'loadparm'
 property
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=luoyonggang@gmail.com; helo=mail-ed1-x52c.google.com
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
> From: Yonggang Luo <luoyonggang@gmail.com>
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
> It is harmless to have the 'loadparm' property registered
> unconditionally so take the simple option.
>
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> [DB: check load param support on the machine instead
>      of using 'target_s390x()']
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  hw/pci/pci.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
>
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 57072590b11..800c40ba2b9 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -54,6 +54,7 @@
>  #include "qemu/cutils.h"
>  #include "pci-internal.h"
>  #include "qapi/qapi-builtin-type-infos.h"
> +#include "hw/s390x/load-parm.h"
>
>  #include "hw/xen/xen.h"
>  #include "hw/i386/kvm/xen_evtchn.h"
> @@ -2893,6 +2894,11 @@ static void pci_qdev_property_set_loadparm(Object =
*obj, const char *value,
>  {
>      void *lp_str;
>
> +    if (!machine_supports_load_parm()) {
> +        error_setg(errp, "'loadparm' is not supported on this machine ty=
pe");
> +        return;
> +    }

this seems I am try to avoid before=EF=BC=9F avoid acesses machine as it wi=
ll
not present here, as we are trying to defer the target selection with
machine selection, if machine is selected, then the target is decided,
so we circle back. My way(patch) is tested along with the defer select
target with selection of machine.


> +
>      if (object_property_get_int(obj, "bootindex", NULL) < 0) {
>          error_setg(errp, "'loadparm' is only valid for boot devices");
>          return;
> @@ -2910,14 +2916,11 @@ void pci_qdev_property_add_specifics(DeviceClass =
*dc)
>  {
>      ObjectClass *oc =3D OBJECT_CLASS(dc);
>
> -    /* The loadparm property is only supported on s390x */
> -    if (target_s390x()) {
> -        object_class_property_add_str(oc, "loadparm",
> -                                      pci_qdev_property_get_loadparm,
> -                                      pci_qdev_property_set_loadparm);
> -        object_class_property_set_description(oc, "loadparm",
> -                                              "load parameter (s390x onl=
y)");
> -    }
> +    object_class_property_add_str(oc, "loadparm",
> +                                  pci_qdev_property_get_loadparm,
> +                                  pci_qdev_property_set_loadparm);
> +    object_class_property_set_description(oc, "loadparm",
> +                                          "load parameter (s390x only)")=
;
>  }
>
>  MemoryRegion *pci_address_space(PCIDevice *dev)
> --
> 2.56.1
>


--
         =E6=AD=A4=E8=87=B4
=E7=A4=BC
=E7=BD=97=E5=8B=87=E5=88=9A
Yours
    sincerely,
Yonggang Luo

