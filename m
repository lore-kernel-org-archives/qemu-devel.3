Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD26606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkjupyR7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeUMG-00044l-Kp; Fri, 18 Dec 2026 04:34:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeUMB-00043m-SC
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:34:32 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeUM9-00026g-Vz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:34:31 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so232244066b.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 01:34:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586468; cv=none;
 d=google.com; s=arc-20260327;
 b=IJGPSCtZY4IhHIjldbzEYRxLTDNCMMVGjIp2nmr57RDPM1z5kshU97ejM3rZw/oifd
 CemQBrJ8B+6Ga95U1NqAQxTcmLra1h78/4nQKjMEExQfU31LnGmnrIa+lkOPCgdG/mVX
 zEUgP+IM/vOj7BQ0+6CKczgaYkTY7phUdTSdu0erSOiRTjfvWyZcs6Uax4GWO54BK3Ap
 qNI36WDMndD/jLWeRAMicIGfUsJ4p+h0VU1++WCUSbbpQ2KNWp0c/lnLO6N4Nl4IIFDk
 hyAun3VL1IqZDfRFQt/QnWwPL5g225cjGlyYBzEOT5kIdfa7nETjfYNK9gQOa5bYQpCx
 ZigA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JxBhUucXQVYUzvoGYOpRd6ATkFdDbpH81Bvx3HPCwqg=;
 fh=GKTwsqkGlXGix63ZXsZoRgTRmWdZaQfhw1c73ZozILM=;
 b=d28n4MtllCI+/OfZiRxLhTgRRxPlH9GlHFrKIl8A/muyHxrCYkpKXwlIlGY+f/RITz
 V3EYC51vBRvoc18YQ8jMmLluNhR2jQMNTs7+IE8a4OITCKNY8s3ATgh4N2yvngybsl/d
 i6iyBlVTwG4iXXfl6Z+OoCOqyqUnOMcAalRsIkWVpQDpqf1N2p16DZAlLI6TvLIl3yqe
 A9hpckAq4iFjxX4pW8Ch8xJY9FsTwtDSVIr5L2ppwTsmz96U1C3Ci3xPOYk3CONuoeUX
 C0cDID+RL84GuVNUpzu6oCBucMuEoHn56VtCZxcCBwE7Ha7fB/hjUGaf1abdxMIWUhHL
 z/rg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797586468; x=1798191268; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JxBhUucXQVYUzvoGYOpRd6ATkFdDbpH81Bvx3HPCwqg=;
 b=vkjupyR7N2A19tz+Xk8ZD4G79Pq1In6gXxS7/P5uICNfRGrF3S5rIq6OBL1wZxdilu
 T3EK7r132lghP/tDkf4vozuMniqjeGXQCOKlYpPwp88QeWv+S7S5uh6fQKt1GL3b8cQN
 onEUEpnUA0+UKELGfzoAjewB8++OM9EHxKZQH8Ln8BqEPvcl8zyDU8UUBJb+KMRW/dnA
 oTObTVKrpksgUwWckm6oaQijhMwNxFyx0hETGr/CZ05j3w9DMGcAFHBfAWnJytf5R8Ib
 1ghuzgwFKQttAqp5llFa+EeHOqH6AnFTLxyVrfggsXqYhfsSaiyjh6Cd6+TZ/vGesupe
 SUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797586468; x=1798191268;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JxBhUucXQVYUzvoGYOpRd6ATkFdDbpH81Bvx3HPCwqg=;
 b=wJC+GNqF8XbujEi53wOOBFTl462LoFaRRfMUG9kFXfMhEmvvWcygOBGO4JQ09swqE6
 CemRd/fVLvNRd8uyH4WnP+zXddOjKOQP5MDiMWTjVmUv+7z16qByj75HKqZGWPOEXZTj
 5vOeQD5HfYgubF7rPL6fD5WB6A5v5r3vufnB/ho7Zu/8PoIYEqGYv7tIlPXX1gvbwCq8
 EmIZELJtCzmZ/XUAcQxgY3PqoxiTMWkyugzpOYWPyN7w9js3bVzqVlqXfrjSJe4HJ+mt
 7ZbXYjo58JtINrnLC20PHg8M/W0O37wO9yqSJ8U6oSuqzWmqaPKiWMarENGHI6md4aJb
 dMYw==
X-Gm-Message-State: AB4q+uGgPTV/uoZticwzUKNhWipgWAjot0kV2mmVIRPSIOp4Nr1bQsLm
 hG6M7vdY+EKsnbldCgGFpXKFaox6zn42gcFlf8lC/mHj+i8TEYWO/LoW2Ht1z3IyGkasnRJG+fQ
 XhklBxoRqiL4X+7fih1AebvYfwWBIBaU=
