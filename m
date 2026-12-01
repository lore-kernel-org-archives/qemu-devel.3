Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C531E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FyZ5oHXf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CrcHA/R6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPJW-0006c8-Us; Tue, 01 Dec 2026 09:58:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPJO-0006ad-KG
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:58:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPJM-0003Wc-Ru
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:58:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796137108;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cDcd0rvtEtn54WyIaUBucXe8F6pYOkSCapDpbHEjQH4=;
 b=FyZ5oHXf2MQXFpJj8lfLnvO7PsbF0j5cPXF9VTht4RR8Mf5xGUderTJOXPZq0nkgNTHXCN
 tccJgiyuolJiR5Vk5W3DN/p1Gr6ZhwGKy0lZ7aHwbvftuOru+yVxLCLAY+sk8rOmGBQPAP
 NNynKYAeBH1y071VJGzQuRPsd22murw=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-6XtRvpT_MJajhz5fnwWK-w-1; Tue, 1 Dec 2026 14:58:25 +0000
X-MC-Unique: 6XtRvpT_MJajhz5fnwWK-w-1
X-Mimecast-MFC-AGG-ID: 6XtRvpT_MJajhz5fnwWK-w_1796137104
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4ab855a8c21so9632331f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796137104; x=1796741904; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cDcd0rvtEtn54WyIaUBucXe8F6pYOkSCapDpbHEjQH4=;
 b=CrcHA/R6ulvNv2zB0bx+g6Gu9ubeOURX1/4FLCtgYe5Raxjxyk54lTGRDWf7FvHHih
 rFa5yUJjpqDBnXAorlLyDRBME02byBa4gdo3Rfvdvt+imI4DfOAYjX0qrjhCl1sRWCPA
 BCrUNHS5U1+MJauXmTFAjWTCtrjstV2ZjVq+JZoBKdmpWLKY3MoRXkY6hl/VKR1VNcdK
 DDgEV6HBT/lJlbEwzEo8o+UIQsPbHdeZyreob251zOmA1IfrLUwtCidAm+sytNcHjAeR
 ei3D/iu2MCQtBBJ/HMrsEr6x3+Jupnl99DbTj/Fzica0Hxaa41kmuPXnyGc618g67Iw6
 y95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137104; x=1796741904;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cDcd0rvtEtn54WyIaUBucXe8F6pYOkSCapDpbHEjQH4=;
 b=gGVeE3SeLOb8E9Ii3jusY/0AiQ9WJOD/mNIdB0SOxoSj5IVlz07Dqj+y6oOIAgvCwl
 2kvYuHOt6SmIp9PjwSaNGT3MRp5ha7sgJPdVD1IV299WV7Yd/fcI0gLG5KEM0JzfuAWA
 bos+xrIzqW81O3sXqAhnhX67nYg+SoaiuhatorI9L2NghX/uFp8AY4EaegCSapJo0/nV
 +PXQ7Tp/Rjn8Ghdu6hc1ucDgLzK/y5GeAyV1MFsm4DzFNiX1qvPNC4DA0ydIggnK7Thl
 LOa5Q7uPxTiJKABxqCTghCiAfKCDchXLhaLcH1bQGhvWsOX02w0LNdavvX3Lb0KlzD/O
 fA5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE4WYIYkEosC5s1hXptOs5c+TesoYzzIUBn4A5s6/3Kuy7JFcrkKZIGKjf0LDGTPEdpa9ngJDivWoPp@nongnu.org
X-Gm-Message-State: APuU4Z/QIrZofW39h9KQLRQhkQ/edd2hRRz8i/y5ffx4i/n0exWtMI9r
 +b4FKMxnpTdeEhC2CqV0cRhcqnhWhWItj9sT3xh7poRP5YsbfZqeoQHpX3RgPxiluE3A/6GJ99m
 rKdw82QodDdhtIw3A5da92w04jKAvQr1d+KrjQj1gcA5qOpXvl5LsPe6V
X-Gm-Gg: AZFdTZdpknTmzK5YrtTYu67HH3xILRIRrw38LOmqiJDEmXgNU80F7ZraxMn6LlnX5Ai
 bS29m9Z60wVlerqyZjAYGdveISzJWsOqEqGQk6S75bjxWX4PhkcB1K3+lvneXC8ZHmsP8dSjRIA
 J8lrkoAe+Vk1UJQfRPX2FJrA5zhTD+gPxSfvTEr8Q0bNt9bYXmxnUhWdzkVQ9pqRrX970/4wOw4
 mr/VpGI2XiyGBu2H5TiM15PU8/tO8LmIGEVG1HS9V1tediehdX+1Ak2acLvWo2/zmGx5J26VrIa
 vcm9GeNTKIyxSb1bdATeuyfRxO4+37oDFDfzgwm6+lwhL8RvbmBjx/tFkJm5Jxp9xTuu9X4bHfU
 bq2fdM3+sCO4iM1SEaQvam91xVdbRgKleX8k=
X-Received: by 2002:a05:6000:2409:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4aba56f5488mr70448520f8f.0.1796137104004; 
 Tue, 01 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4aba56f5488mr70448479f8f.0.1796137103620; 
 Tue, 01 Dec 2026 06:58:23 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm73682823f8f.20.2026.12.01.06.58.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:58:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:58:22 +0100
Message-Id: <DN9HGPNB35NQ.N6NSDNVUVQRB@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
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
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> imx_usbphy_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/imx-usb-phy.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/imx-usb-phy.c b/hw/usb/imx-usb-phy.c
> index 2b2913c..5b28f14 100644
> --- a/hw/usb/imx-usb-phy.c
> +++ b/hw/usb/imx-usb-phy.c
> @@ -34,9 +34,9 @@ static void imx_usbphy_softreset(IMXUSBPHYState *s)
>      s->usbphy[USBPHY_CTRL] =3D 0xc0200000;
>  }
> =20
> -static void imx_usbphy_reset(DeviceState *dev)
> +static void imx_usbphy_reset_hold(Object *obj, ResetType type)
>  {
> -    IMXUSBPHYState *s =3D IMX_USBPHY(dev);
> +    IMXUSBPHYState *s =3D IMX_USBPHY(obj);
> =20
>      s->usbphy[USBPHY_STATUS] =3D 0x00000000;
>      s->usbphy[USBPHY_DEBUG] =3D 0x7f180000;
> @@ -217,8 +217,9 @@ static void imx_usbphy_realize(DeviceState *dev, Erro=
r **errp)
>  static void imx_usbphy_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, imx_usbphy_reset);
> +    rc->phases.hold =3D imx_usbphy_reset_hold;
>      dc->vmsd =3D &vmstate_imx_usbphy;
>      dc->desc =3D "i.MX USB PHY Module";
>      dc->realize =3D imx_usbphy_realize;



