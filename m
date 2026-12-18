Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F78606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=IqDaUCTJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeaQ-00018q-3w; Fri, 18 Dec 2026 15:29:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeaM-00018X-AW
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:29:50 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeaK-0000ss-Cz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:29:50 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso1606109b3a.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:29:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625786; cv=none;
 d=google.com; s=arc-20260327;
 b=q1ZgPxM0sERU25kkhnrJVtnYsR1nZwuQV8WPD5yO2PRlWWofi0tbcU8IVx5KnzHdzD
 IlerWToN1UabkMFK3/Xtkr1iJ93+kwrA5y0VeRK49dZvmXH1k9wSVehoIWraB/d82ssG
 YLryfukosgmQQKuZ/EkLcQ0/7d8Ahh5C+UhPJYqxBkJ07AaHRFLBzwH6D/HkqZm/Yz+O
 6eMkNCjnRZN4CbY7IHOBUVuzMzhCjCAYJ3VxVtFdBvhT4phecyeAmCD91t3h2GLSlMKd
 hzngaQpDOEmalnzP5fpXlYD17A811PEZuSRniQfezQ2pBFXXch7mrARW+BLg98Gu6UAe
 cGXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 fh=IFTrLj6Ik2xWgshKjIhpY0eX4aQUs2TBhXicKlrzXUM=;
 b=FR8vciIZf62QhehzxdyHw4UT58sqaiV0fLuQEbTo51TBBHA2UqLfmZRSKdVJCWtugw
 BRTDHssmAMM7LGBMwaVs78itPFp/wRuzAzG21Br+lR7R18omVSL19BVjNeLl/mn3OZPP
 MOXHOR/OU3hBF/HG8hifol0L0ein+rVw7MEHbYYhcuxs2Dfy525W45aRYWEBYg8YCzZR
 5vS8UcHbxAA4wtyt6QSjsWydb6t/8kEYqPDhYW9a2Jgrq5j6RX3+I/f0IcNRzFFLOeah
 kh/OnT4KSV7SntYFXMrWVPi1w3cZZWYVnWevhTiuXOZ9qsz59JD9+6gIm/6561xesljz
 BQ7g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625786; x=1798230586; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 b=IqDaUCTJ21uuKW+YnbZDlkGDiCtoH71F+wnwGF/xsMcc3Inpu/atjuFmpocWo+luJ9
 wfIFtT7TCXymgNeqmFcp9Pmjrf3wQFcePSIFuw+e5Y9snICSDBdtZ5ujpI1KLeFvSUjg
 JaP+pjUcOYiNHe+oBTp3qb0sWRlfPxW/Djrd6odwIN2AyFo/I7qMjCW0suJJbDR9DAIE
 uheUgTRJ+UqFV6cqBzJaFjCoKeRMz6hBRjE6N3n/rghJo6nYdxZOQEpeXV7+yG96ghmC
 kGhDbgEWtES/1nIr9dun2cdR7LMVlEl7XHesoV40pa01jX2bXDaKQPmOxx6EFo+sQ+nc
 vQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625786; x=1798230586;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 b=V1Qyti9RnVU9y2BFzmmio3XyoG09dH9mc2mQ3PS0QWZ4cPcjH3XD/ZKyH9gT85bZVw
 W/PA3b7R+DMh1fZ8TMuei4pigq58aNzZe+LQpn9vXJjXurkmnkRCopGaTttjyGXV770f
 puS3vF8CkDJQLfm4I72/cXrjACJ7JMok9ak15P0uix4VSAreyP/es5kZf61bJOlFBRUV
 Z+hKeyTAaZHL2aZD1eFf4QLRreBsi3CdAKx7dDnE1Zv2bWb3VqvrQw3FiCNGJOMov4Dm
 mtyJKntJM9RiOoAvtrJ5LOCOZjTD5KLXySezwUSZ9hl5bAnv6cNmThDg8k3pI0qUicYY
 YNmQ==
