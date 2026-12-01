Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAE7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lsft64A5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGX6-0007KF-Ag; Tue, 01 Dec 2026 00:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYGX4-0007Je-AN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:36:02 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYGX2-0006o2-7X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:36:01 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1373102f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103358; cv=none;
 d=google.com; s=arc-20260327;
 b=IlLVa8+3jAPVZKSDaxr7WLtgPSF9Du4ditAieCmhRseLWEKCS4yV65TocAY25SD+6A
 s5J77XveY2330KvEXjw79zSTDtD6dwFY2Jynpr1q9EEgNprs4nRFmgNQLSif2aQenZr4
 j+5l9jm7bY02SIOyTLF/oOefTvXgHigP8nRdu8/WtFrgfnAEGJVzUmjDCnf8OjExYI19
 kTee27UF5WD4Oy5we6SVtFg/vtzAuPthk7adBa46xcCYgTXW3InGP8m09CafX4YLFTOQ
 9yx/AFq9NqNRIpK1ze1qE3RMlmXIrU/3y/nXpiZopT3oM/Lr2elDO2S1EmxDZxz+hfpQ
 6Xiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=MxmCxqoIPoS2X9h2YbC1SnW0tEtcnMkEeIWneTKxzow=;
 fh=fKqQta+Vd50eTdZdK6TmdpgZL6WwFVJneZZQECtpbyQ=;
 b=go/FRNmtDO+JKcfNYwp9AXBiJVvcTp+XrqBtTe/p/s9LsQiUxBTSnrJxyuz8HXyXUR
 RqzjDyOMaefjPArW1rNae7Ah+uB5AZoIyXanC5R8cF4Z3pSpcQpGu7NTqb+/o9wY03ku
 30DNZ0egZB9agzteKHmU6KR0SWzaWFWRZ7AroVnf8fYp3E0CVQvr7+pUKkZEAInzVdSe
 koMEf+B+KRv0XcWdXAbzRHuSZ6mOlgmyirkrd5gQQ4Muxc3jxYJHENMXQcJ422OAJxkT
 jXyMnbQ/VdSwbpExePXMZ+woBo0Ldv7TUo9dL7NEyZixBIimDA4p8s7xUTZSqsHyBxdO
 67aw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796103358; x=1796708158; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MxmCxqoIPoS2X9h2YbC1SnW0tEtcnMkEeIWneTKxzow=;
 b=lsft64A5LdDXSZrYVbmAO9UxhyUnnCCOImczzBClPH6LIqfOC20+2dfsJxWQR/GFYy
 mEQtjGby3ClLxNez/Ax5z8JAuHz0rBfYL1TvnLj9+OPAcgFMjZXvEYfM0n2Gw0NJvMCp
 D/isSzFmNrWQnqmRyCjnHhDXewTyExyfzS1VaNbLKSgSSLXWTKy6LgQq0mGhbOPjBXS0
 sHZKj2UJTWrXnPvlUIFljJKDy1s6iEyS5hBGGc/5V5Z/iXF4lQ71UaBC0YM1RxuF8YlK
 BcsBt6g2pjewnuW80nO3GN+lTF04sbsWyPfWkEhrHuxGF1IoYA3bwNvxn4v2HDARUUkE
 di5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796103358; x=1796708158;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MxmCxqoIPoS2X9h2YbC1SnW0tEtcnMkEeIWneTKxzow=;
 b=W7q/MhNbhtzdavceJ5Ut5Oj182OhkQ+kN4WTGjV2FGnlsZkoLmaxSPSrwm1J/yZR/N
 vi0Af/6i/VBRAiF8tHy/jA/64yggnZ4xYlRctRxRsRtLagRQVGXEChsrtxmjQFB5B8LO
 SnnzNjlHAsIOWgiUltoDLv/PzbUOSn5jdPJ2e17W/q0GEfPkMnmw0pVQvv9rlTpzm2lh
 k2F0vbd24ChwygJpFMnTYAMCL4JTcvub3KE2m5//UjjkDmAUyQGd8j7f/CDB7kUiDsRW
 p33fRqzRh4lQEJ2QvWkKaTYD3T3vW2PQy3VtHUYKfKrE8Dsn31TV36WZyhKMrh/XYskL
 WNRQ==
X-Gm-Message-State: APuU4Z+ShAvaRPqH/RANj4yebvuDBwzxC1U8nZoclwQP+LXul3tlB4uW
 W87OHydlfcc1TXhfvytxj8HeQwJ8rBvqi1NSDBQ1ul+lihtKc+Vjt80HIGnjtJer/ehRkvdh/kn
 v5KwrOSLjL56QKaxrY2bcWdeakK5OhrIawLZAWphq7A==
