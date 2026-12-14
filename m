Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F308606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z0ippRDs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LnN8d8oI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6Od-0006DK-1x; Mon, 14 Dec 2026 08:47:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xd6OR-0006CP-M1
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 08:47:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xd6OP-00080G-Ka
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 08:47:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797256023;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XECoMKGN/YEZ4w5DT3Zr/4USr0yc1CqjrC6F6abuTLw=;
 b=Z0ippRDsV8yrwDmUk76i3rkRRxMI65Al65iRZl9qYc28XqceY6pmQirpg4tDsBTxZxeNUp
 9myQC+AK9QNJgEInlBjvFguYVywfnd4TePlrxGUKXehvJNnTeOwPew4mRR8Bs2u1qqvCbo
 we2j++AJqYDmWg6+hWjLIqyuDQESZxU=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-205-Yd6s4-OPO56ufx2ORin0EQ-1; Mon, 14 Dec 2026 13:47:01 +0000
X-MC-Unique: Yd6s4-OPO56ufx2ORin0EQ-1
X-Mimecast-MFC-AGG-ID: Yd6s4-OPO56ufx2ORin0EQ_1797256021
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55effa881b1so18217521cf.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 05:47:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256021; cv=none;
 d=google.com; s=arc-20260327;
 b=m/LSWpCCy0bxgpLQg7xWkpBfz04aNrCc9USQ/4VY5Wb3O1oIzVWPi1BrnNYLJLreXk
 +YLcKomY1RWb9mOjhAwXo0BqfX3lJbiqX0MQjKLwMDmVUJ4nhfIwGfu/YSvIQN/G4kzM
 PJ6KJIFGG2EXZaWpQ5N07C7jEgc/Prap8536MaHnwOx6j5rL8HsrWADR0IcaedZz/Iiy
 4t+cxajiRyt4ypW5qLCshDAjcn6dfznyaRlA40ahRVvLc4D+YttOP+ZdJjZJ048QnCJ3
 7fyq0xWGtlOeVuqprQjd3jMX+T50pKvn9Y1+mp2C7L/rcMyBNKNU+NlSKDC0PcLMq6GA
 AvyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=XECoMKGN/YEZ4w5DT3Zr/4USr0yc1CqjrC6F6abuTLw=;
 fh=1YJdE++u4EtLkyylK+7VxIQmF1yUSj4tdavDF2fCkxY=;
 b=WYkIucAcCgvUaORXu/fe14NhJdikMXwO8H/wJrpVem5xr+5z8sxMVQXWlqcBJdAXSP
 rChiE64Waw1Q1+IBGK5gIGY29XXUMaExZphO/i0wwU7d+pC8CK0e2lF58MPIDhkQEQCJ
 4KyrqdnbDfmj+ktwfuxAvf4Wzu3EXnFtZgf8gZPsoldJb6jg7nVAKcYdShGXzn7HK03f
 DwFAlsms2oKAoJbH2rmFt64+oyRJP+a8VAl5lT5l3cZAlNBFSX7MTBNT7veFS1eOM2P1
 0gcYSjeStodBXseMBc5QjsxpnhktG/Y3JxL51SiwE60qGr7N+rSbILM4QMbCWnqjG1Ky
 TUzg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797256021; x=1797860821; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XECoMKGN/YEZ4w5DT3Zr/4USr0yc1CqjrC6F6abuTLw=;
 b=LnN8d8oIOfAPLgViexFoUnVbqpCfce7S0Vlcv4d+NlYRdtXFF2gxboHBP8icWswvBv
 THXmQZ4uctAJRdIxlnsVvxQOII9WSXRkY6QB8nCkXdWbCYQ85LcSVQESpIvuCJwkRpkW
 lf7+hR033a3OiFc/3A+yIeBQAq+yb+JwZlHa/E0qFu4CGSsFSRUJ1DOXFWsB3FSNgWpm
 p4rw1bCl23YruKNOF4TBKji/XL4CZUGODS37YyzyTgLZlJY+ObccldX7SmEUszunw0Na
 Eug4edtl1D74fiW9b8n/lGCA2Puir8K+0Lf7lndmjXXcmCnT2DQMpGEW8r0f30+bCjSE
 kI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256021; x=1797860821;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XECoMKGN/YEZ4w5DT3Zr/4USr0yc1CqjrC6F6abuTLw=;
 b=PZyaK/d4vyDJ1seL5OchycHrSGXgu539Ej2yDNkq9lXq/1GaApndsWJK2+bxRWkaiT
 6J21aEN2CW6paZ1gslh4QqldpdqmInCWqg8zQmFKR7gnZTZLosZVOT5QexVSFEi0FceP
 svpAxSQl6d65FdgAvtMkObTEQAIhLrVl8EZnpD1nbCTmSJhXYFsl/RLQChq5+WYZm65H
 HjgknL6diHCC+1MwcT54xu8NuCeQ4mEoUNxCJ3Ph8/gUZNya5DtE0Xbfv78dI9zHC1ty
 L6p/iGKjS0M3bQpzNS0K+H3NQVdGIl8Rm08z7rtAXrkXQxQjvUfHEi/Uz8hf0ccaz6bp
 KFyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWPsQclh+jL06XKVeUBS6aET/WnBCF4e67x6/9eW2Zlk6zfLgQSo4t/cND5MnBMS1iZHnD4ygKpdmu@nongnu.org
