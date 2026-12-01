Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D26606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgVxiS4+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM1C-0003UZ-TQ; Tue, 01 Dec 2026 06:27:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYM19-0003TK-Tn
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:27:27 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYM17-0008RU-Sl
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:27:27 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso103882105e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796124444; x=1796729244; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:to:from:date:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MAUoTK/Lx1DSITSFuFtyiYv2a3/oz0v6bgok/EjWrE8=;
 b=tgVxiS4+qumjFZZLcvMBHeSjY43z1evaUivBIoG/Rg7TYSZ6XNLJqtdw5mo5eOCSs+
 7zE5gnPAAWxNGrr9Ccvx6kq4q6sVYgnXwwqzpo/cZDkX6HU3bnkHzwusexgLArYhYYyL
 QRU0rhtDzMYuUcfewackHjAwG/50tUn6HOv2qKwj88pbxnH6lR6kiotcpnQ5YvF3vUyN
 1vGYnNZ7RhBAMIo/IGhaB4TAlXgiGVDDWzgdogFjStGNTxAmR0i5lMP5ncnCZ28p0r+S
 B7o8jgp3c7+1CbdwvTXoKNfYGD8bhEbYFYxB90qOyRwj76kkwyK2O9ls2wzMKYr7/4Zs
 s56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124444; x=1796729244;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MAUoTK/Lx1DSITSFuFtyiYv2a3/oz0v6bgok/EjWrE8=;
 b=TkKFKG12wN12Tw6ilvyGyPdqNmVPkPTN1Kdelop+YKfoMEaDt3+ENM6W9vhJH5/tyF
 3+ZQa8JhcU/dESqHMRJR0EaFUzvzLqLYjr/j8c5//diJ8egblrIvDQrgyxXsn8QBvAqe
 JPkRaDlmoiSdx2uiQdndKft+z4iL5UYy/rB0Jo/qb0jBsHYdHk4TFnsO0bwyKBbZdQ1q
 ZWvfRs84NBViOwnZiMvzrYTJOR1eU8fjUN4NNEGYGCLO5Zpe+GYqenK3n4ha2Hmvc6dB
 AJz+MS47FBdZfqjOy4HDJJKH9MOL7VQE9cSUDNrt3GE1FixPvdGgXl6RX2cy/wL40nZP
 XDiQ==
X-Gm-Message-State: APuU4Z9/Pq8ZipwM4P4vcsHu8E6wEIwimAsJtGfwOUiZlWu8FsMZKj86
 FAwa3qpK3qFOQwwdC7xsA2ITgLdArPsCheVlRIjjTk7vxgSzE72D8VQWv3vzMQ==
X-Gm-Gg: AZFdTZfB7cRfnm/Jw9/agH8lWvhYsFlvEkQUnbKYxzk44H7d0t7cMBKWFhqXOkdJtl8
 /mX0IOl1ibC2EZXf5gyIVXkoO8IF1KBq9oP8iQ0lHZK/QsS5Q3hGSilmT1wMrqqqDqe+whF/kvp
 EzMRDCNLCjLNj9tcXpIbnFGdctiEnMe2+dvS2NqXeNtCpywSXswui9Nj6KzhUf7enieBNf9ZoCW
 h7PQt6VcaVz+VNKPa4BRrFQETSUVKy/+u1Nq2WbagEx8tHUShTCwkM0KvSg7/4521+p9Q44Eyht
 qfm1Pq5AZ8JNvEAqBM+uKn4M1oRkO7p9NAJ5h9NcikJJyga1T3yE0TCZLSMFime7Ac7biYWVuFz
 YyXOiYZyub/tY+0Y6YSOUcETVij61rmOqEoOkDwAy40tUdo4dY3Tnn+GPlcTozyqDJjTFZNjL2l
 68egaciBota24O7Qf4H6vk+xT3JZHzAfsJhQa8J6/j9bS59dPH4EMMHe8Y8LL5Z3rFeCX0RdRCz
 t8qU5oo+gD2uwAzadlK5EY41hx+SZCwppqbiGqLKCL1Pjny8FpsCk7Gs8vAxorb22i7r1ZUE9f3
 mkDNu9tWKGOXIqlCYRE0105jiZ7+fKujR3TrSeVTNezimCwUjhu2z7LD
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bb88804c5fmr908959965e9.11.1796124444141; 
 Tue, 01 Dec 2026 03:27:24 -0800 (PST)
Received: from ehlo.thunderbird.net ([62.214.191.67])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm831912525e9.0.2026.12.01.03.27.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 03:27:23 -0800 (PST)
Date: Tue, 01 Dec 2026 11:25:56 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org,
 =?ISO-8859-1?Q?Oscar_Alejandro_S=E1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: Re: [PATCH 5/5] hw/watchdog/wdt_imx2: Convert to Resettable interface
In-Reply-To: <20261130-watchdog-resettable-v1-5-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-5-e6616b35ad64@gmail.com>
Message-ID: <AE7A131D-5C04-4626-BC2B-9C9F2C6A7183@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 30=2E November 2026 11:20:43 UTC schrieb "Oscar Alejandro S=C3=A1nchez =
Lucero" <aleszlucero@gmail=2Ecom>:
>Replace the deprecated device_class_set_legacy_reset() with the
>Resettable interface by implementing the hold phase in
>imx2_wdt_reset_hold()=2E
>
>Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail=2Ec=
om>
>---
> hw/watchdog/wdt_imx2=2Ec | 7 ++++---
> 1 file changed, 4 insertions(+), 3 deletions(-)
>
>diff --git a/hw/watchdog/wdt_imx2=2Ec b/hw/watchdog/wdt_imx2=2Ec
>index b4196de=2E=2Ee526c34 100644
>--- a/hw/watchdog/wdt_imx2=2Ec
>+++ b/hw/watchdog/wdt_imx2=2Ec
>@@ -43,9 +43,9 @@ static void imx2_wdt_expired(void *opaque)
>     }
> }
>=20
>-static void imx2_wdt_reset(DeviceState *dev)
>+static void imx2_wdt_reset_hold(Object *obj, ResetType type)
> {
>-    IMX2WdtState *s =3D IMX2_WDT(dev);
>+    IMX2WdtState *s =3D IMX2_WDT(obj);
>=20
>     ptimer_transaction_begin(s->timer);
>     ptimer_stop(s->timer);
>@@ -301,10 +301,11 @@ static const Property imx2_wdt_properties[] =3D {
> static void imx2_wdt_class_init(ObjectClass *klass, const void *data)
> {
>     DeviceClass *dc =3D DEVICE_CLASS(klass);
>+    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>=20
>     device_class_set_props(dc, imx2_wdt_properties);
>     dc->realize =3D imx2_wdt_realize;
>-    device_class_set_legacy_reset(dc, imx2_wdt_reset);
>+    rc->phases=2Ehold =3D imx2_wdt_reset_hold;
>     dc->vmsd =3D &vmstate_imx2_wdt;
>     dc->desc =3D "i=2EMX2 watchdog timer";
>     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
>

Some state is preserved across warm resets, but this can be dealt with lat=
er=2E Let's focus on the mechanical change for now to retire the old interf=
ace=2E So:

Reviewed-by: Bernhard Beschow <shentey@gmail=2Ecom>

