Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130AF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hARaUjyh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H5iKyvZq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPGw-0005cF-8z; Tue, 01 Dec 2026 09:56:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPGQ-0005K3-LV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:55:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPGM-0006hf-MJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:55:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136921;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pAtaCQh5NXRzKbOULkVI3e1Qq+aTyOenr/WI+LYndSU=;
 b=hARaUjyhbaF2enNsI358GjDCwnnrVtSur8zEPVUPCR7B4M/SntTeTkFd1n8yx94m2YOifz
 bC28jX4YfSukSTGZ56Qu4IJOwlmhzLS7ZWp6QgrUd4MaAAif8D3jaikkLinKTZ6Z1X0S1Z
 Yndhp4hduBoanrZZiEroHpYTl06qe0Y=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-317-MhC3h03AO9aDGb6Rk67CTA-1; Tue, 1 Dec 2026 14:55:19 +0000
X-MC-Unique: MhC3h03AO9aDGb6Rk67CTA-1
X-Mimecast-MFC-AGG-ID: MhC3h03AO9aDGb6Rk67CTA_1796136918
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a1f03f2e8aso106057825e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136918; x=1796741718; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pAtaCQh5NXRzKbOULkVI3e1Qq+aTyOenr/WI+LYndSU=;
 b=H5iKyvZqtfcvMALLsmJhQPzs2aoN6q5re5i54U+KL0SSI8sVBChkqifVN0UcGXGNFK
 hlTn5ca6TirK7cvbrv+kOBT1BC475a/r2LBWXyrRuHeirKyrJGkp6RRBH0PD22uYt4+b
 HB2UdOdAWMEzugGppOOdJfMGtadVpyQ2Om114/ohf8TYhvcQye2ReLo1SpEhkRfN/vK2
 SwkNR1nsBjdf5shp2XTdztX0jfJRpr4hjBbbKSEnIh/kl0AizK/Mf9a2XYq4iXaBEK2Q
 XqNFAxZcij2jifu8fwuDltzxSzDkfxR03IlxFrROnh8eNCMKCXPjZl2gQCVwei6Hmj/n
 1cdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136918; x=1796741718;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pAtaCQh5NXRzKbOULkVI3e1Qq+aTyOenr/WI+LYndSU=;
 b=Wo6w5gW2IGLVs6r+5S4ufb1mXQZBMOrH+GqhJS7VsARyJGjny8rpPyRwoc9GULMxgT
 Xbhd8o5lBO0ZkGc5kYmMCMj2jR5hkKFZYwPqAoPjw9msl/qYm3ghMI4QkmNFvhTnvi9W
 SQKm3b8I0k0R+pNTh7yJVcgMTGWqZajf++fu5v6r+sNaJ7sDm+1tL9BhEspoSd6VjFSa
 RVa2+68zlDJ/+mYiRMjA2oWRtTaHnVUPGJpktkWqPTqBsvWBZaQqtoo+bZTMwf4tVoPV
 yDcrVzZQWIFwd8uydBOMny2hxnRZ7Lc7PgQwgp+6wCiMPbke1UZAS4nr2NQcfioK8BNY
 LAjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGyWPRt4CZgONpBdQquvAWwZazTGaXCXssOguy0wobbz3LhHqzqbIEwhz/96ZcQJirOFcHa7p7pjnvW@nongnu.org
X-Gm-Message-State: APuU4Z+GV4OjkSyDmX9pfefQ/g3E7hYsn8b7dGndAmdK69dBNi+NuPsI
 9kidw/7GTvlbmaykg5+6ZYeE8bJzaVsQPJKSX7XJzclDv62L5ubG/Ydek9Is/ttUtx1OlNzlV5X
 IhhFz0fAAncdXiR0/fiJwm0fea5hw7BR7z5IGyw/fTGScxuNKSBFAB0+4
X-Gm-Gg: AZFdTZfi/fwvqt3tc1zp9jjM3ZQyzgjjykYT3Pnglu6NuX6o1KHMf0hWQ3KhOEqM8L9
 UkzIAtAiKpFfW6aLHMaLoJHmi8W0xz5bUAshVHyvyVmlAB2V83dMD0JEe8KZ2rQGe5NsCbSpYgP
 kGYyzDQ3YvWKk1NmBxhGYGqE4Vkaw/liiV0ZkAn2qUwXPPWlIlnveIQqjQpI/2IKYhY1kJT9PMy
 DSj5OgnypSQmfCP0J7+jt9pCNGzEKf/kHPApBFIpD4mm+KLiwjADJTMuAAOCi//gw4RQv69ROaF
 ORrmOsnjpFfTOSbxQ2fPJPnGNBQO/ZqisZK/SaQA0rDMQ453Hd8J7IBeb4yV8IGMlp2KkxtPlVg
 J0/Inc/vnQnWxsAbBati6EtHKYLJ/TCLz1bw=
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bba3e35821mr313793135e9.8.1796136918008; 
 Tue, 01 Dec 2026 06:55:18 -0800 (PST)
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bba3e35821mr313792845e9.8.1796136917675; 
 Tue, 01 Dec 2026 06:55:17 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1081489735e9.12.2026.12.01.06.55.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:55:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:55:16 +0100
Message-Id: <DN9HEC4FL6AL.ANRO0IEWQH9O@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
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
> Extract the core reset logic into an xhci_reset() helper for internal
> USBCMD_HCRST resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in xhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-xhci.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
> index aac7f67..3d70f42 100644
> --- a/hw/usb/hcd-xhci.c
> +++ b/hw/usb/hcd-xhci.c
> @@ -2716,9 +2716,8 @@ static void xhci_port_reset(XHCIPort *port, bool wa=
rm_reset)
>      xhci_port_notify(port, PORTSC_PRC);
>  }
> =20
> -static void xhci_reset(DeviceState *dev)
> +static void xhci_reset(XHCIState *xhci)
>  {
> -    XHCIState *xhci =3D XHCI(dev);
>      int i;
> =20
>      trace_usb_xhci_reset();
> @@ -3005,7 +3004,7 @@ static void xhci_oper_write(void *ptr, hwaddr reg,
>          xhci->usbcmd =3D val & 0xc0f;
>          xhci_mfwrap_update(xhci);
>          if (val & USBCMD_HCRST) {
> -            xhci_reset(DEVICE(xhci));
> +            xhci_reset(xhci);
>          }
>          xhci_intr_update(xhci, 0);
>          break;
> @@ -3702,13 +3701,19 @@ static const Property xhci_properties[] =3D {
>                       DeviceState *),
>  };
> =20
> +static void xhci_reset_hold(Object *obj, ResetType type)
> +{
> +    xhci_reset(XHCI(obj));
> +}
> +
>  static void xhci_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      dc->realize =3D usb_xhci_realize;
>      dc->unrealize =3D usb_xhci_unrealize;
> -    device_class_set_legacy_reset(dc, xhci_reset);
> +    rc->phases.hold =3D xhci_reset_hold;
>      device_class_set_props(dc, xhci_properties);
>      dc->user_creatable =3D false;
>  }