X-Gm-Message-State: APuU4Z9Cd1OvAP4ifwzyMqymmuBFZy9WdDHnEHcSo8fXRudEhxOcnOqj
 zZKkR1ijPCT2XjfXzt7vNTnMn0QWZZvUu6C7qwStb9o/8OqnYM3QmRutyMI+qE7C06fBHhSimeJ
 Kxc0FccuvcOKCFUIJKH085czU+/PV+pnE/gMm9vPRnp1yVI6QWiQHblbz34BA1qUvQDwFffOkup
 v7Z+i9ArDhlJL+Ehu+GWsYXHnEkDSDbPv/vhXNs+pEIg==
X-Gm-Gg: AZFdTZet8hG8HhSX7ja+QGjOIF+Rdu7JmuR7rDNiNgOPVnDTznpGHrvf3fXcgSuSy3q
 lDfPwcCERnOsj+D6Kw45vWyESgt2r8xDNmOY/F3Gj22oW+kIyfVmileBmBPATcxNHN25xujTK0G
 o4DQR/cyuQg3ne70BeoZ/PUKKEt/P2I/XkA0zEd2a/oDP8sCI+Arrs20aYyFLu8tlOpVwWH7K93
 secn8+CbXvDxMY3C7+lP4EdtTcHCjOrHOTd8hhmdP2Uig==
X-Received: by 2002:a05:622a:5814:b0:560:26b2:8705 with SMTP id
 d75a77b69052e-56026b2889fmr27259961cf.75.1797256020822; 
 Mon, 14 Dec 2026 05:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:5814:b0:560:26b2:8705 with SMTP id
 d75a77b69052e-56026b2889fmr27259661cf.75.1797256020285; Mon, 14 Dec 2026
 05:47:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214105030.94251-1-afishman@redhat.com>
 <20261214055418-mutt-send-email-mst@kernel.org>
 <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
 <20261214061309-mutt-send-email-mst@kernel.org>
 <CAGqnWRabd1icGHdQ1R2YUhpwSZ4t-nhPgbYo+=6WB0YDxJJBOA@mail.gmail.com>
 <20261214063004-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214063004-mutt-send-email-mst@kernel.org>
From: Alex Fishman <afishman@redhat.com>
Date: Mon, 14 Dec 2026 15:46:48 +0200
X-Gm-Features: Aa3M54pos0ZINKZJN3obZHDadjCd_ZUAf0nXcORY3i76dWZQMDMdfmFnkHVbtU8
Message-ID: <CAGqnWRYgEzJfHjxnVWiJaRz+KvPr6APmaimX=b_MtQmHADO7Xw@mail.gmail.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000a8f53d0662984601"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=afishman@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a8f53d0662984601
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Regarding the name, Michael actually suggested it. I'm open to changing it
if there's a consensus.
Other names are shorter: "x-pcie-pm-no-soft-reset" is an example in the
same block.

