Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F595606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YZQfjamu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cxDzZyS/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPFw-0004lp-P1; Tue, 01 Dec 2026 09:54:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPFH-0004bE-IO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:54:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPFE-0004z0-Oa
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:54:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136852;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+uuwM2Y0y6KFeKmI6SezlbiqjCuhlCODr0Y0eht5Sz4=;
 b=YZQfjamuIh7KL5Q/8YVhvtn19tu5Oj9CLg+4cttxmYA6VIGY/nX0ASr22yksnXFozZD8Ve
 dMQfNsPiHZWSHxVomMQCfwwXi/jwyfESiwQjnuHPCaSHVFF9ZiNLHCMPT+v8L3e61QPVVc
 0nvCeYd0JaN1UK2RoUh24VmfpDjZL/0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-buNjG-6jN2i9MMeU32RvPw-1; Tue, 1 Dec 2026 14:54:10 +0000
X-MC-Unique: buNjG-6jN2i9MMeU32RvPw-1
X-Mimecast-MFC-AGG-ID: buNjG-6jN2i9MMeU32RvPw_1796136849
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb69d84053so92613795e9.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136849; x=1796741649; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+uuwM2Y0y6KFeKmI6SezlbiqjCuhlCODr0Y0eht5Sz4=;
 b=cxDzZyS/v0KELqkvvz9Z0xirooPoVVMcCV55YLG25xdklFVfz382uc/D21Dgnsgi9X
 plmeRKFc+iIPQimUWfK9l1QWPWyIKa1JjR4PvPmhdqpxyuURJinm6EJR0tm2ZOB4/uP/
 0gPVa0B8KhII7kcxxNb6BX+rvAHNM8z4OOYy48Tv45Cypd0z/xl2CdRBMXQSOR9j3zrO
 f7i4kkiPJDrBLoNOvEx254SR7WTkq0zFxR2U+io946tRTtsRmvIacAzY+A07Je4V6zY9
 Ql2WW9pfdJ07z65Ep6WC8njG4ywEjwnCEjTW3CtBp72AUMOeavxSlll2QuCGV7QMJGxz
 istg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136849; x=1796741649;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+uuwM2Y0y6KFeKmI6SezlbiqjCuhlCODr0Y0eht5Sz4=;
 b=cS63z1h2g9QKxQo52D97QdJ3QgeoLGDDvHG5VtHSyR7XXtEztpfbh2LadLTti5ZF20
 SJW2Ia24OAyzo8LB39ax1cbScGg5khfsBRcH+u9g0Ew5Xq2cnKaAYtDHUFMFInZa24p9
 0n34dHrNA1kOnMUlvY0sx+tMgW+4lN0+PsolvflIBtvkUEnTc4l4LVCaOO5EoYQnikRe
 7TDk9tYa6XTgEC8j+k1oXW/fVD2ydcNcS+fBAvHFr+bVnqRRswVphIKXSjN+5oVeUkRN
 TAFoiRRIqsMYv+z6kfLHB83w2wv3ucBZQAYud8IfegNrakqWAP5vWbDStE2FfgD8Ur2f
 ur2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHKetRWrz0qOOEEqVJDLSpqQcYh8i7LrjiBQLt9a2XrEcgk2yWRtDrKYqQ/QsGTnXr7HhJTTSYBdMsB@nongnu.org
X-Gm-Message-State: APuU4Z9bTfyhwGoHbL210sNhdFnP1TDWvAJlM2pbh3LRGVPeDKtdxMdM
 zTYJQAg8TevBGl+JVnjllvmat5UHFlfknOiS9+MX2TQ5zmXaJc6CoYBFaf+YcP6xmvJQIJbd57+
 JFqZuLbl8J8foJ5c8B13ixrrrjKV2V2KHslHFHWdcjIloItzfJYIwEkNd
X-Gm-Gg: AZFdTZfurxzfr8/z2sJqmTxh6OEqzs2g2cdYiLOWNAADHvB71POF0yYClBad+9CY/IV
 jAl606LmV6AMW/h8rR/sz6TCRBxSxuCXoICJiDPGCF3K4crjNQS/iTLS5fGZXb+9VO/wqPYA7hl
 uKxKmZLMR5xI5JHrWNhuA+nE2Vsy75xo4CX5ehtDnYE5ejg4mxvv1WYD1F9xJHasSmMXoGoyCW3
 rfZ+n/smIjwmZpLCRgxMNkIPTGyS+FDWFUizBFUQIiEgxS+l7WOlJgxbOutpLKvDadlhA0ZRMOJ
 3R4DLNDQE+zEpPvuGRfeO9zYCan4SqcC0dylGSzVKvOuGyqv5DeEf8pKFcI18OFlx9xlQHEkP4v
 YXS8BZAA3xBL3YMqgudjsBSqEdMJktzDwoaQ=
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id
 5b1f17b1804b1-4bb887fe8f1mr721333465e9.10.1796136849103; 
 Tue, 01 Dec 2026 06:54:09 -0800 (PST)
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id
 5b1f17b1804b1-4bb887fe8f1mr721333095e9.10.1796136848756; 
 Tue, 01 Dec 2026 06:54:08 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm623568375e9.0.2026.12.01.06.54.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:54:07 +0100
Message-Id: <DN9HDGKPPQVG.30EEIFNZBYIAO@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 08/11] hw/usb/hcd-xhci-sysbus: Convert to Resettable
 interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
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
> xhci_sysbus_reset_hold(), keeping xhci_sysbus_reset() for external caller=
s.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-xhci-sysbus.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/hw/usb/hcd-xhci-sysbus.c b/hw/usb/hcd-xhci-sysbus.c
> index 8dd50fb..8c0d67b 100644
> --- a/hw/usb/hcd-xhci-sysbus.c
> +++ b/hw/usb/hcd-xhci-sysbus.c
> @@ -97,11 +97,17 @@ static const VMStateDescription vmstate_xhci_sysbus =
=3D {
>      }
>  };
> =20
> +static void xhci_sysbus_reset_hold(Object *obj, ResetType type)
> +{
> +    xhci_sysbus_reset(DEVICE(obj));
> +}
> +
>  static void xhci_sysbus_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, xhci_sysbus_reset);
> +    rc->phases.hold =3D xhci_sysbus_reset_hold;
>      dc->realize =3D xhci_sysbus_realize;
>      dc->vmsd =3D &vmstate_xhci_sysbus;
>      device_class_set_props(dc, xhci_sysbus_props);