X-Gm-Message-State: AB4q+uE5dkEwRg5a2MPgeSIZxhJk+5gaPCaAKu79BlyMnD6D9O60+DxV
 1lJEdU3Xr9evZ7cpTlAKwBarj/ZjNdjWUYPzw6zxGctS6Jgns5USsF3IQZf41LBG8QifT6j/pj7
 uKvc2aZpRrpEpTMSsFxVhrZf71LqJ+fwVQxaGOqbibQ==
X-Gm-Gg: AZFdTZf/4a1zOWBLSHFAe8D0i7BDMYM6BGCfJ7D0Rkz0JKaPC/yh20thS0J15FU1+a8
 9umq1Y9SSz5PEtl8+eV4vB4oT/yJbZsX/+lep9QQzTD80li1b6yl85GytYa65emyEnHgEeq2L45
 yNFAkhfUDlkiKLKTNGIlbldPfvuMqDMZpk9LLZHUuOwfnIBhCZWqAZhrCglvjMKVi0GwkNEOtlQ
 9SmRzA+RCqiRjaajxDL0/UtJZpWOK2hRr3efQkhI8IV9vVal4MJkpu9VZban6M7UKgi9D199QDl
 KZTCMoiwYoNagyheBVBmFtmFTHKBD4vcjqTXtyYs9tFat5AOfQHxfUaui5JxuhOIfKpqUA/wttk
 svn+7FTaMRHB8eS816PrIDR/AEDzy77juyiNvw4IH6BicKeP8ZpiPFoJpsY/8vEcVIVYcRpzEVG
 0SgvxsIja/UBADQCQKOF8GhTbXvA1RTZr6VTr/6sJabGD2T0Le5h7L2iXq9MU=
X-Received: by 2002:a05:6a00:806:b0:8e3:beab:f56f with SMTP id
 d2e1a72fcca58-8f22c5cffc1mr2897047b3a.42.1797625786386; Fri, 18 Dec 2026
 12:29:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
 <20261217124351.502357-3-irtaza.hyder@10xengineers.ai>
 <b1182869-4ca2-4239-8ec1-710c179cff40@oss.qualcomm.com>
In-Reply-To: <b1182869-4ca2-4239-8ec1-710c179cff40@oss.qualcomm.com>
From: Irtaza Hyder <irtaza.hyder@10xengineers.ai>
Date: Sat, 19 Dec 2026 01:29:34 +0500
X-Gm-Features: Aa3M54qiIJh6wGoVKmWJ3V2P7ussy5rLkH0iQWgNMY_wtkia9e5E6rZ-We1KwrU
Message-ID: <CAPF+SGc4BXs2cQCKsp0Lt2tjJO2UA=d9AJ+GqFkq8QnkxVWO=w@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, alistair.francis@wdc.com, 
 palmer@dabbelt.com, liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com
Content-Type: multipart/alternative; boundary="0000000000006fdadc0662ee5ea6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006fdadc0662ee5ea6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I have submitted a v2 patch with the requested changes:
https://lore.kernel.org/qemu-devel/20261218202231.563025-1-irtaza.hyder@10x=
engineers.ai/

On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

