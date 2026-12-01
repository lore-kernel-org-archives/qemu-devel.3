Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2591606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VLoO1qnE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6M5Cvx0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP8q-0001DK-Pn; Tue, 01 Dec 2026 09:47:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP8m-00018F-Mh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP8k-00052X-2o
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136448;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zM0K1OcaSa7PgTNioQXUvOkxt5ZPL6X1cg62/nSCxWg=;
 b=VLoO1qnELF7MthTDZypDbDoqSrqhMMLFr3ERY+toACPGvhFAsS/DLvAXzDkWnnuVH3ySOW
 hExAgt/E1PA0Fyw/G9n1PRok3WbZw8LHXsz9qAFEhWf7C7WPZryP6wQXhAT2v+m4yrx11i
 dBy9e3w6BFTE2buBmuotKXXz9WR99mA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-378-5u1i7LxAPFqSra8clZQ3Ew-1; Tue, 1 Dec 2026 14:47:26 +0000
X-MC-Unique: 5u1i7LxAPFqSra8clZQ3Ew-1
X-Mimecast-MFC-AGG-ID: 5u1i7LxAPFqSra8clZQ3Ew_1796136445
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a80bd45e1cso65838955e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136445; x=1796741245; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zM0K1OcaSa7PgTNioQXUvOkxt5ZPL6X1cg62/nSCxWg=;
 b=c6M5Cvx0LyInkwbc4XIEbupMdVNLGejingpdcuWLSerDnsBzFUVwTLhZwpy50ubKWj
 TUsJrAKiDl/1BuzhwhRcD7ItOACL9In76tEBx097riL3ECOOWHU/SylmLfIWtrpmzbzv
 DAJMKA+7cIlfIgQvqlRHKAFRc5zzNZbvFTzbBjzOmtmxIrSAZzD/xAggasMQ+MkB4Ocb
 pzSi7O7mOIekT9Ui44Fj6V9b7qfkr8ZBqiryxcBq2peJMNUGn+xq2tZBnFoZq4/vtKp7
 rcKH4v4aKknp8X5eI21X+whsSaYerLDNY91C0fYgnWfLPjVYSMOfoXHq3yr7Js2APZuf
 Fy4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136445; x=1796741245;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zM0K1OcaSa7PgTNioQXUvOkxt5ZPL6X1cg62/nSCxWg=;
 b=xnZgoKjdOmrIZrjSRVfUq0FRGUB4mW18b6QYkmDLN6v2iJ/Ogk8mw/0pEaHA/7zaXO
 HL+MOQMJ4pCzgIu5KVV88aCmP5UiqDeRb5eX4rGO6XVljE3GAAHcsGiueGW5xPWw4Fa/
 pDM9O64qIlUufD25GWLV3Jd0jHOMtoHdggvD0tLiycYm4G77UxrdX4EBFGec1/VkeEU+
 ythp+MnCmfLTU7xGOdI3JZv5U07tStr8aTHr0CZYCJ12CAKaUUhKdNGkVWtV9AZcnHc4
 4mWmdevliR38MTKYYem38VrEcPBTp682PqObtULy+XMTdCUlVqoUbPNe4VchFmX8Rud1
 v/xw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3L/8l27iq+1Jh7JhLj3upaVvhZkH4cbXxRQIzPx6CxZEr4CI6OMByYH2nRYxzCiY3RtzHYLZFSpfB@nongnu.org
X-Gm-Message-State: APuU4Z871jV0ZbHOf4N8uv0eS2BzI/3GrhM3ezeMAgFbHVEJ29czi5Rg
 sEn/lBe/99uLDxoZKtTSHkhJpyXDo/MPV08giJZUUrO6X/IGMIIYMp9YM5iZXi80QTXzlvOeVr6
 zcGezddm4od5+ak5jrYnm2IEavum7P25LgeXHYsPpV4yOXpca20ewA/2t
X-Gm-Gg: AZFdTZfruDblr/JGgZIjU4cvgXFu0n6lQoLsA+Rl5b06YjnyqcbF9hjPeCrOuOzUls3
 z3ISKnwS1Ym1zQtUtR2Yd3XFGE7askZ+rXMTK85up3ez95s/XH+3/r9jprW9By3ketE1+TzLrGz
 r9XsHjwjsXXC3aFZWx1AhTGu2s1DjxcGa894KONSQjxkHYIBZxLRMriu+TOl852h6VvEp5UDOPL
 2B3Fj/BXxPNfnwTM0+PgvDSvdMoAHpMr5SV8CL/t1z7/j5G04IZ3r8Bc0/bveF5miuE50hxG6AZ
 HNNRcukdhSFQlbro1cbI/7ISvewWJFycbLZF3sJXMQjx+yF+d4qo4PVzWtNecWIEk7Gw0yFfPcQ
 RUnF5jdy/+f/fxkP5WkuZeGIUKbjvcnOkOjo=
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr728367985e9.25.1796136444773; 
 Tue, 01 Dec 2026 06:47:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr728367465e9.25.1796136444366; 
 Tue, 01 Dec 2026 06:47:24 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b3415763f7sm42377589f8f.9.2026.12.01.06.47.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:47:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:47:22 +0100
Message-Id: <DN9H8ARIEPEG.2RWQ5RLT1Y2R0@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 9:02 PM CET, Oscar Alejandro S=C3=A1nchez Lucero wro=
te:
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ehci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ehci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c
> index fd35d25..31bee22 100644
> --- a/hw/usb/hcd-ehci-pci.c
> +++ b/hw/usb/hcd-ehci-pci.c
> @@ -111,10 +111,9 @@ static void usb_ehci_pci_exit(PCIDevice *dev)
>      s->irq =3D NULL;
>  }
> =20
> -static void usb_ehci_pci_reset(DeviceState *dev)
> +static void usb_ehci_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    PCIDevice *pci_dev =3D PCI_DEVICE(dev);
> -    EHCIPCIState *i =3D PCI_EHCI(pci_dev);
> +    EHCIPCIState *i =3D PCI_EHCI(obj);
>      EHCIState *s =3D &i->ehci;
> =20
>      ehci_reset(s);
> @@ -154,6 +153,7 @@ static void ehci_class_init(ObjectClass *klass, const=
 void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->realize =3D usb_ehci_pci_realize;
>      k->exit =3D usb_ehci_pci_exit;
> @@ -161,7 +161,7 @@ static void ehci_class_init(ObjectClass *klass, const=
 void *data)
>      k->config_write =3D usb_ehci_pci_write_config;
>      dc->vmsd =3D &vmstate_ehci_pci;
>      device_class_set_props(dc, ehci_pci_properties);
> -    device_class_set_legacy_reset(dc, usb_ehci_pci_reset);
> +    rc->phases.hold =3D usb_ehci_pci_reset_hold;
>  }
> =20
>  static const TypeInfo ehci_pci_type_info =3D {



