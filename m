Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6667606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoSgQhNL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8Bq-0002Rq-FC; Mon, 14 Dec 2026 10:42:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xd8Be-0002Qc-6q
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:42:07 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xd8Bc-0002jx-IW
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:42:01 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1e8so3771451a12.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262917; cv=none;
 d=google.com; s=arc-20260327;
 b=GJS6yvn6ocyuQ+wz6h1yF4TwnkBFgdpv3MRwC1YAum+cbabyELDHMw4BtLTi2LI5Ho
 /TpyzY1tQJKZ9GII1padWfJmisnXuDXkh+bgVafB/kBPUgzSi4E9beo3TYK+NbprLVmn
 I6oYrDMdE6enwSjdTuTmm9ujbOO+UUmV03dlssGFIcNR5cbO7nOhFv22exdfRCLKkeYI
 WK4508lW9+vsvRXIX8b2XsSdLQn6QJhsJr9hkPrwNI3Gm+dG017tOOU9dmJzudOdHPjm
 5Hruj7I/27d6i6bB1zAA+HVo8zai+2XLYgFpW5BKKo4FItqwFmukolx8yCwPq1IOHvqt
 9lmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=kJxfqmJbTle0jH5a4eCuukdooiYq4Kivw0koyp08jd0=;
 fh=ZD7XTb2IL552RlSZEYIxsEpG8ZPDeqv5hUTassm9hj8=;
 b=gZllRP3o8RtOJa2oVoNCOwygMj3S/TE1HspiEKhz1PMOsbg9g3t/oBHiK8xht6tp1J
 xVcenZe7UUy5bsMD2yVjwS2df4+4aoyC1AyyugVrH3CxiGklQ9kLvNwpq+0a8qINWcil
 gr+ojHRm/X8rLn0AOQ/vpKOpPY0d4iXP4igM/TbLy5ByOHywJ/zTYqdAWp8SI++aJln/
 MSgiVp4nBYK93DBg9vCTvAGZfFFcOUuUu7Z1ejQNfnfZfx/+yMkvrPo02u4mUm/jJtks
 hcN3h2PODcjwMicGBz93y40rMJgoC4TscTue2BlXZjEY87UkpUltBCXWq9yf13J5xO0e
 A6DQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797262917; x=1797867717; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kJxfqmJbTle0jH5a4eCuukdooiYq4Kivw0koyp08jd0=;
 b=SoSgQhNLBvyasVYuwgWq+QhdOgza7kcAh6d4jlc7I159Ajz9Nn4G+ZcFhYJsc2ogU8
 JpGDHU1ZoAjH+Lt7kQcFh7i8BVFosyn3wwLlanZPo6GqwXPe/PX3RTr3XTBS7ozaLHi1
 EXAxs7vf5Xib9rikwFiCKiPPLRSh71qFcBvcUBXlZShLIy1l59Pshae9uGtaiaY48TY4
 4oafBloXAP19p6l5jknq9H2uSLXhgvke+9K8oDnYR2DaBIKFreDhiFpbnYZ+ET+DyNhB
 /lEsoVuPCG+dKp4XB9uJqV1SUKJdx6cShVy0dPIBwbSg+NXINfmno/YfWf8EakSvfKJL
 r0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262917; x=1797867717;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kJxfqmJbTle0jH5a4eCuukdooiYq4Kivw0koyp08jd0=;
 b=MY41B3c7YUB3PSMFcnXqawwGrG5W8iVJzbDZSEk05j3d8VaRcxyW1qbLZNPtJDC+Fb
 jb0lCE3YYTQEvzoPzhKlpGJdmvwZ+T5HAkcIpmQhKvz8AGiDA7DeTZ6CdUAZzQR/h3IM
 linDnhEtLmO85wlIsDtA2nug+J2zVg8ZXZ4SF8AMTSF991kXFBoFwsbMV7MhxqqIFAJG
 JLW1DLYEWmgLlywqKY80+5kC+/Y4N4GFkTJm30EbvutjZB0Uwgt2nEmEz1p05ErP/2Wu
 yeMIGa/a1vpBT1JI+gOgHyukVaKlv08LkhPr4Cjnc+ZQEop67RuZY5fnvQxzWbs/7Wbn
 rWkg==
X-Gm-Message-State: AB4q+uHeJZOvZusNcPNhFj2YZPIyXIerINOHvvUKoF6aXqo2e7/1qk2c
 OYYEDjAwQLY58D0zmGYTP+Nn1sXgyJqK/GeOopp9rruhj83KgE5etiM4o8/XRjUZFsLSDZYZ3BO
 v/IbuqzBM8BnyuV0FNYEQlJg5V5kaOKGuMOgha7o=
