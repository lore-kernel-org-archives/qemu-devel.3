Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3D2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O6l3bb0I;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OdF90mnH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP85-0000Iy-RT; Tue, 01 Dec 2026 09:46:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP7t-0000FL-OO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:46:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP7q-0001JM-U9
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:46:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136392;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZdzbJoMLPFpmv8zBSTcYjU/mdRDu1zIsjjdBZ8+qGfQ=;
 b=O6l3bb0Ic+/SaYlcBgrNUvKhddltPrVqfTPbCAjv7RJoa8AlEH74BBd3/nsWenoIOxBBqx
 OUKvNNdxLkvt+aX6JqG9pq4/wmpg9yqHyeoLS8fknjFEP8Mzg1kiodVlQvDID1/S08GnQf
 wxcQSjYYKO4j8BoR9BTEyhw3IdQRE9I=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-mSDAezJ0P22ruJTmcpypAQ-1; Tue, 1 Dec 2026 14:46:29 +0000
X-MC-Unique: mSDAezJ0P22ruJTmcpypAQ-1
X-Mimecast-MFC-AGG-ID: mSDAezJ0P22ruJTmcpypAQ_1796136388
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4c6ed3aad4cso1153970f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136388; x=1796741188; darn=nongnu.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZdzbJoMLPFpmv8zBSTcYjU/mdRDu1zIsjjdBZ8+qGfQ=;
 b=OdF90mnHkX+KY6kGEn2//Hay/FeDKG/Zal+FKFyga3JbURMQYg5TmcaZ5I4wRvDtPQ
 RiuR5o4vgLZ8ytELN9AQnPeB+5ENYhU+H1BoCerN1/ifL1T/S5R4kNU0slKh3ls1avVH
 XPXY7QgQl+45t0fzWtmEKM4lSDn2TC/lpY8Eo+hy5hTjHEnJ7bXNzGOy9AHThHWcp6h5
 wJg628Qp7Qgaq7EP9IC8fGhfNRRtiSJiJ/ZfJbae5MARTH307Htnd+Ufp2ePohRBKSGX
 wZZvByGzGrVZmmv0Fdp78IImUU7Tj56YT7IONim8D6aKrwDxc0ASaRQRB+k05ig3kI6d
 fIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136388; x=1796741188;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZdzbJoMLPFpmv8zBSTcYjU/mdRDu1zIsjjdBZ8+qGfQ=;
 b=ZSUwEoVAgpujJaZPOp/NqOcn6gKwBoLGpue85q8JHDd0GTh6x7Lw47ShZDEnOb478M
 ORd1QEbnpbBagpx8x/7b3nMAS5eQODnXSwrzq7SNWx8lN2YasP9OOLBQnBGzT7nu5Akj
 yPVBtnIZuYw9mb2naWD5SGT0GXEvkRsTRKlwfhvZBbJmlmdQSkv9F0Bww7V9pMrU3+/5
 1JNtoaOisLmfPnBOudXBJnALncbqkaWg2JvqiemTTksbNxNGqJLgRd8hsmADHlg5iCqh
 Dl+sQtbAq05+ytAe0Li33BrNgguwIxNKBgVywARdSkoq8acEvQ6s1jr+Bammiedt2M5t
 tdVg==
X-Forwarded-Encrypted: i=1;
 AL+hErHwcNi0pn/n1JSEHFZuJAchzABNwHmmoTEOihqHLf0geQdljTTaDEANK/aygvakX/2g3MHd8FetPwpQ@nongnu.org
X-Gm-Message-State: APuU4Z804+assgg1icPHda28MXonRTgGSPPXDMszqW1dzHC+48m2XbJU
 UIKNyFZB6FCk53+16GmtjmmDwcZKOzYzdx24qcXPlZBrJix1yYii5i+pxVoLxe9+NUWYhWL90YO
 2DQwkbsWBVP0unK2U8frflSmrLWXJZBXnQiUQaHlFAaVNUPrGfQeF4iru
X-Gm-Gg: AZFdTZewTXZh5twYvzrR+NiIc2GIJAG8a8qjocXHvhz1/fhzdyLVkHu9X9n5VPtZdXR
 eKEhuFxLg5PCOVJdL9Cuzc8iQapJKN1Z1Hc5Z5J3aqYg9ttrREHJ98GU7Pm4HBpXpbhlcPh4QyX
 WNQnQpIaUkS17uGr261TRupZldZCmsMK1P3Iklp4ZqNkwUO13Duvb6SUji5HyDpwLfni2H4PcWX
 IDr0uR9FiZgvvAZ1mr1EQMFFsHY8Vox7qCFPYqMj9gUdLQxnCRCrwLWJ3x/WPbSUfZIT7TC5DvK
 +kgOQ9x51RlXEWFygzTI13ujC7i+crpPdU/brOuzX49/jKHV4FgeEGWFS6/Puyc0UXjAAxq2GAZ
 nzg+9VNb3tCt/Qzo2R3UPS2EbGyyZ4iZh2wM=
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4abb8f8bfaamr78270142f8f.46.1796136388168; 
 Tue, 01 Dec 2026 06:46:28 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4abb8f8bfaamr78270088f8f.46.1796136387640; 
 Tue, 01 Dec 2026 06:46:27 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm47184908f8f.54.2026.12.01.06.46.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:46:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:46:26 +0100
Message-Id: <DN9H7KPY4EHV.7QV313HDHD8G@redhat.com>
Subject: Re: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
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
> usb_dwc3_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-dwc3.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-dwc3.c b/hw/usb/hcd-dwc3.c
> index 785732f..29328be 100644
> --- a/hw/usb/hcd-dwc3.c
> +++ b/hw/usb/hcd-dwc3.c
> @@ -568,9 +568,9 @@ static const RegisterAccessInfo usb_dwc3_regs_info[] =
=3D {
>      }
>  };
> =20
> -static void usb_dwc3_reset(DeviceState *dev)
> +static void usb_dwc3_reset_hold(Object *obj, ResetType type)
>  {
> -    USBDWC3 *s =3D USB_DWC3(dev);
> +    USBDWC3 *s =3D USB_DWC3(obj);
>      unsigned int i;
> =20
>      for (i =3D 0; i < ARRAY_SIZE(s->regs_info); ++i) {
> @@ -669,8 +669,9 @@ static const Property usb_dwc3_properties[] =3D {
>  static void usb_dwc3_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, usb_dwc3_reset);
> +    rc->phases.hold =3D usb_dwc3_reset_hold;
>      dc->realize =3D usb_dwc3_realize;
>      dc->vmsd =3D &vmstate_usb_dwc3;
>      device_class_set_props(dc, usb_dwc3_properties);



