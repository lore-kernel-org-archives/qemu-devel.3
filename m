Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D10606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmaQTOhU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JT1VaZ44
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP9P-0002GR-G6; Tue, 01 Dec 2026 09:48:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP9L-0002Fl-OM
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:48:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP9I-00086Z-W8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:48:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136484;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=MbKIc6VkjoRC/BrJmFENFQU36USATuu9qPMFXbJGXLo=;
 b=NmaQTOhULhCHZRpYvpEEto4KM2qSB9KDuKml2PgrEIyDdf/Fb+21tVNPWP3wK1gquaUChC
 TYi6t7d9chxB8JS2xAN3IYweNC2JWXQfLKW1SPq7HVcOdt9gtnNfxv44RANUdbsugz9HqT
 beq+K7MC8qZAQ3u7IdskIT6Jg+Ty8I8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-XR71QYaxMxCl1lOdrgYFig-1; Tue, 1 Dec 2026 14:48:02 +0000
X-MC-Unique: XR71QYaxMxCl1lOdrgYFig-1
X-Mimecast-MFC-AGG-ID: XR71QYaxMxCl1lOdrgYFig_1796136481
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so3061328f8f.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136481; x=1796741281; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MbKIc6VkjoRC/BrJmFENFQU36USATuu9qPMFXbJGXLo=;
 b=JT1VaZ44GQ9NmoJgGdGfQAO+iBwhTyuyDA0wPFEeASpQ7n2slYZiQjA/De63Ya/XD5
 xWbleyr5bBWXJo0wnjWpYtGe8AtGwizTuCN9Bm4r1WigDzxyXNGiUAAoIzLDx3GQMR5p
 IsixlJijyBJJRtks3R5RWBPaf/fqukOpttnP3fCDAYHyR0r0bma1rPlPXG/4X4Y4hZ6t
 7lcQ/2lGaQwBATY3KXTNxO5rdAZNIZ3ucDWW3pFGqbW65MJSJz+TQG2+XaHOCVsx6F/N
 2BAbm3PonwZtv0w10Z9PAkw/970C2RH8N0sbGzC9PkXs842dyiM5QSyIjNfeI9yPiIT9
 KZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136481; x=1796741281;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MbKIc6VkjoRC/BrJmFENFQU36USATuu9qPMFXbJGXLo=;
 b=kjw5XIpVTOTiIKH7wiBv0xKyH1BgTL0z7+zbhGJXtHvd746nMU7xAwuW1cvXOwJrjV
 NjTNOm3WY8Dli7/gdj4nNMr8CeyGWCU6hb8X0R7C1F5l2OP/0VFrciWIqTvfalc8opoG
 lp89rJsPIoJSC6boFBvUO1bgd2HWHDpR7mi1kEoAV3XCZ9hr9jqbgOWoLzGr54+ljkh+
 Ifyrlr5b8ekbCGN4dmqU+Khrm75Wm5jMzWCXPslirVtExueKrfLnuyIIUod75tukcMIl
 anRnXg3eJD3WLcfSj4VoZ795y5oJjVAK61BDL3Z3LgHEYXYqk4z3IQzNHnwaBxZMGqXD
 5erA==
X-Forwarded-Encrypted: i=1;
 AL+hErF1JgQQctkoq/N4wG9Tdf2kmwN8d8POEhS1Vtt8Gh7DVUXsv5zIBNN31tjbEFVaXKNAXZukCurej+UE@nongnu.org
X-Gm-Message-State: APuU4Z8d1I7mXEdU23JjQAe1XHzzfYnDr/3Edm7TkL+voQPHLFPbxEYA
 1qiHr/i6n/i6nqiT9Mm76619bpKJMFycZ91/O9Q0eWDdoUIkEJJrQ/9uMAKXA+KyGdOEmyBfeou
 na/800acYeLOj10B3DcgJjJrqxTZxuRzoX2OVIoqJlK2wR5us0X0X4oR+
X-Gm-Gg: AZFdTZelg2oqWVmAYnjj4en6Wo9dZd1POZhHOcsUx76okB7tyGkq2y6ISVUYhGqlVr7
 d+QX2cIBgk7fCNluiT7J2bXUJ+gSmJvXGXltokgfEYbBndRrXqVh6YweSvUugdgXSZDQwmfK6gy
 nNGXRN83eREJRf4Pev/dgW0Hmxrb+js460DOPimZgTO4xe77OCIJIzaqAg4hR/D/xbo5yqM2AJO
 TKa9UDA6mZsE45hLWFm3bCiwPm5brvbhuFx4OtTrMRPea4KnFCqlHAbl/xmDvEoMCEub3NtDPeP
 hkojxQ+Jn0TIXMuJONFCdlcYuxiHnYXe4gpMInhLZA3KTRkgqUY7BruVuFGxkATFh7NQkf5X9jD
 drz0RzlVEHIig28RuBORe9E7MXF28cmb5bCg=
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id
 5b1f17b1804b1-4bb887fb678mr690344395e9.4.1796136480909; 
 Tue, 01 Dec 2026 06:48:00 -0800 (PST)
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id
 5b1f17b1804b1-4bb887fb678mr690344185e9.4.1796136480497; 
 Tue, 01 Dec 2026 06:48:00 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88f148aasm412338635e9.0.2026.12.01.06.47.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:48:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:47:58 +0100
Message-Id: <DN9H8RB7MGAF.2RE58MZVJKVSM@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 03/11] hw/usb/hcd-ehci-sysbus: Convert to Resettable
 interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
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
> usb_ehci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ehci-sysbus.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-ehci-sysbus.c b/hw/usb/hcd-ehci-sysbus.c
> index 7f7c7f8..1288bbd 100644
> --- a/hw/usb/hcd-ehci-sysbus.c
> +++ b/hw/usb/hcd-ehci-sysbus.c
> @@ -46,10 +46,9 @@ static void usb_ehci_sysbus_realize(DeviceState *dev, =
Error **errp)
>      sysbus_init_irq(d, &s->irq);
>  }
> =20
> -static void usb_ehci_sysbus_reset(DeviceState *dev)
> +static void usb_ehci_sysbus_reset_hold(Object *obj, ResetType type)
>  {
> -    SysBusDevice *d =3D SYS_BUS_DEVICE(dev);
> -    EHCISysBusState *i =3D SYS_BUS_EHCI(d);
> +    EHCISysBusState *i =3D SYS_BUS_EHCI(obj);
>      EHCIState *s =3D &i->ehci;
> =20
>      ehci_reset(s);
> @@ -84,6 +83,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, =
const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      SysBusEHCIClass *sec =3D SYS_BUS_EHCI_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      sec->portscbase =3D 0x44;
>      sec->portnr =3D EHCI_PORTS;
> @@ -91,7 +91,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, =
const void *data)
>      dc->realize =3D usb_ehci_sysbus_realize;
>      dc->vmsd =3D &vmstate_ehci_sysbus;
>      device_class_set_props(dc, ehci_sysbus_properties);
> -    device_class_set_legacy_reset(dc, usb_ehci_sysbus_reset);
> +    rc->phases.hold =3D usb_ehci_sysbus_reset_hold;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>  }
> =20