X-Gm-Gg: AZFdTZe3om6NbmidNSaEWOgbLOdBWbJMG0QW57cMgyxC9RW90vEz3p2/z25YgzyuSJR
 o/XiExdbJgqHiM4l7zEnzVN90Pe8Q6Sr6m4/mbRY2GtfII0TEkqqX+EG3tStHAUqlYA4L/zV+fF
 3oM6JWM3YRhDPemEU+0cwqp5tk5N+Ibt4dOzcYc6wUJQjmkkp/BGoWMUst5pjt6eNl9F2dz8Xb0
 5I6IPM0lIrJAl46Ab8Z7zBtmskTb4EBHlOPPPoqzhalA4dlqDQfV7hdBFOBO7Yj2tNLhZuBFV5v
 HrTJ1kwrdpkmVFzEKWzZzjYPTLVEFhFeSXWLlQrqpna01YoOi/+BcwUnNaqyxgj6UixQoNCzJjy
 3SURodwcaVGns/n7SOdMfRW2sIlTsZEMyhpMj+RH/rG+ZrUdaXgdlk/iD7Zhr28MwhbR+N9q8gU
 2IQ7k7Fn/uqS9lkRx7TuHr9o38pOftXwbq7JrSBWVhT2fUee+yObteYWEbfOe1YeiwBgQwblPxY
 l7t5UwsG/EXO3qOSDupyl6KRnXaT55ZpruMUpkAiFU=
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id
 5b1f17b1804b1-4bb88786ddemr652565255e9.0.1796103358254; Mon, 30 Nov 2026
 21:35:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <fa3f85c9-376a-4677-8755-5f846e5ad84a@oss.qualcomm.com>
In-Reply-To: <fa3f85c9-376a-4677-8755-5f846e5ad84a@oss.qualcomm.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Tue, 1 Dec 2026 07:35:32 +0200
X-Gm-Features: Aa3M54rxaLQ_qeH0NOmpxgE9oPG5l9SqRU0YhTHpp5Wssa8mH9S7dh39LygYvLE
Message-ID: <CAAjaMXYrd17HC5k5hayWRhynAT7Neq-RpeCpFFry4v2OBjjxYA@mail.gmail.com>
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 7:24=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 30/11/26 14:07, Manos Pitsidianakis wrote:
> > VIRTIO spec says:
> >
> >     VIRTIO_CONSOLE_PORT_NAME (7)
> >
> >        Sent by the device to give a tag to the port. This control comma=
nd is immediately followed by the UTF-8 name of the port for identification=
 within the guest (without a NUL terminator).
> >
> >    -  Section 5.3.6.2 Multiport Device Operation
> >
>
> I adapted style as:
>
>      hw/virtio/virtio-console: skip NUL terminator in port name
>
>      VIRTIO spec says:
>
>         VIRTIO_CONSOLE_PORT_NAME (7)
>
>            Sent by the device to give a tag to the port. This control
>            command is immediately followed by the UTF-8 name of the
>            port for identification within the guest (without a NUL
>            terminator).
>
>        -  Section 5.3.6.2 Multiport Device Operation
>
> but then I wondered about guest drivers already running and
> being migrated, would that confuse them? We could confirm
> extending tests/qtest/virtio-serial-test.c coverage.
>
> Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property for
> port discovery in guests")
>
> > Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> > ---
> >   hw/char/virtio-serial-bus.c | 3 +--
> >   1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
> > index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed=
840f2f0eb0bd47629 100644
> > --- a/hw/char/virtio-serial-bus.c
> > +++ b/hw/char/virtio-serial-bus.c
> > @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *=
vser,
>
> Local var to have one single strlen call?
>
>    size_t name_len =3D strlen(port->name);
>
>    ...
>    buffer_len =3D sizeof(cpkt) + name_len;
>
> >               virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME)=
;
> >               virtio_stw_p(vdev, &cpkt.value, 1);
> >
> > -            buffer_len =3D sizeof(cpkt) + strlen(port->name) + 1;
> > +            buffer_len =3D sizeof(cpkt) + strlen(port->name);
> >               buffer =3D g_malloc(buffer_len);
> >
> >               memcpy(buffer, &cpkt, sizeof(cpkt));
> >               memcpy(buffer + sizeof(cpkt), port->name, strlen(port->na=
me));
> > -            buffer[buffer_len - 1] =3D 0;
>
> We rather strpadcpy() which makes intent explicit:
>
>    strpadcpy(buffer + sizeof(cpkt), name_len, port->name, '\0');
>
> >
> >               send_control_msg(vser, buffer, buffer_len);
> >               g_free(buffer);
> >
> > ---
> > base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> > change-id: 20261130-fix-virtio-console-port-name-32be73542009
>
> Reviewed-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>

Thanks Phil!

I purposefully kept the patch diff as small as possible because I just
wanted to fix the bug and avoid any bikeshedding on refactoring. It's
probably better to shape up the code in a different patch.

>

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

