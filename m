Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099AB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LWsObE04
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeUbj-0001mi-6C; Fri, 18 Dec 2026 04:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUbh-0001ls-6L
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:50:33 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUbf-0006xI-Hm
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:50:32 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b8d8ba0ee8so328547b3.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 01:50:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587430; cv=none;
 d=google.com; s=arc-20260327;
 b=IG4r85AtDzMAgZ5HWPHYQXjVfqgjXO4o6doLSEDJLzqMJQnTp7BA/2l3sHcG4ZM369
 MtL7hR7MH0Eow0husyMFTUiLgpSwsBMjJQdhgx37NlGUQnBcM1fEToeRUQ1UDqP8dP4R
 +weiLCLaHJv8CyPx/oEiWqp4ztDEM75TQz0pIfYQg+gL98r7yeW6/j5W0yhDOnUINLFB
 JGqSxarXehIkUdZTrPg/F59uglzz+IpTDXVjKpu6ktjDrMkGGpkVTbQW217WQHsLIHvG
 awTrD1ZS3PRiPvbC/agt5WbkogSRfaimn0gGSR8D0IGl6Pl6mUzaxo2pl5LAkxNtGV7P
 4TZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 fh=lZYV6cftVJS56jFYDJkTLjzEJrpnVq7YM2NogvVSHD8=;
 b=qJ5AzvdSCqAdadHMsiy1hJwgroy4+OxOAmV6xiP0zFzhlVkj1kfsBgdKs2HaDSJCru
 N48ppJTOFiNB7glSmzmpfjnwW96hBGzIOXw9pPHzsh4VGoOW0zL3SxNmE372BHzgyllR
 dSAbVBi0fm1qvxXqAg969nwYZ4dKl5WUQ7Wcv7Fx6+xe7ZNAPBi7LbLfuZ2OtvcdyZMk
 XzsLFrO2s9CtQ0n04gvspgTYtghWoHRZDH83wl6zOLq9OVx+h8qx3i9BdEC9Ah39rD77
 nq1nA0Dg3KU6ZuqdBqCZWoCIETEEwCGsqSBbDTgNVCaGU51MQT7Reul2hET3UPyxljHN
 sjyg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797587430; x=1798192230; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 b=LWsObE04KvU1cd0rGuaqwes2Ej6roCk1qajwvP5LP4/SWJNa0ITerbQRi2EKhtO0B/
 1BEpKtC+wNiRAPdypAIbRPNqXL+qrKfCOI/D6YyrWIaSaocoebj2yBYu1/Yc+AHmTCwQ
 Wt2niSJAHZIEFnyYydkkr0mi/QF9fWIVR2WPfgYGiAGC/IaXubeb5XcwZI/g/sPrGNNc
 AARBr1zBOogk0Wg1aoPLI1zSTXONRIyntqfn20G/J/LtvCBGR16QsXcpoJSWvuPGtCxq
 N9HSqxOJ7gZhgfXUzkxj8nHIb/zAT/AGC7EsYGlWUDTOViAEYP8MevBUGbMjFw5eRr37
 FvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587430; x=1798192230;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 b=Ia3VVCC3nweVFZgYxgeq7HrxoqXe/JmW1LgbZY2tPhBEexRQjuRlMaYC4Ta1WkKmTq
 Qb/dPLzTq+Bh3hRrLWhp07hScc33UBS0IhcPFvduGsoDH24BNsm6VwVEkLzEjguXF/zJ
 6s83dwmv4Jh1WLA0EhB3jPzrmArh9VTc9G/0rdQW6h67hSwvXnsqyo9dPT5i13D+kTEq
 bPTRaVNdFwKeHMUZMV4HLSZbwdEUvZHTqUyB+4JDPyul+d5ONjM3bcjY9lgMcW8Yp+az
 +Uy6bXiRANmfDD6/Wu+f0ApR5bbz4teZommz1g68xWzsdSXbcCJlerma5t8/JU4yK3V/
 cZzw==
