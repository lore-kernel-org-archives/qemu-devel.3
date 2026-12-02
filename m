Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B05606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gdN8kDKU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F3oBPT7v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYljY-0006jm-3u; Wed, 02 Dec 2026 09:55:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xYljW-0006jV-8E
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:54:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <afishman@redhat.com>)
 id 1xYljU-0004ne-9U
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:54:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796223291;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=d0k3AbtjWTX5DBueL0Gzu/6SuTJeI8/XK0bCIkVZCNI=;
 b=gdN8kDKUhkSEvprd+XnMoph16fU4UuPsiovC//QP6cGrleBzPezv6aEV1SCIbYtbhtwS3d
 usHeldgCgBhIdrd/fGezphs374Rz6b2QKR4abGW4uXLo4bd2OxK8XdAngr2jepzflXaBGX
 9RX8auikkb5ffOpyVuoRrrl4HUnvvKc=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-AfdokzSgPyyi2Pjs_5_BeA-1; Wed, 2 Dec 2026 14:54:49 +0000
X-MC-Unique: AfdokzSgPyyi2Pjs_5_BeA-1
X-Mimecast-MFC-AGG-ID: AfdokzSgPyyi2Pjs_5_BeA_1796223289
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso1793639085a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 06:54:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223289; cv=none;
 d=google.com; s=arc-20260327;
 b=SN8818RW42Zm2N2mhg267G31chijRX/uxUOc/4r/Di6u7e1/rz8U4mO4LZb4wQzRD+
 3UcARZsFKOIcCE4GjsDlQhFCwx0HsiDP0o/it6AA9PV+2TjIdNpf1bwLW4RYR5cBM+o1
 EQSZzOD6/bMWZP/nZLTnLHY5qdEgCQ/3yPMHcBdKMn4Vdn+FDPSkNkjE4R4XsPO4lOa1
 athbR0lS7zOgzQCFSoBn80hIA49g6MKhxqT/V9LcurOLJKXO7e41R8BFkYRVrcHPKWCB
 rsY/81s95oelvXoCis3IMfGZmjgUIB5k//g77Y6taHGJnVT33Cp4dKRYPewLQJItV/zV
 hFCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=d0k3AbtjWTX5DBueL0Gzu/6SuTJeI8/XK0bCIkVZCNI=;
 fh=gMjfbdOkdsdyugoyuRb6DYWE7E1DjTHLX9jbWQ8ybu8=;
 b=fVuHgM/YRdzK5PZ5gcbLb57QystfTJPoX8wGFL28Kz1EWPiVHLBe0/NHd6AKPoQVWN
 Z6TQFfcM7jszOWG7gz2IuB1++Hy70arAr8EhYkohosVmKKufeuLzsdO8WtdQc/qr6Y3U
 cI9MqcRhVwNImJ+i7F+KYgaemhfgtoCtFi/qhT2V9/gQLslbp8wBIpZXLJ57J5LpqvG3
 LxobI6+vEUrx4A1G6GiJv4S9AOoEuKll89gbhj4yS+pyvwrYcq3kDBGO5zPARg0p8tbs
 KchdbSSegC0V9TTU7iKTUxqXxk+zfBbZXmzzDndCD44XPpKb9BUE8f7veybmME/k4+l8
 ss4Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796223289; x=1796828089; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=d0k3AbtjWTX5DBueL0Gzu/6SuTJeI8/XK0bCIkVZCNI=;
 b=F3oBPT7vU2pHT7DWVdCJvpLMXJw3Y92YT7JdHk8lELvQ+j9jXArr6zLV9JlOytqM/5
 Nr9JhW6BZ0JNvHAOhPJigC+zfiKquBfHgBCE3Ko6Wb2Omx6CX4amYNnA7Q/KoI/7yzvj
 24tgLjDYf/mTs6lYCbHTZE7tyVnrHMT34Ys6JkVny2tpgVd/xSian0xgtn9Xn6tAJkfo
 2GeoF9LvvdTrTD+VrnuhgeUy8sH+iOgtvhiVnqL+nabRi2dYpCMDRgR9SQuwV01N7XsX
 gU9FvYwA17Xi6wa8+AhTDB9DDAkRJvt6esjk47AWcEYUbZX0kdJJ8+ujXXw+OBFvHj0s
 2flg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223289; x=1796828089;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d0k3AbtjWTX5DBueL0Gzu/6SuTJeI8/XK0bCIkVZCNI=;
 b=BATBx4MUG2af2WGxfyjD8wZPb8XLa1toq2wpVvgt+PLo6bTe92FzAYk2YSPmPKyDPN
 aktD0DhFrXtINWyphbLluxwLdRLn3/0joAhGeQP1iYNlNXxix4nxFScoaYoVqeVD7bUR
 m3qsDlI02Rex195/s/DVO+pUr5bDXkrbv7gcxVT4QWQJXeg+GS7la73HLWxQj0bNrysO
 y2/F4ozfrt0YoYaL2FlZz2mrq+vU8cN1wwRA0677o0B6Td0YJZ7JogaxQQ63gidIGFnq
 v4gq0UGWKNllwsN6NpQsJR0p+2t96emvPbU4+gnZiWjrtFRkeHLOjARACW1lGiZC/56J
 EtiQ==
