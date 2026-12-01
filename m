Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C36606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N3AFspyE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rKV6pzEC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPA1-0002bV-0j; Tue, 01 Dec 2026 09:48:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP9y-0002b1-BV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:48:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP9w-00039j-Ai
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:48:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136523;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CN/o493GP6sFZsFNd52W/3x1OA9ZQduPF/646YfY6jc=;
 b=N3AFspyEsFeqm22R1krzAj/3MoDSopRJa57ieO+31Hx88O/0jfXBvbR3uGyllTlyHdgdDa
 jbYQ6VdYVjmSFfw3QifsCQd14UcvI04jlQpj2xXbuVQ8Sz5bBsG7oYrfdJaz1aTnv6LoMD
 eEuvJYBxjCSi5nlD51qTLT8aqvGXbhQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-YgMNxgWpPTmrJHY81KoljQ-1; Tue, 1 Dec 2026 14:48:41 +0000
X-MC-Unique: YgMNxgWpPTmrJHY81KoljQ-1
X-Mimecast-MFC-AGG-ID: YgMNxgWpPTmrJHY81KoljQ_1796136520
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-49d70f45b22so7633436f8f.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136520; x=1796741320; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CN/o493GP6sFZsFNd52W/3x1OA9ZQduPF/646YfY6jc=;
 b=rKV6pzEC05Fi58BeUKi93jvmBFCAfKqYLa7OjJWcP6HPQje7EeXCbrwjOKNNhTl6IB
 yxE1GQpv2Km2cSCXxfXEIAtdVkPob5Z3ChN3iL6IwTonVVMYq6Lh6Q896v/x3Jt0/u0D
 7GfMW54DqW4ozEjWs2YMhubJV57TLAuRrSJCENNc5aiMRB4+ttfN622elROnwTle1YfU
 bzMdUzlnByTr2HWQZUqlugqtsuWmnTAldFyYwdhWt41qkZMWGVvZe4kmaJqTVhiuXSVG
 JVJo776LpPqcAqti33FLWX/Pd/pO6sf1qJ33YnvT5gzs82S+fQkBotc/X+NwV8N69uLh
 +FJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136520; x=1796741320;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CN/o493GP6sFZsFNd52W/3x1OA9ZQduPF/646YfY6jc=;
 b=hoCDLIgG64TaMEHI+iGU7XmenXTWBK5KaYIFzAa3neDKpawXLff/Vh/H/kr4+TK8Hl
 aQ+TU4mRlqzSSGKxdlfaB9DbaaW3nlQdg7vonL9kkOXAz0tMRHxNNCmhGeEWS6bHouDk
 yxDBR6USCD5UoQfLWqKpxgnIsThnsbhRzE+5qL7dOp5CeCBIDEaur/utJanf07ATk48i
 7jH7Wqsu1xX6HCTtdseM5N1hWQ/cFXhgxC1J0tgy5Exf+l4F0guwn5+6e0LT8sBl4N8L
 9V3bOnJj2Zx2RqZlXWvt5irbE2l2uM3ZgXJFpo9byuhaLacdVwUV8DcxeCKHgS1Isr9l
 YQPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG8gA1ISz7duf8f/mFLoWYHZq6QUwAOpOOJ4SNatogNVqfGEeNB/rHj7nxc4xo6fuI4zHWX1gzqs1Mn@nongnu.org
X-Gm-Message-State: APuU4Z+htwDaaqxAmqbd+8rO0uqZ1edAsCPpZvvgjyRXARrad4/NESRf
 5oTgT2iI8vNwb6z1Tkm0WoPutvmwvNu5YhCYdRMnRGL6dmSQG5FEGSipAddJMbJpFePv3au7kdf
 jSsii7mtcb1dIL89jYBpd/oJS7BE1uOdr6K9zOAq98HIcfP3PiALrShBo
X-Gm-Gg: AZFdTZd+hU4vy/bK/h8KXjCqgwfXTRV0QcE+jzgggF/V8nm6ZszG6LCFex8ItK9wyap
 GoMIddsYGjL3mxpVBC2eqvpmtGJmm7tzv+JM8V/g3GJ3cm/YV5wbTmLnjI6sTxQt+PaP5vpVWbw
 Ds3e9zpFx6uzdFZZrFycl7PIuGoxp12mG8hwVmgSyi93wKYUBrz43UDxVsYz+R3hVTrMH9Azx+m
 gViS4W0LD34Un0/5L9R5t8U+WH3zPZYsLobRHfJfsbpYdXjhAwf1vfS35YIB3zP2x8kTNFGESUH
 T3/4WrgdhNaBiwV6Y4s4unW1f958BDatrzcqFlt8QOIqX+W+iOQPXnEaRT2cq73flD8YQvxROzq
 9tXmPaXCHNy2/7J6UX3BUdCWxN8WGvzkizB4=
X-Received: by 2002:a05:6000:18aa:b0:4a5:33ad:8721 with SMTP id
 ffacd0b85a97d-4aba532017dmr68549445f8f.0.1796136520462; 
 Tue, 01 Dec 2026 06:48:40 -0800 (PST)
X-Received: by 2002:a05:6000:18aa:b0:4a5:33ad:8721 with SMTP id
 ffacd0b85a97d-4aba532017dmr68549420f8f.0.1796136520116; 
 Tue, 01 Dec 2026 06:48:40 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm68531442f8f.6.2026.12.01.06.48.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:48:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:48:38 +0100
Message-Id: <DN9H99KQ9K2N.1STTM246QKRQ6@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 04/11] hw/usb/hcd-ohci-pci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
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
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ohci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-ohci-pci.c b/hw/usb/hcd-ohci-pci.c
> index 70c9e9a..78135aa 100644
> --- a/hw/usb/hcd-ohci-pci.c
> +++ b/hw/usb/hcd-ohci-pci.c
> @@ -99,10 +99,9 @@ static void usb_ohci_exit(PCIDevice *dev)
>      timer_free(s->eof_timer);
>  }
> =20
> -static void usb_ohci_reset_pci(DeviceState *d)
> +static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
>  {
> -    PCIDevice *dev =3D PCI_DEVICE(d);
> -    OHCIPCIState *ohci =3D PCI_OHCI(dev);
> +    OHCIPCIState *ohci =3D PCI_OHCI(obj);
>      OHCIState *s =3D &ohci->state;
> =20
>      ohci_hard_reset(s);
> @@ -129,6 +128,7 @@ static void ohci_pci_class_init(ObjectClass *klass, c=
onst void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->realize =3D usb_ohci_realize_pci;
>      k->exit =3D usb_ohci_exit;
> @@ -140,7 +140,7 @@ static void ohci_pci_class_init(ObjectClass *klass, c=
onst void *data)
>      device_class_set_props(dc, ohci_pci_properties);
>      dc->hotpluggable =3D false;
>      dc->vmsd =3D &vmstate_ohci;
> -    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
> +    rc->phases.hold =3D usb_ohci_reset_pci_hold;
>  }
> =20
>  static const TypeInfo ohci_pci_info =3D {