X-Gm-Message-State: AB4q+uFFO15mwdBIzo01vwBOpHQH9ZlNfhQK1a1EzIHTV5q3OWnCk6Kw
 SYkacP4lQblSYAJi0i6gN1TcY4xvlONxiJcJ8KhK2ZazIJtKaAfIH1GUFpN/560Gk6JQlu3wW0X
 6bHX13zr2xhWkQ+bxslQBWDG9fgYe3BHhGL6h/5OgiQ==
X-Gm-Gg: AZFdTZdujlYruiZNYDHi8PThPTIyqrD2fDcZShCR0kHQujPzuOVDwC9syGjwC2u2VpA
 Vu/WMKmHfrELU5d2pSJhI4s6iiqmjwWnBxRbe6g630pb015vLmWdWGQrwx64tk4gQTP3F0qL2aK
 DiDcFTQlHUm4JvYDHhAV/KNcyE4uWgcc1CLg3hBGnw8tpT5Aqr1bcwmoL2J+0y8qNsectylRGFf
 vax0TetmZmC1wXBlOXuKfte1fgopwIaXoJetUiEemLxwvXNR074r+qVdCasreepKKvb7yjMlkiC
 J1XYMutuB/jVUMB72d+PqDMk6XjU/ZGSkxXLZzVVBYiml7C2NPhW7WLAq08J2G9Ctrd+i30KD89
 mDS4vDEvOCwGGeL+DtLEALFkT+ohgupzjsYV45UtxJVdcvrh78Q2FIAHH1Fequ7H9ChvxSi/Of5
 jyEFXIHsLjFBHWxGCwZb3Cy/wsKa6PKWoi/7kGQdgRAtZU6IBPrSJ8YqatUjzz/dc=
X-Received: by 2002:a05:690e:4804:b0:680:5852:e1f9 with SMTP id
 956f58d0204a3-680bd617a37mr1413141d50.99.1797587429970; Fri, 18 Dec 2026
 01:50:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218090732.91321-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261218090732.91321-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 09:50:18 +0000
X-Gm-Features: Aa3M54ql1tq4uWCP_yQfrIMhTGs-9hj766uB7NHXnO1Kw-lJE4aEMKfu1L1c7lc
Message-ID: <CAFEAcA8m_bynePw2m4HFpzDA4DDaSZUszsu8uDhFdPvm0Li4WQ@mail.gmail.com>
Subject: Re: [PATCH] hw/gpio/stm32l4x5_gpio: Keep external pin levels across
 reset
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Samuel Tardieu <sam@rfc1149.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 09:08, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The pins are driven from outside: a reset of the GPIO
> block does not disconnect them.
>
> Fixes: 1cdcfb6e936c ("hw/gpio: Implement STM32L4x5 GPIO")
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  hw/gpio/stm32l4x5_gpio.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/hw/gpio/stm32l4x5_gpio.c b/hw/gpio/stm32l4x5_gpio.c
> index e3e5bc46e77d..e0254ec79064 100644
> --- a/hw/gpio/stm32l4x5_gpio.c
> +++ b/hw/gpio/stm32l4x5_gpio.c
> @@ -87,8 +87,6 @@ static void stm32l4x5_gpio_reset_hold(Object *obj, Rese=
tType type)
>      s->afrh =3D 0x00000000;
>      s->ascr =3D 0x00000000;
>
> -    s->disconnected_pins =3D 0xFFFF;
> -    s->pins_connected_high =3D 0x0000;
>      update_gpio_idr(s);
>  }
>
> @@ -424,6 +422,8 @@ static void stm32l4x5_gpio_realize(DeviceState *dev, =
Error **errp)
>          error_setg(errp, "GPIO: clk input must be connected");
>          return;
>      }
> +    s->pins_connected_high =3D 0x0000;
> +    s->disconnected_pins =3D 0xFFFF;
>  }

Where's "outside", though? This is where QEMU not having
very well defined semantics for "reset" bites a bit. But
mostly we take "reset" to mean "machine was powered off and
on again", so the state should go back to what it was when
QEMU first started.

-- PMM

