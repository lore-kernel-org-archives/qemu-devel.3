Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31636606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jTTrA4TJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=svfZ6H4d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPEb-0004LO-2A; Tue, 01 Dec 2026 09:53:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPEY-0004KZ-Ot
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:53:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPEX-0004to-BV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:53:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136808;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gDlmRQH9YTiYNz0IpiQQeUARm5rGGSz5F+tUapzP/HI=;
 b=jTTrA4TJO35c43/hOo0QQ7ijI3Lp4rKEj0aLAwxbjZv6tzkWbJQeaEHcR+fIeQzCHhLoz5
 FkI3z6bH9jrBQCEhFunNQif22WeVekoDhKHKE5oSakIzBKxAh1dmLI3lhd2Z3oJbPemaM2
 oUHxcLz53U2gpPysdNenDPSG5TZ0C8A=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-434-f6HVvYnIPpm3KGOKtc2h0g-1; Tue, 1 Dec 2026 14:53:26 +0000
X-MC-Unique: f6HVvYnIPpm3KGOKtc2h0g-1
X-Mimecast-MFC-AGG-ID: f6HVvYnIPpm3KGOKtc2h0g_1796136806
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e0461e040so10116968f8f.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796136805; x=1796741605; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gDlmRQH9YTiYNz0IpiQQeUARm5rGGSz5F+tUapzP/HI=;
 b=svfZ6H4ddnrdFBesvl5kn0q2QioycvEZHO7kxDqWeO7hHFknN0NHxPbNLPslh+zu2P
 xYPFyummrisTKE5waoqB5q8lmSJnXgyY29uOc4HxYGX4VDUyU14G57BzN0F863M2RwaB
 PrOwPmEmT9zK1Kp7SBmEea8N1TtPpmkP/vsw7pPLPNegCWBxG3qm6NyNishib0ipD2iP
 XcU+m2LfVSeiAnf0tDOVraiumCDR2NhkhCC7j34ZgOkbaAXtN7WNjUoOp6Gh7ctAg6jM
 pZhraPNYO2bkBNFTNtsWZF0hjeO720b0cNnVtreczfJ33mTaKWUtUcN4YBnrmo4K0yEB
 k5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136805; x=1796741605;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gDlmRQH9YTiYNz0IpiQQeUARm5rGGSz5F+tUapzP/HI=;
 b=2DTCrchEgn37zS1MDMBcQef+KhiU67ZiUapU5t6bJeNgH0VcZ66EADFUegRW4uBBvU
 H8ji6qTybrd3gTXNCBWGbF31KugGYkcmJKP1EobhWb3FANr2EdG4ULocr/topkTwMv4C
 lGC/ryptWB+VeNsiWT4qaH9m0lznJ88+eQZ1tMT5ZXKVUOs5WvwpaCRN7CVt6FfmvZc7
 ZlPDbReOSfH0ZbbujB95+20JlpZBZVpMdpGjyqUAb8uGVUY2RnwoUrB1kJ0OZtSifzSN
 aCXn5JFGREkcuCN+ecNsRfgMamLEmrdXLxSywZJl8bgW0YObKfF6nbAKeShk+d2EYg4D
 cUyw==
X-Forwarded-Encrypted: i=1;
 AL+hErGp8zKGr/UjFcuXXukj6d87xht+dXJkLnMPRX3XCPTLofROpXCUzRAdeFMeXqjOMGkpIsyn3vy2ioJ5@nongnu.org
X-Gm-Message-State: APuU4Z8fCTuI8bqaLn2K6cXy4rgmoMnUyZcYeQRECtIjVDtmoKTU8UIv
 go5AMeZqmjNNJ6NXTrOsL2nsprmuyVET1y7278kY/E3xkHBlqMM8pQfUrr7wWP9z1FJ/riSUnIc
 E7mpmwuc7vtnD9ibjzFgg02bKW5tBTr0F4vVUzdP/lznKAN3oyrkLp/j2
X-Gm-Gg: AZFdTZcly/RGjXuNX47W+3eMiSnYykLlVGwatapeA8mLh3RLzM1hrCPnkHVE0EgfeYi
 GMiftHt5U2HTRL6gl0+KF3ItqZz1nrTZQ+orunH6StuIk9KXdYiexPA3VwJwA8Gy7G2vWejzGPe
 Hdw7LLH/ZHBfzkTaDL/HJRPDgjMtTpEXtd6aw3rl2nPfr5SBK4AmYMIe2oLOxFR1uzxAYG4ZSiZ
 GDzF2AUO+PWtcxBE2nn0C1lVSvl9EJ2fcvB9VUI1dqt0sypZDNI3gpK9m3WdR0R5TRrSOxUW6AD
 I87r0yTI0vnI0lNcIFyQfdtzV83HNsa29SvRgs2EXHG9tqTewIBdGUhzVZoE9vjommTYwvHQQvr
 PsBnTROkRT0LFZGHmItlrtj67IgqcR8dA5RY=
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id
 ffacd0b85a97d-4abb18cbe2cmr72461019f8f.27.1796136805606; 
 Tue, 01 Dec 2026 06:53:25 -0800 (PST)
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id
 ffacd0b85a97d-4abb18cbe2cmr72460979f8f.27.1796136805188; 
 Tue, 01 Dec 2026 06:53:25 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm68457228f8f.56.2026.12.01.06.53.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:53:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:53:23 +0100
Message-Id: <DN9HCWJIXQP7.17U58MSTSPLVF@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 07/11] hw/usb/hcd-xhci-pci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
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
> xhci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-xhci-pci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-xhci-pci.c b/hw/usb/hcd-xhci-pci.c
> index a3615b2..0a642d2 100644
> --- a/hw/usb/hcd-xhci-pci.c
> +++ b/hw/usb/hcd-xhci-pci.c
> @@ -97,9 +97,9 @@ static bool xhci_pci_intr_mapping_conditional(XHCIState=
 *xhci)
>      return msix_enabled(pci_dev) || msi_enabled(pci_dev);
>  }
> =20
> -static void xhci_pci_reset(DeviceState *dev)
> +static void xhci_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    XHCIPciState *s =3D XHCI_PCI(dev);
> +    XHCIPciState *s =3D XHCI_PCI(obj);
> =20
>      device_cold_reset(DEVICE(&s->xhci));
>  }
> @@ -245,8 +245,9 @@ static void xhci_class_init(ObjectClass *klass, const=
 void *data)
>  {
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, xhci_pci_reset);
> +    rc->phases.hold =3D xhci_pci_reset_hold;
>      dc->vmsd    =3D &vmstate_xhci_pci;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>      k->realize      =3D usb_xhci_pci_realize;