X-Gm-Gg: AZFdTZfOCEmMPM9OI1VIAL1Z9pXfN7Piapk6Ynm/B3ljrwvBytNn1V9BQkj47atS7No
 2BZQu93auK1oM0qUlP+z+92D2aQ/UKJO8RXn/n8m0nFbjwuoggmD6KiRDIjpXZ11kPG0yDTDdYV
 nDvEmrJNCwMX6upgvt4fphVzfK0zMeINrOjCwNK3FKGcu18H/4qoqegQqRkr1oGchYFcAS/OuQ9
 EJIUYhhBamWKVIFigyzR96A4pTtHK1QGX8qRssuNfiA9J+yfiGIW55x8irZJiXUX3SjDHEVqpmc
 eZblBn5bOK9CS9w7cpjogNh5SnhG4pn8+5wTfN+E2bMzdtMcBjXKtMaLIBy1XcPtoWZ6WbcXZjT
 F3liNApTWPQUqYR3oxWneuNxcwroK2mXIgNEf1Bepz92hzMT9zZTTr+lz1msZa50EI2qXoVYtWr
 bri1uefuxi8AiKmzvTO5MfQiu7AKm8wTw=
X-Received: by 2002:a17:907:2d91:b0:c55:854c:3742 with SMTP id
 a640c23a62f3a-c56a3700bc2mr322378166b.22.1797586468045; Fri, 18 Dec 2026
 01:34:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218083956.76462-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261218083956.76462-1-philmd@oss.qualcomm.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 03:34:15 -0600
X-Gm-Features: Aa3M54r0UjrUClzW0-OPoYC1PO7To4vRv4xl_Xc14SOfL4lDmp8MLuO5fYYGnOM
Message-ID: <CAHDi9tqJ3qJi2=aFw+AeK6D-mc3suD40GPjPLKkp_Odr6Zo63w@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/xlnx-versal: Connect versal2 CRL to the SDMA and
 CANFD devices
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, Luc Michel <luc.michel@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Checked the QOM links and reset dispatch at runtime on amd-versal2-virt

All eight sdma 0 to 7 and four canfd 0 to 3 links under
/machine/xlnx-versal/crl
resolve to /machine/xlnx-versal/sdma 0 to 7 and
/machine/xlnx-versal/canfd 0 to 3

Writing 0 to clear the default reset value of 1 in RST_SDMA at 0xeb5e0338
 triggers device_cold_reset on /machine/xlnx-versal/sdma 0 to 7

Writing 0 to RST_CAN0 through RST_CAN3 at contiguous 32-bit offsets
0xeb5e0360 through
0xeb5e036c triggers device_cold_reset on /machine/xlnx-versal/canfd 0
to 3 respectively

The hardware mapping against AM028 itself was not verified

Best regards
Alejandro

Tested-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

El vie, 18 dic 2026 a la(s) 2:41=E2=80=AFa.m., Philippe Mathieu-Daud=C3=A9
(philmd@oss.qualcomm.com) escribi=C3=B3:
>
> The versal2 CRL has RST_SDMA and RST_CAN0..3 registers, but the
> SoC never linked the SDMA and CANFD devices to it, so their
> resets did nothing.
>
> Link the sdma[*] and canfd[*] children, and rename the CRL
> "can[*]" link to "canfd[*]" to match the SoC device names.
>
> Offsets are from AM028 (CRL Module). Mapping RST_CAN2/3 to
> canfd[2]/[3] and RST_SDMA to all eight sdma[*] is unconfirmed.
>
> CAN registers are register-API devices (mr->dev is NULL), so
> accesses while held in reset are not discarded.
>
> Fixes: 9401022bcddf ("hw/arm/xlnx-versal: reconnect the CRL to the other =
devices")
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  hw/arm/xlnx-versal.c      | 5 +++++
>  hw/misc/xlnx-versal-crl.c | 2 +-
>  2 files changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/hw/arm/xlnx-versal.c b/hw/arm/xlnx-versal.c
> index facf92b45cc6..59f1eb416590 100644
> --- a/hw/arm/xlnx-versal.c
> +++ b/hw/arm/xlnx-versal.c
> @@ -1693,6 +1693,11 @@ static inline void versal_create_crl(Versal *s)
>      crl_connect_dev_by_name(s, obj, "uart", map->num_uart);
>      crl_connect_dev_by_name(s, obj, "gem", num_gem);
>      crl_connect_dev_by_name(s, obj, "usb", map->num_usb);
> +    if (ver =3D=3D VERSAL_VER_VERSAL2) {
> +        crl_connect_dev_by_name(s, obj, map->zdma[1].name,
> +                                map->zdma[1].num_chan);
> +        crl_connect_dev_by_name(s, obj, "canfd", map->num_canfd);
> +    }
>
>      sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_abort);
>
> diff --git a/hw/misc/xlnx-versal-crl.c b/hw/misc/xlnx-versal-crl.c
> index af6bf912ad48..bf7befbabe1b 100644
> --- a/hw/misc/xlnx-versal-crl.c
> +++ b/hw/misc/xlnx-versal-crl.c
> @@ -746,7 +746,7 @@ static void versal2_crl_init(Object *obj)
>      }
>
>      for (i =3D 0; i < ARRAY_SIZE(s->cfg.can); ++i) {
> -        object_property_add_link(obj, "can[*]", TYPE_DEVICE,
> +        object_property_add_link(obj, "canfd[*]", TYPE_DEVICE,
>                                   (Object **)&s->cfg.can[i],
>                                   qdev_prop_allow_set_link_before_realize=
,
>                                   OBJ_PROP_LINK_STRONG);
> --
> 2.55.0
>
>

