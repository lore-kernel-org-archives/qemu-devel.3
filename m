Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4172F606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FghUYbtT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd5Vj-0001pK-Aq; Mon, 14 Dec 2026 07:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xd5VC-0001b9-0X
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:50:10 -0500
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luoyonggang@gmail.com>)
 id 1xd5V8-0007E8-Nd
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:50:01 -0500
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6c413d329e7so2102311a12.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 04:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252593; cv=none;
 d=google.com; s=arc-20260327;
 b=nh9OhVIWhBBi8d9zBStk+xhvZID5e1i/gHYznKL0dqVMGpso6yJ5dFHUa98vLrQ05D
 TUPWPj3g15dGHUnFU0s80+h8a6zyayi65NMS+PhwQs9jGp50EckfuMwVyEw9mAb/GxZY
 DNTKvjkJ/yeoHuL3s9SrbuQekzeiJoET8KWU9dc23Cb/6v+FIjt8GA8G0js5aZTLptwO
 AYFbF6dKTN1v+PlY0iaxqjHEOTmV9jXlI/JkLznEmZ+vV5xc3uYj9LNE71S9KollWzjy
 cJBakYNEmVTZ+JZ4z+sLLO1LfZ8g7MLGAf/H14coCRVMzvkguwoPhybiZ7LmX2qK0ruk
 /T0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=Ldy/vJFYX9slhdGnFffkECEAgtRr/8NhW4ivSPWPEx8=;
 fh=WdM6FEocHutvcVg1ksRZJ7QNSYudLwqmAzhfAdRVCN0=;
 b=rDe6KOUlNmBbgVAkI8wZreYoFX52aB+wNXLt2IXYrzRu5wCfWuW97506KB7dkAYYma
 +ujm9Op8wqACsJiW9Q2v0uBMuD3umvexVb+aYMiy0minnCsiOVREsffnbfbpXpxV0ale
 z9WFT+yndLAzR8h1tm9kEt2+qYJvj3a8Mn3LHkOtfeobBW4Qbv/CJb/MRJH3EOerarrU
 a+vKdsquBy8CTbydx6WEGGX2p3P9ReZB4gmWsJ7tMpEURKy0GWF0o+iKrhvLj1Cq+UxB
 snKjTQFkvNasa5lJdsWpRYbX1L3CbW7jjcGFjeF3ATOTHja5okJts4w31rnbMdAKYc0w
 k9cg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797252593; x=1797857393; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ldy/vJFYX9slhdGnFffkECEAgtRr/8NhW4ivSPWPEx8=;
 b=FghUYbtTuuXk4NS6nXu0U6URixaH9TfJ5nPmPpwsKR2V21H9gM/SK8cIRWkpboWxcn
 rkrLr0Iv4vzAaMswgdfZaCoDBzCFI4AVVmNZpGRWXXQk0OtTOIBy/HvTRhXmjPKkG4Lg
 8AKs7xI0evV+IOplaF+WnKLPbzCmsabCWCNXExmKp+jDOP8Ygs5+xzgdz5fr8bblBAuM
 k4hakqsme7rRK9kZUlR6iDFGRIclvy5lNmFUJ/A0tPTuEjcR4IgRo/14Lgu+T5XOXUfO
 0ovXcE8HaYECqsD1ZNFre2+RtNz5s5eTzig5ME8pJ3Ow3u4KPYClBtxgTVEFYsLBzLjX
 Tb9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797252593; x=1797857393;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ldy/vJFYX9slhdGnFffkECEAgtRr/8NhW4ivSPWPEx8=;
 b=lKw7EbSNGSwZqYop1/WBp/WmEmPiWZivb4ZT211GPZqA914VIWO+WFC1mwXq3MaL8A
 cRms8bURHPrQTglU2ViX86HYApfdqVyRddQb+/oY877zR3kBxwA/9CBHO6thDxCrHIRU
 sXOQoNojAJUoQSaVXUkLAlm8g43NiTnVNNygJ5P6hSx4fMNT5hWP3hTMfnHUaNQTM8aK
 AUtOtWmh4eow4E9eozHvDjtrFjvM6ut7fFhiAoWyAdGM59mxxrqgtlXuy3EER50vkeug
 iKlBjI1GlAYUpETPqnI7qFRcmNalEyRwkwjcfFa89DGh8uMtGCJnc7ud/oN6bEWJDWKG
 IsKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHr/Enq+byRHD8vT8IDqytDH1a8m8nkEBtzQtZTzV4FFBVJCcZOHK4Lel2ElVSL/tiy9nwpSZyuunVt@nongnu.org
X-Gm-Message-State: AB4q+uGg9EYE7HY9Mrx2JY783xI31UoWoNJsIUG8znEidHzsKBgYCt2q
 k1p3maPgEYTXuz8oS8TKd+R4/J+Zdqe+O/014Q87TFXl5sz3PA0vYNZggnLq/fn+0nJVX4vC0bt
 EbgotEHJfqSgQKHEr75M+rj9bgv9PlAo=