-Alex

On Mon, Dec 14, 2026 at 1:30=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:

> On Mon, Dec 14, 2026 at 01:18:49PM +0200, Alex Fishman wrote:
> > I'll change it back to 0. I think it's clearer that way because it's an
> u64
> > number.
> > What do you think?
>
> Right.
>
> > On Mon, Dec 14, 2026 at 1:14=E2=80=AFPM Michael S. Tsirkin <mst@redhat.=
com>
> wrote:
> >
> >     On Mon, Dec 14, 2026 at 11:06:03AM +0000, Peter Maydell wrote:
> >     > On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin <mst@redhat.com>
> wrote:
> >     > >
> >     > > On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
> >     > > >
> >     > > > +#define UI64_NULL (~0ULL)
> >     >
> >     > > I thought we have this in the common header. I checked and we
> don't.
> >     > > Either move this to a common header or just stick to 0.
> >     > > Either fine by me.
> >     >
> >     > Is the name a standard one for PCI or something? It seems
> >     > very misleading to me, given that it isn't actually the
> >     > integer version of a NULL pointer value (which would be zero).
> >     >
> >     > -- PMM
> >
> >     CXL uses it for some reason. But I agree, it was a bad idea
> >     there, too.
> >
> >     --
> >     MST
> >
> >
>
>

--000000000000a8f53d0662984601
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Regarding the name, Michael actually suggested it. I&=
#39;m open to changing it if there&#39;s a consensus.</div><div>Other=C2=A0=
names are shorter: &quot;x-pcie-pm-no-soft-reset&quot; is an example in the=
 same block.<span style=3D"color:rgb(165,214,255);background-color:rgb(18,1=
9,20);font-family:Menlo,Monaco,&quot;Courier New&quot;,monospace;font-size:=
12px;white-space:pre"></span></div><div><br></div><div>-Alex</div><br><div =
class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail=
_attr">On Mon, Dec 14, 2026 at 1:30=E2=80=AFPM Michael S. Tsirkin &lt;<a hr=
ef=3D"mailto:mst@redhat.com">mst@redhat.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">On Mon, Dec 14, 2026 at 01:18:49=
PM +0200, Alex Fishman wrote:<br>
&gt; I&#39;ll change it back to 0. I think it&#39;s clearer that way becaus=
e it&#39;s=C2=A0an u64<br>
&gt; number.<br>
&gt; What do you think?<br>
<br>
Right.<br>
<br>
&gt; On Mon, Dec 14, 2026 at 1:14=E2=80=AFPM Michael S. Tsirkin &lt;<a href=
=3D"mailto:mst@redhat.com" target=3D"_blank">mst@redhat.com</a>&gt; wrote:<=
br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0On Mon, Dec 14, 2026 at 11:06:03AM +0000, Peter May=
dell wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirk=
in &lt;<a href=3D"mailto:mst@redhat.com" target=3D"_blank">mst@redhat.com</=
a>&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; On Mon, Dec 14, 2026 at 12:49:26PM +0200,=
 Alex Fishman wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; &gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; &gt; +#define UI64_NULL (~0ULL)<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; I thought we have this in the common head=
er. I checked and we don&#39;t.<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; Either move this to a common header or ju=
st stick to 0.<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; &gt; Either fine by me.<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; Is the name a standard one for PCI or somethin=
g? It seems<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; very misleading to me, given that it isn&#39;t=
 actually the<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; integer version of a NULL pointer value (which=
 would be zero).<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; -- PMM<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0CXL uses it for some reason. But I agree, it was a =
bad idea<br>
&gt;=C2=A0 =C2=A0 =C2=A0there, too.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0--<br>
&gt;=C2=A0 =C2=A0 =C2=A0MST<br>
&gt; <br>
&gt; <br>
<br>
</blockquote></div></div>

--000000000000a8f53d0662984601--

