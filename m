Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4560606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VneKa53n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WCTOdzYy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPDn-0003yp-Ee; Tue, 01 Dec 2026 09:52:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPDm-0003yg-Ox
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:52:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPDl-0004od-7K
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136760;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=VneKa53n6W/IEVNHv0D74SWW34quPRXUKC995mQPMkKjWLD+gv+2DHDerCSWcU3vABLxhY
 o2jA/wBSZazLJ8GnoLjiororWdUyWoaBNp5gynvngq1Be4OXyBnvlkuslQaz6g/WYZC/Xr
 K2RBQ7vtAMu/nTCio8R2GPZeZdRVcoM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-HaMyovADN_yo398bGIuzqw-1; Tue, 1 Dec 2026 14:52:39 +0000
X-MC-Unique: HaMyovADN_yo398bGIuzqw-1
X-Mimecast-MFC-AGG-ID: HaMyovADN_yo398bGIuzqw_1796136757
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48e4d1e29f3so9977531f8f.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136757; x=1796741557; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=WCTOdzYyBaj4u9qq4HAISzkxV3IA86tN1oAM+uIUA6sY5sx7FX1itaIwP1bVwlcyaF
 Ao9j/svJjTQ9txT7Ed1eC+QzIc5gGs4dZu01GMeS6sfSbmr1EBUmqRBZXR5i6FIputEb
 7SGs6zSAJBIgns9mxwnIl78AZq0a5cctJAgEMjchH2GAfqNqF7YnETxmgWDKHqlgiqlp
 QQpDkNND59FCc1poVCe9FmI+C3OsO+n9mMWtVzIcVNKxr0aGi5E/fDPTEXUZNkcSiH4l
 Bn8yUzCtLhE28R23HcT9E9+NdmIheBtRijJNrqqSpjasfoBa/1/l7tV2KaSp8RrTv3FN
 Ni/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136757; x=1796741557;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=fmre/+/OjDk3pTk1/uFUhl1jde93kI6/Ryj8ZGVcy1okvsEpbb2eNhVg0GFzl+aaZU
 OXuUG+m3A1I1cT97wEqEiQI5VEzfUBNKtVJaOf3zwhov8iU3X0M/5bXkp/mgjm+186Ev
 jA7kNQfeW0aANJ1mgYPJh7Ok3J8G8KZtd4pH4QzurOR4m2X3n3KoNDKGFfxRjfk7Lspp
 rZFt7aU60kys2kscoI3nkJowgcvHTWn+wynbe+vXsiEiIngqNksrMknUIZlambiKqQKp
 xgIQ4RVcIIahTbEKWlcw98LguMIYDrVCsT/l35RYNSrhIDMs8Fa0hHEuhAsYGwvGmZOp
 SXwg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxNZIcFlqaPu9jROYdF1K/h9qsoyZadssaPpz+VOXaAfCEQ5g7Cx9r18gRvtGYgdMLlKBXc8wshmqh@nongnu.org
X-Gm-Message-State: APuU4Z+ZVPw88R/+RG/25YRh1SD/Z76fL3PGTD/mknL0kIm4zy3p9r1R
 OqBe/Me8j0+qtNJHyoDOSdjSIOR8FBGPibyejOIzRC45I/lVDd7tIOS5wN+/RFT7CH++OskrwhD
 3qqPOFisRAMdfGcP4CLxOY8Oual0mu/oX/8P58K9omWE91SqK+MieXzeQ
X-Gm-Gg: AZFdTZcSYvS8Ut1RU6FA93df7rxlXVSb1ac9wQpC7lb8I28PQOuqLZlUbvsYt1pvqXC
 CWBuW51BPTYTBBEhUVvfMYv78Tx0ojgCJlM4Rrmk+B7GjgyD/ZhlgstVOIetBCdTSMXoUkfhZU9
 APqaQEXbWgeJdpw9bfzaMWks4Zwuc+LOvAMpx9HzuXs6CfBn0Y76kyvWiRbW+F9Esl78WJ21k0I
 arQ55+9oESPj+SktUqvKsGxUu9ED9FmwP6rkLtWjvU5dFXTGcYXyZfSZwy+rnrUFgCk5hxJZA4P
 aUX34yp2SJrPV9ioWfR4vYzjqQy2+51kJe2EljMxvhFVGgMWJbf17b6akrBA0317Qjbs1kzEyWi
 FEssIDgdPq2YNetptRoarhtJ2vUrtRxFHXNM=
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id
 ffacd0b85a97d-4b7836306d3mr50604392f8f.16.1796136756815; 
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id
 ffacd0b85a97d-4b7836306d3mr50604345f8f.16.1796136756405; 
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm72296354f8f.2.2026.12.01.06.52.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:52:35 +0100
Message-Id: <DN9HCA5XJ3A8.29KTZLILHQNGO@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
> Extract the core reset logic into a uhci_reset() helper for internal
> register-triggered resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in uhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-uhci.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/hw/usb/hcd-uhci.c b/hw/usb/hcd-uhci.c
> index a7b9fe1..cfeeee8 100644
> --- a/hw/usb/hcd-uhci.c
> +++ b/hw/usb/hcd-uhci.c
> @@ -302,10 +302,8 @@ static void uhci_update_irq(UHCIState *s)
>      qemu_set_irq(s->irq, level);
>  }
> =20
> -static void uhci_reset(DeviceState *dev)
> +static void uhci_reset(UHCIState *s)
>  {
> -    PCIDevice *d =3D PCI_DEVICE(dev);
> -    UHCIState *s =3D UHCI(d);
>      uint8_t *pci_conf;
>      int i;
>      UHCIPort *port;
> @@ -409,11 +407,11 @@ static void uhci_port_write(void *opaque, hwaddr ad=
dr,
>                  port =3D &s->ports[i];
>                  usb_device_reset(port->port.dev);
>              }
> -            uhci_reset(DEVICE(s));
> +            uhci_reset(s);
>              return;
>          }
>          if (val & UHCI_CMD_HCRESET) {
> -            uhci_reset(DEVICE(s));
> +            uhci_reset(s);
>              return;
>          }
>          s->cmd =3D val;
> @@ -1266,14 +1264,20 @@ static const Property uhci_properties_standalone[=
] =3D {
>      DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),
>  };
> =20
> +static void uhci_reset_hold(Object *obj, ResetType type)
> +{
> +    uhci_reset(UHCI(obj));
> +}
> +
>  static void uhci_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->class_id  =3D PCI_CLASS_SERIAL_USB;
>      dc->vmsd =3D &vmstate_uhci;
> -    device_class_set_legacy_reset(dc, uhci_reset);
> +    rc->phases.hold =3D uhci_reset_hold;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>  }
> =20