X-Gm-Gg: AZFdTZffusoaluSVKrM7qZBy6xwhuptMAJnwGHaji4thA0qit45QRiH5rbdeEO+2SRf
 +FYmYWFxtTMFKE+03wz6ExljQKPMRBbz5PzPYR0an5+MPY28cdiVn5M+sL61arhNOsPAyEy/0de
 CYqVW44xHJPakzuqVsdiBVT0Pd/3QWLztaymC0ZJ/d5raU8H51uPHRDPEMnXfU9sjSty19Qf7p1
 T4k96icXWdfGLNkO2qYwLSy/Dnx1/jrkhOS2jXfW5CSIGlbxrZ6U1xWrAvYvNTwNViflfm9lQ5+
 srz4yrkWtU55m0TH6WHsAbXO7ndQMvF9en9nFfaF+9FXzfbGUoMA0nBo8ZujxdNGGu8QahxiXJc
 h/yNKEAyvTXr9Xotxi7eFBO/eGwvP2Kgb2ZWLHtdz2UCnAyHUCnHhIeGSiQ==
X-Received: by 2002:a05:6402:5510:b0:6ba:6ec7:abed with SMTP id
 4fb4d7f45d1cf-6c3c6882249mr3575992a12.27.1797262917442; Mon, 14 Dec 2026
 07:41:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-40-berrange@redhat.com>
In-Reply-To: <20261211124026.1712681-40-berrange@redhat.com>
From: Yonggang Luo <luoyonggang@gmail.com>
Date: Mon, 14 Dec 2026 23:41:43 +0800
X-Gm-Features: Aa3M54p-mbx0E4XzwCumErfoYWNlYA4HtOYDi85AlbkJnaY2Kg83dFwFKtydM3A
Message-ID: <CAE2XoE_W5Nk-aJNuRpFawJNWLSMd4Rk+ww_qt9x1xeKpjhy9Zg@mail.gmail.com>
Subject: Re: [PATCH v2 39/48] hw/or1k: declare or1k machine target
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=luoyonggang@gmail.com; helo=mail-ed1-x534.google.com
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

On Fri, Dec 11, 2026 at 8:41=E2=80=AFPM Daniel P. Berrang=C3=A9 <berrange@r=
edhat.com> wrote:
>
> This prevents creation of or1k machines unless the current selected
> target is or1k and enables removal of the 'is_available' callback.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  hw/or1k/virt.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/hw/or1k/virt.c b/hw/or1k/virt.c
> index 579acdedfa6..1113aa26dbd 100644
> --- a/hw/or1k/virt.c
> +++ b/hw/or1k/virt.c
> @@ -29,6 +29,7 @@
>  #include "system/qtest.h"
>  #include "system/reset.h"
>  #include "qom/object_interfaces.h"
> +#include "qemu/base-arch-defs.h"
>
>  #include <libfdt.h>
>
> @@ -548,11 +549,13 @@ static void openrisc_virt_machine_init(ObjectClass =
*oc, const void *data)
>  {
>      MachineClass *mc =3D MACHINE_CLASS(oc);
>      AliasedClass *alc =3D ALIASED_CLASS(oc);
> +    TargetSpecificClass *tsc =3D TARGET_SPECIFIC_CLASS(oc);
>      static const char *const aliases[] =3D {
>          MACHINE_TYPE_NAME("virt"), NULL,
>      };
>
>      alc->aliases =3D aliases;
> +    tsc->targets =3D QEMU_ARCH(OR1K);


Maybe this is worth a helper function such as
machine_set_targets(ObjectClass *oc, uint64_t targets);
As we would have many uses of it. And with this function we can
restrict TargetSpecificClass for machines only?


>      mc->desc =3D "or1k virtual machine";
>      mc->init =3D openrisc_virt_init;
>      mc->max_cpus =3D VIRT_CPUS_MAX;
> @@ -565,7 +568,6 @@ static const TypeInfo or1ksim_machine_typeinfo =3D {
>      .parent     =3D TYPE_MACHINE,
>      .class_init =3D openrisc_virt_machine_init,
>      .instance_size =3D sizeof(OR1KVirtState),
> -    .is_available =3D target_or1k,
>  };
>
>  static void or1ksim_machine_init_register_types(void)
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