X-Gm-Message-State: APuU4Z+JDT7upFgwpPYhKkaYpfwvlJnhO1llDJ3q3bLdqpgsR7A5oygz
 q5ASA0kLG32xluRvwU9mAX4+aZLhpm7/wZDJyjPA7e11P0uaTFdzqm8x3f4ZgPmyL8/rvKXbNfZ
 WM59NHSqOeI7UQ1I4OXH2zYewuzMZjOf+usJpmgvURAlzof5ZvOU07x/hZISbakFEhQKQmhlCCX
 TF6yd0S1bzd/hZ4lEkEBE18l95QCIpu70=
X-Gm-Gg: AZFdTZcGxBY6lymOip2qKZjKwh8+ckPoPQg4jHOvQ++SyEUPYmYSAoP9Bas+zfjWVgl
 F2eUDhTIspfNys+mMQT3lEHRjAtpPl7O7sxRtnQ8pQjalubTKuZvZ6sMowAcokONliBjxuFg4gY
 SwqngESpjJoF0aqSqU3xkjAITszYhJHoW1cvHAP8whLXPq+ZsjBul/FJ2m9MgV+4KixWKM7jg8t
 MJf/QKnhyfRnRavlXdlv8TL4XM0eDcGMvDwM6VNoOzeMw==
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-949ba95df8cmr7409495485a.26.1796223288924; 
 Wed, 02 Dec 2026 06:54:48 -0800 (PST)
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-949ba95df8cmr7409491185a.26.1796223288446; Wed, 02 Dec 2026
 06:54:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202104935.29518-1-afishman@redhat.com>
 <20261202073654-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261202073654-mutt-send-email-mst@kernel.org>
From: Alex Fishman <afishman@redhat.com>
Date: Wed, 2 Dec 2026 16:54:37 +0200
X-Gm-Features: Aa3M54onV-QLUaatCMdebOqEwxjcpQLXt_fikPYKDdDurwIWqBPlbBt--pRp4X8
Message-ID: <CAGqnWRYU47hU=6DskcFrPzBNhg+U4NCBNMndrrwx_=V54RadLQ@mail.gmail.com>
Subject: Re: [PATCH] virtio-pci: add a PCIe Device Serial Number (DSN)
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000000ba9bc0661a7d32b"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=afishman@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_KAM_HTML_FONT_INVALID=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000ba9bc0661a7d32b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I don't understand your comment. Also what would you call it instead of
"x-pcie-dsn"? ""pcie-dsn", "dsn" ?

On Wed, Dec 2, 2026 at 2:38=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com> =
wrote:

