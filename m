Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D818E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LgrhB0CS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rrI9++bN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPCT-0003Zc-FY; Tue, 01 Dec 2026 09:51:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPCR-0003Z9-LD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:51:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPCQ-0004js-19
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:51:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136677;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=LgrhB0CS5Hky2g9gc3F3iZL+Hv30fySuQFZCzmEtAvWa9UgbC2p3lyE9MK+i6VCWp+DKt/
 AyVNARWaGqYHw7paXQNbF5vqkizTS70c5xGqHQfDefjuZWoE9GmFRgQ3sLWrbF5K9sQq+m
 9Bs8y5RLQWyi2+kGvche2fpCOh8ytkE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-BwHoyav9P-i7JQAXRLMC3g-1; Tue, 1 Dec 2026 14:51:14 +0000
X-MC-Unique: BwHoyav9P-i7JQAXRLMC3g-1
X-Mimecast-MFC-AGG-ID: BwHoyav9P-i7JQAXRLMC3g_1796136673
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a35e1d2dddso96682635e9.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136673; x=1796741473; darn=nongnu.org;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=rrI9++bNf4X4vh9IWcu5YjRi3/bOnFk1hbMzL6q7zsJIvta+h1s/le7oTdLs17HIPT
 xOVgdabD9u+ieqmqaEAAAcTD2kLlKyaVS4xWnCmhcyKZUUYY/EtdTdigOoPujHyszMrw
 ZfnQ1ICjTlejmZYamU1TQQB1F1wr35H+GGRbkF/Bn9mtKaoJ31HnHNZsAs0g5N7aH9ba
 Ta5wUoax2l3smlQBSAN5ixWxBadIdGuqXp14wTCZ7GZHMKavE1z43tqwT87aIqW3UP1s
 gTR98kIXLoQCqx6kYXD+YYlb9VylU2BeyA/TrvHcheIVP+I+XIwv31VnquasSiZVFHIY
 l2qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136673; x=1796741473;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=jyRSZoBQSSezvrIOni0YhgvxafY/iLq1RiN69j2LJt/Qi7SQXt251TS2pKb4JP10yQ
 7Ib4yRHBSPTeN3NALTzxXgs++djYCn9Xupe7+CdjH8u3vy1vhqRvsemSBpy/d2+TaK86
 kQVCkYJ4b1nY/YPSq3t55/LW6CfvrbNJqAEyOYxsBZmGsGYJ+A9OQGKfa4OH3/OX6Z8H
 I7TuyxP25cBSWUmDb42RC21KlSmtbWrxU2fhIANzLoj4YaqUp22TzDsjoee8pALzoFRm
 h0IYoDupOKk0kYOCqWSS67522APHfmH9N/hYh5YqSr1sPh6dQCzuaMS8B1vGXhP+K/+H
 A8lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEcaTJHsGTVx04uZXC5hxBIqeNRuVQwi/vspVmbc++iaQp40po0Kzr2gy+poBDVKr+lpFZoYHebFrpL@nongnu.org
X-Gm-Message-State: APuU4Z9viOnwX20SYt4aZqWyYr+/yittN0nQOiPJeLeTJmZlsDOvK1fO
 aOkwtlFtxhxmHfWaRrJiidoVABxGVrjlMRo0fFDIr0L3XsH11/ElzkfqHkzVRSnVyxopFqvPXER
 9VM3XrDhEYnU7jkTY9hfyUzoQ5EeXRtFU9MP8KbR2dk4ZyyQGB/waTTjO
X-Gm-Gg: AZFdTZcF9vg1UJHJsLoKbFANdIQAq0f2fYJ0je878Jv03kCloLouMsObwinpOgyxsRJ
 ToBeZAxzVPeAlduZciW1kNLBFEK+IquSdcMVxl5C+Ses+7v/3khu/0YMf+igiEN0ZyHmNCLjM50
 CfJdcfIaBaDDTGI7Es3a8sf/bTHnwHxmAueXrFmLdlGiKLec2WI9op0M7QFuzzPdaaE/DXSIl7h
 lx6PjcwlIXwbE/gUKR+kYzNoDkHokFejNa1aSeb4GaY61/aeJsZ1ek9MzBL66yahhdqMxFprkN4
 sCvSzy+OD7y97sbU8UMc34ua+ve1s5qm8TT25xRDUKzLBJ9aGdC3Nfs1k5d1kSrZHuKHOyWqftu
 O1qSMy49bxi1rS8OoYV6E+iWBUlWtsdLvXXM=
X-Received: by 2002:a05:600c:1911:b0:4a2:150f:1607 with SMTP id
 5b1f17b1804b1-4bb8880a584mr746648875e9.13.1796136673072; 
 Tue, 01 Dec 2026 06:51:13 -0800 (PST)
X-Received: by 2002:a05:600c:1911:b0:4a2:150f:1607 with SMTP id
 5b1f17b1804b1-4bb8880a584mr746648425e9.13.1796136672715; 
 Tue, 01 Dec 2026 06:51:12 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm1064880415e9.3.2026.12.01.06.51.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:51:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:51:11 +0100
Message-Id: <DN9HB7QKJ5RX.1MFWXJWWP9TKV@redhat.com>
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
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



