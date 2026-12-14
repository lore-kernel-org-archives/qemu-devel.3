Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244CF60A261B
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmszDyh6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hlMPWdi9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd462-0007t2-8p; Mon, 14 Dec 2026 06:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xd45H-0007dL-1I
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:19:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xd45D-00047d-Su
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:19:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797247146;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ku68dmLn8X3So85FsEVf+WkBW8ggXh+ul/OIMXwEM74=;
 b=hmszDyh6IhNDZqCF1f1AqBtZ9yp4zsH3dFIrpjHhTZQVs/3WONfAe5OeJPKqmvzc9hmgc5
 JUywF6MwENVE2mlQKsfsMfbjA7NmBfE3vNnFPSztXpFQbEsOHeIkhPyfv+g/f+T+KJ/jbp
 wGRKOC/RjHdu3WBODZO/N/abFDkuk5U=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-15-beKQsR2oPlCgVAV0UAg-Mw-1; Mon, 14 Dec 2026 11:19:02 +0000
X-MC-Unique: beKQsR2oPlCgVAV0UAg-Mw-1
X-Mimecast-MFC-AGG-ID: beKQsR2oPlCgVAV0UAg-Mw_1797247141
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d7544d113so68424191cf.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:19:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247141; cv=none;
 d=google.com; s=arc-20260327;
 b=XKiXMO9xIxT68Jvqg9QrKgmOuolv3qIjUOlV2Kk0M34HSa2ANMHlzxn/smUVtLorxd
 4X1Sbou2rdgu1BhalFmGkNvjlKea8FFf14j1choh+FQn9Svgbp4GeHLP7lWzau/HNUSL
 PhJJk8h6BAhflKezzFD4gK96v7qCLAjEOpwv1/RzBcJErrDHTBrbCaCjzwjbe7vdRn2Z
 zY/IbBewe06YZ3IxKh7y0uhPb0kQEvIcgkFeW21iFA8QnXLy1a0DwZihj0WIQUpPTf+3
 YOISWztOP4TT9HlsFgM42ZXTCpdiMxWKAqX4buRP+feI4QooebH4y/JGnTppOZKczjHZ
 51dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ku68dmLn8X3So85FsEVf+WkBW8ggXh+ul/OIMXwEM74=;
 fh=GAks28OKhdhYzbDM1MsCIVy9AKxdZoUEDyGrbI6pyIM=;
 b=Yd67wKHBVNHOnUbSgWtHUYZeGz/2aJypCfjZMfpxKzwl8mNdAkNsghw51r7QdOXxkT
 GsAsxWIvic6iPht37+nAroH0qadcSwIb+Ippiyc6VfCGb7t6zaAj7zvMJ+Uo7CBNO9N8
 csl+OASJoYEdHhNrjShDDheQFwP5nV65xgSr4wBuexje9a5Ozq2vNST0bezRcbEiF49d
 qErIO25CCrETc/9KKHa2kIVgg0Zq5ZMMEcg18VuGaDL4MdbBjBb0HpkKf2k+fo7n5trD
 rkmZZz+25EyKG0baJTaTXmsxktau8L/RI+Sk0sOeLAYHxBzjZHBweeYNA+gn4nIHVCbD
 /Zvw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797247141; x=1797851941; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ku68dmLn8X3So85FsEVf+WkBW8ggXh+ul/OIMXwEM74=;
 b=hlMPWdi9bo0daMwPR/d9bZsaGzEl/qtagGL7Y6sK/Crr06K2u69sRCNXXOqHNOyGAM
 fVz1+VU7tmRbnuC2YraJ3srul6tAkjqaY6IgbMRLm1qOg7INmnpKtIwC4bQmZPbnxrm+
 PAn645nR9e11BSy+0DbReS0t2WqkAzOVhhrQxNonGcW6Y7uhi0IQAV78R2vp7yFS3VG+
 /2Wq8MhtWAKm1gAAMMos377HQOn3PAEqRWL0pJAaBbciZg+KgasWw511yjs0KTckWZhS
 jkRLs9/7uaku9Br2vQp/mGccKkSDSKbdU8p3cefOZGr6e1S0saacgZWfS8RB5XpHwff9
 IYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247141; x=1797851941;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ku68dmLn8X3So85FsEVf+WkBW8ggXh+ul/OIMXwEM74=;
 b=AlsxFxIhxO3EjDwQ9mdyl16uLi+mErVWzjP8H+/oJu9LmJNmrzUXiW2Z25PM/bFhPZ
 HqGhe+scXb9ZzGt6+GzBakdarleU74aUFhCMff3w4EhKmME8Sjd7iA/kdXzR2SmUXirc
 3hKMiyZYlrX5lrQq6qnyGBN2Zr1A5KDtci6jg1z/Dg3TwqSgGyhWLVJD1YfZ9YOOHlP7
 I8mCeX7iKaMdHDR0vUAIL3Hmza+J+ZY71P2+nDEzDcpA1VnsDrY9llDDJRDMqbvU0vF3
 b1UWZz87bKJ97TKvL2kwcczdyVgsDRoYVDMfqte9bnwv7Ry4zSKQNeiXzvtE5rplUAzd
 XeQg==