X-Gm-Gg: AZFdTZcfNiHfNSt/GuObGCc2BwkDuaBesm0Bc+ekcnUTByJDDykxHDBZuDC/UWrQh+G
 QvWK6nvRpdTSZ/coFAe5l18LMAcKOKTb1Yjs1LZhNnoIsO1qXfJboeQbWKrSDA3s4NbF7ddDMdv
 IpuRRmSAkxQHjCP/Jg5waaPjite/RstXMs2E9QJSQmRnQ4UqHw6kZdiHw6XRTXKS2+qyG1OX1HS
 0lJgGoC2+9pWag/CWOhmvHGs3SMjO3DQlBMagT4iUDriUrzYieWid/hbsbCWCnmBV6Sp6N0en8S
 YCrwQ9beytW60cBReglmHONC/0WQm06a8i3hhOD4AFQPN3edoY8p5G1RokXdiFUWjFLmTAA/M0r
 amIWz2ts1PhBacKvU3NhPSQLKnTDl2c/BIeDo
X-Received: by 2002:a17:907:9625:b0:c55:8878:c563 with SMTP id
 a640c23a62f3a-c55f39c8825mr379746766b.45.1797252592984; Mon, 14 Dec 2026
 04:49:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-36-berrange@redhat.com>
 <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
In-Reply-To: <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
From: Yonggang Luo <luoyonggang@gmail.com>
Date: Mon, 14 Dec 2026 20:49:39 +0800
X-Gm-Features: Aa3M54o6dasD05a2HF2y9SoadTGfuNpbdbDYvR3YaYRp0BKhgbsVQjAGRFpIfHg
Message-ID: <CAE2XoE_sjSXY0UxjQYkxgjiAEWOKhVjeJ6kJ8y4HE-vM+Fn0-g@mail.gmail.com>
Subject: Re: [PATCH v2 35/48] include/qemu: add QEMU_ARCH(...) macro
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=luoyonggang@gmail.com; helo=mail-ed1-x52f.google.com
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

On Sat, Dec 12, 2026 at 1:40=E2=80=AFAM Pierrick Bouvier
<pierrick.bouvier@oss.qualcomm.com> wrote:
>
> On 12/11/2026 4:40 AM, Daniel P. Berrang=C3=A9 wrote:
> > Add a QEMU_ARCH(...) macro that takes a list of arch names and turns
> > them into a QEMU arch bit mask. The arch names correspond to the
> > suffixes of the SYS_EMU_TARGET_xxx constants.
> >
> > IOW,
> >
> >     QEMU_ARCH(ARM, AARCH64)
> >
> > is equivalent to
> >
> >     QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
> >     QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64)
> >
> > The macro supports selecting upto 8 arches, on the basis that
> > the common usage will be either to create a bitmask of a small
> > number of arches, or to use QEMU_ARCH_ALL for everything.
> >
> > Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> > ---
> >  include/qemu/base-arch-defs.h | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> >
> > diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-def=
s.h
> > index f2e3bc54203..0756230ba66 100644
> > --- a/include/qemu/base-arch-defs.h
> > +++ b/include/qemu/base-arch-defs.h
> > @@ -9,8 +9,28 @@
> >
> >  #include "qapi/qapi-types-machine.h"
> >
> > +/* Takes an integer value for SYS_EMU_TARGET_xxx constant */
> >  #define QEMU_ARCH_BIT(target) (1ULL << (target))
> >
> > +#define _QEMU_ARCH_1(a) QEMU_ARCH_BIT(SYS_EMU_TARGET_##a)
> > +#define _QEMU_ARCH_2(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_1(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_3(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_2(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_4(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_3(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_5(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_4(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_6(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_5(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_7(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_6(__VA_ARGS=
__))
> > +#define _QEMU_ARCH_8(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_7(__VA_ARGS=
__))
> > +
> > +#define _QEMU_ARCH_SELECT(_1, _2, _3, _4, _5, _6, _7, _8, NAME, ...) N=
AME
> > +
> > +/* Takes a list of SYS_EMU_TARGET_ suffixes */
> > +#define QEMU_ARCH(...) \
> > +    (_QEMU_ARCH_SELECT(__VA_ARGS__, \
> > +                       _QEMU_ARCH_8, _QEMU_ARCH_7, \
> > +                       _QEMU_ARCH_6, _QEMU_ARCH_5, \
> > +                       _QEMU_ARCH_4, _QEMU_ARCH_3, \
> > +                       _QEMU_ARCH_2, _QEMU_ARCH_1)(__VA_ARGS__))
> > +
> >  enum {
> >      QEMU_ARCH_ALPHA =3D       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
> >      QEMU_ARCH_ARM =3D         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
>
> The name QEMU_ARCH for the macro is confusing, as QEMU_ARCH(ARM)
> represents only arm, while QEMU_ARCH_ARM represents arm+aarch64.
>
> How about we solve two problems at once?
>
> Let's change semantic of existing QEMU_ARCH_* in base-arch-defs.h to
> cover only exact target, and not base architecture. There are not so
> many places where this enum is used so the fix is pretty easy:
> - hmp-commands*
> - qemu-options.hx
> - system/qdev-monitor.c
>
> Then, we can drop the macro here, and simply can use:
> .targets =3D QEMU_ARCH_ARM | QEMU_ARCH_AARCH64.
>

I like this idea.

> This way, we avoid one more complicated macro and make things clearer.
> What do you think?
>
> Regards,
> Pierrick



--=20
         =E6=AD=A4=E8=87=B4
=E7=A4=BC
=E7=BD=97=E5=8B=87=E5=88=9A
Yours
    sincerely,
Yonggang Luo