> On Wed, Dec 02, 2026 at 12:49:35PM +0200, Alex Fishman wrote:
> > Add a 64-bit x-pcie-dsn property to the shared virtio-pci transport.
> > This lets a user supply a stable PCIe identity for endpoints such
> > as virtio-blk devices and virtio-scsi controllers.
> >
> > When Windows processes the PCIe DSN capability, it can use the DSN
> > to construct a PnP instance ID that remains stable across PCI
> > topology changes.
> >
> > Signed-off-by: Alex Fishman <afishman@redhat.com>
> > ---
> >  hw/virtio/virtio-pci.c         | 7 +++++++
> >  include/hw/virtio/virtio-pci.h | 1 +
> >  2 files changed, 8 insertions(+)
> >
> > diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
> > index 9ff8b63..f2f6cb6 100644
> > --- a/hw/virtio/virtio-pci.c
> > +++ b/hw/virtio/virtio-pci.c
> > @@ -2306,6 +2306,12 @@ static void virtio_pci_realize(PCIDevice
> *pci_dev, Error **errp)
> >              proxy->last_pcie_cap_offset +=3D PCI_EXT_CAP_ATS_SIZEOF;
> >          }
> >
> > +        if (proxy->dsn) {
> > +            pcie_dev_ser_num_init(pci_dev, proxy->last_pcie_cap_offset=
,
> > +                                  proxy->dsn);
> > +            proxy->last_pcie_cap_offset +=3D PCI_EXT_CAP_DSN_SIZEOF;
> > +        }
> > +
> >          /* Set Function Level Reset capability bit */
> >          pcie_cap_flr_init(pci_dev);
> >      } else {
> > @@ -2415,6 +2421,7 @@ static const Property virtio_pci_properties[] =3D=
 {
> >                      VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
> >      DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
> >                      VIRTIO_PCI_FLAG_AER_BIT, false),
> > +    DEFINE_PROP_UINT64("x-pcie-dsn", VirtIOPCIProxy, dsn, 0),
>
> maybe "dns"?
> And maybe, UI64_NULL?
>
>
> >  };
> >
> >  static void virtio_pci_dc_realize(DeviceState *qdev, Error **errp)
> > diff --git a/include/hw/virtio/virtio-pci.h
> b/include/hw/virtio/virtio-pci.h
> > index b2738ce..d4f3ba7 100644
> > --- a/include/hw/virtio/virtio-pci.h
> > +++ b/include/hw/virtio/virtio-pci.h
> > @@ -141,6 +141,7 @@ struct VirtIOPCIProxy {
> >      uint32_t nvectors;
> >      uint32_t dfselect;
> >      uint32_t gfselect;
> > +    uint64_t dsn;
>
> why here, in the middle of the virtio transport implementation?
>
>
> >      uint32_t guest_features[VIRTIO_FEATURES_NU32S];
> >      VirtIOPCIQueue vqs[VIRTIO_QUEUE_MAX];
> >
> > --
> > 2.54.0 (Apple Git-157)
>
>

--0000000000000ba9bc0661a7d32b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I don&#39;t understand your comment. Also what would =
you call it instead=C2=A0of=C2=A0<span style=3D"background-color:transparen=
t">&quot;x-pcie-dsn</span><span style=3D"background-color:transparent">&quo=
t;? &quot;</span><span style=3D"background-color:transparent">&quot;pcie-ds=
n</span><span style=3D"background-color:transparent">&quot;, &quot;dsn&quot=
; ?</span></div><br><div class=3D"gmail_quote gmail_quote_container"><div d=
ir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 2, 2026 at 2:38=E2=80=AFPM Mich=
ael S. Tsirkin &lt;<a href=3D"mailto:mst@redhat.com">mst@redhat.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Wed, =
Dec 02, 2026 at 12:49:35PM +0200, Alex Fishman wrote:<br>
&gt; Add a 64-bit x-pcie-dsn property to the shared virtio-pci transport.<b=
r>
&gt; This lets a user supply a stable PCIe identity for endpoints such<br>
&gt; as virtio-blk devices and virtio-scsi controllers.<br>
&gt; <br>
&gt; When Windows processes the PCIe DSN capability, it can use the DSN<br>
&gt; to construct a PnP instance ID that remains stable across PCI<br>
&gt; topology changes.<br>
&gt; <br>
&gt; Signed-off-by: Alex Fishman &lt;<a href=3D"mailto:afishman@redhat.com"=
 target=3D"_blank">afishman@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 hw/virtio/virtio-pci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 7 ++++=
+++<br>
&gt;=C2=A0 include/hw/virtio/virtio-pci.h | 1 +<br>
&gt;=C2=A0 2 files changed, 8 insertions(+)<br>
&gt; <br>
&gt; diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c<br>
&gt; index 9ff8b63..f2f6cb6 100644<br>
&gt; --- a/hw/virtio/virtio-pci.c<br>
&gt; +++ b/hw/virtio/virtio-pci.c<br>
&gt; @@ -2306,6 +2306,12 @@ static void virtio_pci_realize(PCIDevice *pci_d=
ev, Error **errp)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 proxy-&gt;last_pcie_ca=
p_offset +=3D PCI_EXT_CAP_ATS_SIZEOF;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (proxy-&gt;dsn) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pcie_dev_ser_num_init(pci_d=
ev, proxy-&gt;last_pcie_cap_offset,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 proxy-&gt;dsn);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 proxy-&gt;last_pcie_cap_off=
set +=3D PCI_EXT_CAP_DSN_SIZEOF;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Set Function Level Reset capabili=
ty bit */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pcie_cap_flr_init(pci_dev);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 } else {<br>
&gt; @@ -2415,6 +2421,7 @@ static const Property virtio_pci_properties[] =
=3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 DEFINE_PROP_BIT(&quot;aer&quot;, VirtIOPCIProxy, f=
lags,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 VIRTIO_PCI_FLAG_AER_BIT, false),<br>
&gt; +=C2=A0 =C2=A0 DEFINE_PROP_UINT64(&quot;x-pcie-dsn&quot;, VirtIOPCIPro=
xy, dsn, 0),<br>
<br>
maybe &quot;dns&quot;?<br>
And maybe, UI64_NULL?<br>
<br>
<br>
&gt;=C2=A0 };<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static void virtio_pci_dc_realize(DeviceState *qdev, Error **err=
p)<br>
&gt; diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/virtio=
-pci.h<br>
&gt; index b2738ce..d4f3ba7 100644<br>
&gt; --- a/include/hw/virtio/virtio-pci.h<br>
&gt; +++ b/include/hw/virtio/virtio-pci.h<br>
&gt; @@ -141,6 +141,7 @@ struct VirtIOPCIProxy {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 uint32_t nvectors;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 uint32_t dfselect;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 uint32_t gfselect;<br>
&gt; +=C2=A0 =C2=A0 uint64_t dsn;<br>
<br>
why here, in the middle of the virtio transport implementation?<br>
<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 uint32_t guest_features[VIRTIO_FEATURES_NU32S];<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 VirtIOPCIQueue vqs[VIRTIO_QUEUE_MAX];<br>
&gt;=C2=A0 <br>
&gt; -- <br>
&gt; 2.54.0 (Apple Git-157)<br>
<br>
</blockquote></div></div>

--0000000000000ba9bc0661a7d32b--

