Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9465C606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BivapFUj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZFY1Y3vN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1Ty-0001p7-BX; Mon, 30 Nov 2026 08:31:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xY1Tu-0001n4-Om
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:31:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xY1Tt-0002BX-46
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:31:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796045503;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=v8qcTjeSq+ayLJcJ1skbuitLmf56LYwQ8nS6r8zEdQg=;
 b=BivapFUjLvhG6sn98pzlQH84UpScjnoWpu+KIUyRNwtkeESawe2qPU0hPIcFi1rBrne+f9
 gupayWaxukdNHA3am5wJaLvjMzkiJgBlXHNOKoCMcdjhFyagU6WVdqMR+SCGJERkPdo/MR
 RYY+Innw34FmlIAKPXGkmoHTG+Uzj0Y=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-63-gpvVEM3SCld_y_h_oPQ-1; Mon, 30 Nov 2026 13:31:41 +0000
X-MC-Unique: 63-gpvVEM3SCld_y_h_oPQ-1
X-Mimecast-MFC-AGG-ID: 63-gpvVEM3SCld_y_h_oPQ_1796045500
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c49df8fe86eso748602166b.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796045500; x=1796650300; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v8qcTjeSq+ayLJcJ1skbuitLmf56LYwQ8nS6r8zEdQg=;
 b=ZFY1Y3vNQhZEPiAKQpPjssOM1Ks3Q431M5BAnDedUZ7L3GdbefQ+mJ5FL4+Fg2hRg+
 QnONFAZK0CdxiKyve0ivDfv/rylGREP49X3YEsAZjfYWKWXQt1TFupgtViC+KXvVE5kv
 bJ5Ur7z/Mkz6+LuciOyaEHoYvPiL4XQD3z/++Do0aUujTmn2eO9ih+L8n5Y6AWR/Y8mr
 Hpqd4JH4O+ZXZS9vqNaG4xAkwGS/Rxhm8lquth9uUy3ewaUsaDd25BGtJN/XcBChex20
 YhDzCBqiFamwwW9+C69cyVe1TBpOOJzlv4w0IoqAiNecWf2I420N0v/mI7i3u4/+zH43
 cB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045500; x=1796650300;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v8qcTjeSq+ayLJcJ1skbuitLmf56LYwQ8nS6r8zEdQg=;
 b=tJY31lIVTslGP1qTHfdJs6dO8z19h7NR9DTunmwkhNotui7Cdm162DypXGy9GK3KnL
 6gMoRelLAL0Jc2644D5kSDkByXbSDUBsdwApyvK+FTegtoyTEmaEvJ83P/ZD1GU2dXCO
 xr4vuAM3qY7ql3O4f7+gH0TQZ2tZ2DE2mVIA6mUa7jl/JXC8XMUorv8nTOQ7DeA59KYN
 RzYP2SaKhCWbbyDod+IjBP3l6SeOdfCduKXSAYE4pIX5TzGKZZvzFwPFR+hcqLSvkOZK
 CPT1XCTuLzIqraBP/602fLZePLaIRmk05n5T0SoRvhUrFNcGz91s+C7hsOpIJqzr1byN
 Xl2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHnlnk6yt0sHz+iVhH+rLDAVFiAl7JPEsO3b//qvkV0DMjRdzClQBtcuwbJiYfyiITUWQVuogAtx+4T@nongnu.org
X-Gm-Message-State: APuU4Z/3FODJjTALESs2r6WemxwSp2kmDEm7Ju+BxQbpmrCawWNnCoDX
 C7Rgm/Gu4g/iXLAajzvLCKTovjOpPyv33DrGh3TXGL2MkfCX57/j+JbWmMeQs3jWdbWpfW7TrTq
 axx8cFSubv2cW/m1c2hLY5ElCLGnYZvauwzQ07ZPpmsxLaaVUD0GPeUcd
X-Gm-Gg: AZFdTZc6fFTTVId3SvEggLKmw0NBzUdQetVBE7Sk4sjmKhn89pqiioc7ly/utFrS4Rq
 NtNvXFncXNxeJ6ShiNRqxiWTowZB3In57+ofxex8SAQCilvS1KfDA5IXVRE1IbchhTFkTQnEyhn
 IMLyB+xVkQJlEqI6fO5Nam4naX8BUnJvhHXQ6f9uFk3h6xLf7Tp4PM1wSddzJ4rhw+LpyoK7e7k
 17PGUfKDKK/IY/vr+rJm7kkYealhhVnFaZkcu565Oq86Rg4kJNlhQxiWTHWxkpJvE+Kuh1Qpbao
 WIvIUeFxD52ai4x/xepsbDy2JXqqFrmCu3xR+kNbEOFJ4Zqil4fOBAipLWac+RJuq/Nh5E5TSkg
 7XWeTiHgCEyB6n+Mqb9Gl1kWryPeY8SKwk4k=
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id
 a640c23a62f3a-c513a4aea3bmr2568481566b.3.1796045500196; 
 Mon, 30 Nov 2026 05:31:40 -0800 (PST)
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id
 a640c23a62f3a-c513a4aea3bmr2568476866b.3.1796045499474; 
 Mon, 30 Nov 2026 05:31:39 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm65227681f8f.2.2026.11.30.05.31.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:31:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 14:31:37 +0100
Message-Id: <DN8KZQZL4RB1.21IXQFUG3RC98@redhat.com>
Cc: <qemu-stable@nongnu.org>, "Laurent Vivier" <lvivier@redhat.com>, "Amit
 Shah" <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
From: "Tommaso Califano" <tcalifano@redhat.com>
To: "Manos Pitsidianakis" <manos.pitsidianakis@linaro.org>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
In-Reply-To: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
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

Hi,

The subject is not compliant with QEMU commit style: it should be
'hw/char/virtio-serial-bus' instead of 'virtio-console'.

> VIRTIO spec says:
>
>    VIRTIO_CONSOLE_PORT_NAME (7)
>
>       Sent by the device to give a tag to the port. This control command =
is immediately followed by the UTF-8 name of the port for identification wi=
thin the guest (without a NUL terminator).

Please wrap the paragraph, lines should not be longer than 76
characters.

>
>   -  Section 5.3.6.2 Multiport Device Operation
>

Fixes Tag?

> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
>  hw/char/virtio-serial-bus.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
> index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed84=
0f2f0eb0bd47629 100644
> --- a/hw/char/virtio-serial-bus.c
> +++ b/hw/char/virtio-serial-bus.c
> @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *vs=
er,
>              virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
>              virtio_stw_p(vdev, &cpkt.value, 1);
> =20
> -            buffer_len =3D sizeof(cpkt) + strlen(port->name) + 1;
> +            buffer_len =3D sizeof(cpkt) + strlen(port->name);
>              buffer =3D g_malloc(buffer_len);
> =20
>              memcpy(buffer, &cpkt, sizeof(cpkt));
>              memcpy(buffer + sizeof(cpkt), port->name, strlen(port->name)=
);
> -            buffer[buffer_len - 1] =3D 0;
> =20
>              send_control_msg(vser, buffer, buffer_len);
>              g_free(buffer);
>
> ---
> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> change-id: 20261130-fix-virtio-console-port-name-32be73542009
>
> Best regards,

Best regards,
Tommaso