>
>
> On 12/17/2026 9:43 AM, irtaza-10x wrote:
> > The AIA specification Section 4.5.16 defines register target[i]'s
> > reserved fields as:
> > 1. bits 17:8 in direct delivery mode
> > 2. bit 11 in MSI delivery mode.
> >
> > Write to target[i] overwrote the reserved bit fields, leading to readin=
g
> > the reserved fields as 1 instead of spec mandated read-only 0.
> >
> > Added hardcoded masks to ensure writes to target[i] keep reserved bits
> set
> > to 0.
> >
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5183
>
> Please also add:
>
>
> Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
>
> > Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> > ---
>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>
>
> >   hw/intc/riscv_aplic.c | 5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> > index b35dcf2fdd..2f12eb0c3e 100644
> > --- a/hw/intc/riscv_aplic.c
> > +++ b/hw/intc/riscv_aplic.c
> > @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr
> addr, uint64_t value,
> >               return;
> >           }
> >           if (aplic->msimode) {
> > -            aplic->target[irq] =3D value;
> > +            /* bit 11 is reserved when APLIC in msi mode */
> > +            aplic->target[irq] =3D value & ~(1ULL << 11);
> >           } else {
> > +            /* bits 17:8 are reserved when APLIC in direct mode */
> > +            value &=3D ~(0x3FFULL << 8);
> >               aplic->target[irq] =3D (value & ~APLIC_TARGET_IPRIO_MASK)=
 |
> >                                    ((value & aplic->iprio_mask) ?
> >                                     (value & aplic->iprio_mask) : 1);
>
>

--0000000000006fdadc0662ee5ea6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<div><br></div><div>I have submitted a v2 patch with=
 the requested changes:=C2=A0<a href=3D"https://lore.kernel.org/qemu-devel/=
20261218202231.563025-1-irtaza.hyder@10xengineers.ai/">https://lore.kernel.=
org/qemu-devel/20261218202231.563025-1-irtaza.hyder@10xengineers.ai/</a></d=
iv></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"l=
tr" class=3D"gmail_attr">On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Daniel Hen=
rique Barboza &lt;<a href=3D"mailto:daniel.barboza@oss.qualcomm.com">daniel=
.barboza@oss.qualcomm.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex"><br>
<br>
On 12/17/2026 9:43 AM, irtaza-10x wrote:<br>
&gt; The AIA specification Section 4.5.16 defines register target[i]&#39;s<=
br>
&gt; reserved fields as:<br>
&gt; 1. bits 17:8 in direct delivery mode<br>
&gt; 2. bit 11 in MSI delivery mode.<br>
&gt; <br>
&gt; Write to target[i] overwrote the reserved bit fields, leading to readi=
ng<br>
&gt; the reserved fields as 1 instead of spec mandated read-only 0.<br>
&gt; <br>
&gt; Added hardcoded masks to ensure writes to target[i] keep reserved bits=
 set<br>
&gt; to 0.<br>
&gt; <br>
&gt; Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/work_items=
/5183" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-project=
/qemu/-/work_items/5183</a><br>
<br>
Please also add:<br>
<br>
<br>
Fixes: e8f79343cfc8 (&quot;hw/intc: Add RISC-V AIA APLIC device emulation&q=
uot;)<br>
<br>
&gt; Signed-off-by: irtaza-10x &lt;<a href=3D"mailto:irtaza.hyder@10xengine=
ers.ai" target=3D"_blank">irtaza.hyder@10xengineers.ai</a>&gt;<br>
&gt; ---<br>
<br>
Reviewed-by: Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@o=
ss.qualcomm.com" target=3D"_blank">daniel.barboza@oss.qualcomm.com</a>&gt;<=
br>
<br>
<br>
&gt;=C2=A0 =C2=A0hw/intc/riscv_aplic.c | 5 ++++-<br>
&gt;=C2=A0 =C2=A01 file changed, 4 insertions(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c<br>
&gt; index b35dcf2fdd..2f12eb0c3e 100644<br>
&gt; --- a/hw/intc/riscv_aplic.c<br>
&gt; +++ b/hw/intc/riscv_aplic.c<br>
&gt; @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwadd=
r addr, uint64_t value,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (aplic-&gt;msimode) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 aplic-&gt;target[irq] =3D v=
alue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* bit 11 is reserved when =
APLIC in msi mode */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 aplic-&gt;target[irq] =3D v=
alue &amp; ~(1ULL &lt;&lt; 11);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* bits 17:8 are reserved w=
hen APLIC in direct mode */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 value &amp;=3D ~(0x3FFULL &=
lt;&lt; 8);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0aplic-&gt;target=
[irq] =3D (value &amp; ~APLIC_TARGET_IPRIO_MASK) |<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ((value &amp; aplic=
-&gt;iprio_mask) ?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(value &amp; =
aplic-&gt;iprio_mask) : 1);<br>
<br>
</blockquote></div>

--0000000000006fdadc0662ee5ea6--

