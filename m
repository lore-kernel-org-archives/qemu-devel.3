Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC972606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P2Jdc8KU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BuzXaZ09
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPAc-0002x4-Ni; Tue, 01 Dec 2026 09:49:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPAY-0002wX-Qb
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:49:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPAX-0004Oa-3u
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:49:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wUl19FZk3eknvVheYboUW0pBrS2Le0Z6ok0Ya30Ys8A=;
 b=P2Jdc8KUBzsmtSapkjw3XwP5yFzzTH+2F2CuH2ew8bUYn6+GM0nFzL8+TY9qNnomeLBp7T
 5CM/w+Wjsr/SjVfBFCXeLR4CEFRZK7Sqw+njgBM2GwV/VxFLbP3teCnA6xDTmzwrVx5TjF
 fxb4qapf2MmIXffB2P08VfYwsc+bUuw=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-6KH0eVg8OnKAg2iGKJ6XQw-1; Tue, 1 Dec 2026 14:49:18 +0000
X-MC-Unique: 6KH0eVg8OnKAg2iGKJ6XQw-1
X-Mimecast-MFC-AGG-ID: 6KH0eVg8OnKAg2iGKJ6XQw_1796136557
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso85478885e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136557; x=1796741357; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wUl19FZk3eknvVheYboUW0pBrS2Le0Z6ok0Ya30Ys8A=;
 b=BuzXaZ09Ax8lyqoTZAIgSx5dUXQW6oblhJpO5cmCwGqZMVZLDDPfe6bHGaQzcck/vN
 rQOcJytNNuuFCHygWK5PuybtkQMQWjOAHlBBXeckdTcpLW/z0mUyd9zkF+fdhgPXPO/O
 BEyVUUG7PPiRS3vOPS0lyhZ+xYpZ3cjet3/e/KVyA5SRx+YXP6nJqGvYr/JxjLPXRd6C
 3Iy9PFlFyEvZwurWM8FceqoxhKdzvXiAGIyFLwyCxX48Wo7otxk/hRoGCKXiRTZWWRK1
 c9CAnNzsdgJTgGsCfXzkFHhDRMMAl7XONpOwBWuGpUo4u1MmZDfVcYBScbM/3ORt7wRk
 jZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136557; x=1796741357;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wUl19FZk3eknvVheYboUW0pBrS2Le0Z6ok0Ya30Ys8A=;
 b=noTCNwGFq/8Kh6fyAO+SHv4SUgU2+P4VjKkLVzLDFL5IqmkWxPo1o1XUJIg1qv/2OT
 I4ucTuah+aFIS6i97mkk0HMXwv0TJQynQyAC/tORXUOtx8axoh2FA244NkMGqS/4RS5I
 vDv5m1Z10mF2DIeafVNuk87hqR4AeLdEgtdUaHzIzD+XxK5NYwaGqoCcdt1pfwKIMQMX
 0zgKVjd94PUff4Kq+UlmpWRevHqXfey5VC8zgllYTZOHk/yCLyzOu3+P7IhEUef0FFqx
 MYC+HtiliH5K6x8ZQGAHXtaeZ0pnhvPSHUAWkzgQ7cje+gYjznugqiBcMNmuFbtRPzQG
 q9tw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQqrkuud9Ela8HF+y92XghjFGaoUa2FodlSuHs6GeN+b4/u9cqxswS4FknCT/K95Rs2u9cRU/OZ9GZ@nongnu.org
X-Gm-Message-State: APuU4Z+RdDq59pdbf0qLW8x3JejPGFec4p3XbJ/dnh3B9sSYll9BBxJW
 bdFdhiGrpE4xbWYA26f/7Rh6SjnBewK+LWazdEAfp2nULcaXzO87XjGMZu+PWu1SvwFlTvpzq1U
 PI9l5WTbbqjiM2d3h6lqqDf/l9EuZzYGapNrIEbdwHfi/jhx7DwnxTsJfVK+/WgtySv4=
X-Gm-Gg: AZFdTZewIHYAuvZtrrj6+WpU5/F8s0QGwdysOtZ+jFko4YHvxBxLpStxK+gk0bjYHyt
 NycLCnXIKFOoqnNsTBDyjSnI3aMacru4qVNHGmS7UhnhYFGbHRcS9S99bgmNeoVYW61IP725WvL
 EJ0x+lvDKq7orWK/fxdMWxANy2BMWGCiuVydo4M1rmE3JlEaUt8Mh1kcsxJOS6AaQ/2854KEaFv
 NUKN7KoHy7q3SYZgVZOMrgG5XtgxF3Rei1pnQwWAHP6F3Ui3HkgsR8tQnKFUdU8kkNgcF6xggiW
 PBSnsE1bOdrOT63j/IagBRjHFgYunkq7gN+G5Raxoxz4EePf+XkSB8CDr2igNoTiBRmK9ji8wS2
 +2gXIQunRlY/cele4HmPFpgwGwiaJgmq6Spo=
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id
 5b1f17b1804b1-4bbabe2bcfdmr333886225e9.19.1796136557395; 
 Tue, 01 Dec 2026 06:49:17 -0800 (PST)
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id
 5b1f17b1804b1-4bbabe2bcfdmr333885795e9.19.1796136557036; 
 Tue, 01 Dec 2026 06:49:17 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884a15absm940400645e9.9.2026.12.01.06.49.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:49:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:49:15 +0100
Message-Id: <DN9H9QJ2Y291.BY81CS5KBJM4@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable
 interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> ohci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ohci-sysbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-ohci-sysbus.c b/hw/usb/hcd-ohci-sysbus.c
> index 4f51eeb..de3e688 100644
> --- a/hw/usb/hcd-ohci-sysbus.c
> +++ b/hw/usb/hcd-ohci-sysbus.c
> @@ -48,9 +48,9 @@ static void ohci_sysbus_realize(DeviceState *dev, Error=
 **errp)
>      sysbus_init_mmio(sbd, &s->ohci.mem);
>  }
> =20
> -static void ohci_sysbus_reset(DeviceState *dev)
> +static void ohci_sysbus_reset_hold(Object *obj, ResetType type)
>  {
> -    OHCISysBusState *s =3D SYSBUS_OHCI(dev);
> +    OHCISysBusState *s =3D SYSBUS_OHCI(obj);
>      OHCIState *ohci =3D &s->ohci;
> =20
>      ohci_hard_reset(ohci);
> @@ -66,12 +66,13 @@ static const Property ohci_sysbus_properties[] =3D {
>  static void ohci_sysbus_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      dc->realize =3D ohci_sysbus_realize;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>      dc->desc =3D "OHCI USB Controller";
>      device_class_set_props(dc, ohci_sysbus_properties);
> -    device_class_set_legacy_reset(dc, ohci_sysbus_reset);
> +    rc->phases.hold =3D ohci_sysbus_reset_hold;
>  }
> =20
>  static const TypeInfo ohci_sysbus_types[] =3D {