X-Forwarded-Encrypted: i=1;
 AL+hErFfj3Vwhcjn90SIl8RMKbHEqpTpHUfWHJ4RfgY0+X/DRuq+R0qMCgsSBMeRTd7JJPAYCo2I0Ftxqe+2@nongnu.org
X-Gm-Message-State: APuU4Z+0JCbyTPFLtvI+QN65zWy4xsol0plcGIx2VlrSaUs4YZtIelED
 9oT/On0iF2D9a81q+zt40UxbMNKWJrhQG/lzNQbgQ/ICcsJn3MmuFPtIWnFFVPLiiSifDYmrmMO
 OS4LSCjWiFcpQnaYs1FgQLHypO0qPlsFrwvJCySJLBrTyWMN15N1QYQywBj+YJAYIaHBdbQc6nz
 a7/bgPSFGRsAkMaYIlP4cVjwdrZt+KSjg=
X-Gm-Gg: AZFdTZeNWO7N/cHl75All6G9xTZKFx4jtJALyzh/w4dUOOZcRbtiS/8HuurFV5OkX47
 QN07dXc7QRYmlfDAEqzm5UxHGfyA+5sAQgnYuMFexyxD9mhT7/jd9HybQXWcIipnqCoBKs+Non5
 NXigJUuZaA/yv4HBkxRo0fDxdZkKqyZgpmk1YuKrweGxPw6aR2DlSMWFWeLXX40PeB3YMrkK7x9
 C14igZLYEmRKytpZQ+CTPwgk7VZq91emb7XvcZntdB2PQ==
X-Received: by 2002:ac8:5f54:0:b0:533:39bc:efec with SMTP id
 d75a77b69052e-55eab4cddd0mr119278681cf.2.1797247141333; 
 Mon, 14 Dec 2026 03:19:01 -0800 (PST)
X-Received: by 2002:ac8:5f54:0:b0:533:39bc:efec with SMTP id
 d75a77b69052e-55eab4cddd0mr119278241cf.2.1797247140781; Mon, 14 Dec 2026
 03:19:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214105030.94251-1-afishman@redhat.com>
 <20261214055418-mutt-send-email-mst@kernel.org>
 <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
 <20261214061309-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214061309-mutt-send-email-mst@kernel.org>
From: Alex Fishman <afishman@redhat.com>
Date: Mon, 14 Dec 2026 13:18:49 +0200
X-Gm-Features: Aa3M54peMnyr_E_3tS-mddYwlAoWve7gVBqKfS2NskqRD70sUfqDVe9fZLKZ9ug
Message-ID: <CAGqnWRabd1icGHdQ1R2YUhpwSZ4t-nhPgbYo+=6WB0YDxJJBOA@mail.gmail.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="00000000000066732a0662963537"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=afishman@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001,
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

--00000000000066732a0662963537
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'll change it back to 0. I think it's clearer that way because it's an u64
number.
What do you think?

On Mon, Dec 14, 2026 at 1:14=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:

> On Mon, Dec 14, 2026 at 11:06:03AM +0000, Peter Maydell wrote:
> > On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin <mst@redhat.com> wrote=
:
> > >
> > > On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
> > > >
> > > > +#define UI64_NULL (~0ULL)
> >
> > > I thought we have this in the common header. I checked and we don't.
> > > Either move this to a common header or just stick to 0.
> > > Either fine by me.
> >
> > Is the name a standard one for PCI or something? It seems
> > very misleading to me, given that it isn't actually the
> > integer version of a NULL pointer value (which would be zero).
> >
> > -- PMM
>
> CXL uses it for some reason. But I agree, it was a bad idea
> there, too.
>
> --
> MST
>
>

--00000000000066732a0662963537
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;ll change it back to 0. I think it&#39;s clearer tha=
t way because it&#39;s=C2=A0an u64 number.<div>What do you think?</div></di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Mon, Dec 14, 2026 at 1:14=E2=80=AFPM Michael S. Tsirki=
n &lt;<a href=3D"mailto:mst@redhat.com">mst@redhat.com</a>&gt; wrote:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">On Mon, Dec 14, 2026 =
at 11:06:03AM +0000, Peter Maydell wrote:<br>
&gt; On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin &lt;<a href=3D"mailto=
:mst@redhat.com" target=3D"_blank">mst@redhat.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; +#define UI64_NULL (~0ULL)<br>
&gt; <br>
&gt; &gt; I thought we have this in the common header. I checked and we don=
&#39;t.<br>
&gt; &gt; Either move this to a common header or just stick to 0.<br>
&gt; &gt; Either fine by me.<br>
&gt; <br>
&gt; Is the name a standard one for PCI or something? It seems<br>
&gt; very misleading to me, given that it isn&#39;t actually the<br>
&gt; integer version of a NULL pointer value (which would be zero).<br>
&gt; <br>
&gt; -- PMM<br>
<br>
CXL uses it for some reason. But I agree, it was a bad idea<br>
there, too.<br>
<br>
-- <br>
MST<br>
<br>
</blockquote></div>

--00000000000066732a0662963537--

