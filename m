Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77494606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lu0Mzv3X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHrz-0007AW-AT; Tue, 01 Dec 2026 02:01:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrY-0006v6-9R
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:01:24 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHrW-0008Vo-5X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:01:15 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-677bc4704cbso13261356d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:01:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108473; cv=none;
 d=google.com; s=arc-20260327;
 b=jpa2Jc6B6RKSDlGxTYcul78Ea3glYiMk0MPrHyep96zJDqxUhnFQmzZoXb6tyHztn6
 FdM2eiwb3TsGaKYojJPl6zFoCX8yt2+OW/ZxpK4VsbL7t1HQrRTkp2+xlh8EK3DGdnfZ
 bfhIOKq7Gg+dDQGRH7P05K3kFCfnuEwdYTa9Ibuqgx9dZ5tkp6VhD+Fie3zhr0d+li+W
 nuniQPJTRuYXxLx3fKYcokyfZVb5C8tJNgAfhev3vyfeyUbNOg5CexQREMG2rrocNUm7
 l4hR0qrzo4hS156EAR5ade9UzkyR2AQui8EdmJP3DcC3fhDp7DGWv2EhrITNf82igBhS
 r61A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zTKhjuXkiRLxYk/CNEhwakwN+7UHsRIKusYr81nEKsk=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=Y/RCLDmk7wzOjePIzk3KlVBqBmFA/TYYOciwMwsCQPNcD0sKTiSRiDSKnegouyz5ZE
 FRDv4x474p4ISZtm65c4sq0QsWB1VtJCWkbEXTDnH/c0b6YBzhjGwaCUyznqzbaPzqnP
 2iOx8By7PuuotZKJYD2fE4FGLmEzVlxT8pRhoVeNZKLPo1bEkJOPrw1DaKhK+gB7auuI
 cc8m6KjxDvRmcPfRoSJvMzC4xAd1z8EPKeEgg0lpHchAEwbwukSMDYA5Vihzne4TgQcU
 qiLd7zzKrTlDAMx/3QOOllTFcZzKLttMrpAXn5eoS0S+0CHMR7YjzGeo8FG2JyshgD07
 ibjw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108473; x=1796713273; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zTKhjuXkiRLxYk/CNEhwakwN+7UHsRIKusYr81nEKsk=;
 b=Lu0Mzv3XujlTNrEEZ10jhCqcvAhD3M5SXqvRJWsBlKPEEZXADUqRxc2cBToNwrlgzH
 fHvLR4YVhAVNGGeFLln1RN3a8N+m0vvJVgecYyeXJm3/bgXsGO8DmEKnfqFe34NnPxwe
 lyyk+DSJQH9SeXIIne7vxF+5tJUdqN0VqpsV9t3uI8brp53L1jBLZwuA8q3p0GvsBIJ1
 pdGsDCkynxhra7HQcur3khHW9z/YdgzSb6YW0FX58EkUjfUDqmUsfQRO5s3HKxfL4pl9
 6Srd2SWpqxVzvAAdMY0foEdpBDEEa44vFu1/85Tf8GH/mUbH8gFmuAmoBmGpYWZkz3p7
 ObXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108473; x=1796713273;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zTKhjuXkiRLxYk/CNEhwakwN+7UHsRIKusYr81nEKsk=;
 b=o0SIm0jrB8Vusqjetckl8UbjM753Vmx5mM35bHejo1IffrC5i/stZYvV+fR+sySRTu
 V+ffsPpLbFEJDurq3Svp/ACgzBBk33Q4arMQZCg0njY3sOnICjp6r+E6BV7M/+Fgm0c8
 /VSuAOjnFBJNxGmyVrbx+t9UntC7Y8LmrH3e2TV5acF5ksEe/VlYwpN8yyDWazyvQlKT
 OU3zup2eJxhj80c0nOO7wqVJ/vkf3oSmEZWylMqVsurHYzrB8bQT7ghnq9G0oDyGG4Qv
 Liu9cwVvz1OfnFglTcS3TkcyGErmdNEjTuvyolYsMGP1UBsWXvQlxJ8G/+INgg+8hWMy
 73+g==
X-Gm-Message-State: APuU4Z9D2YkhA+e/DSBG/wpZhlZzZdsmoNxB9wbMIa4M79LPmzQhegD2
 IG+5DqFyatnk4a3Fexz14LRVv45kfjWi6ZnaH1GebnP9u9Dnee5UK22Udn68iQz2kPrd9SxLUFd
 4ANvCMUVeuzsbOatjIoX3ba35QcPMHQg=
X-Gm-Gg: AZFdTZcdgcbhtj1VliIF/kDCNNLUoOVj2gMtdJN/sFyhH2PtfJ486+PHRKdj8N0k6Qq
 gvXAd9nZP3Kvsm7PXMLV1iaUp1LPHFXEGtltBWympCR2BXzmshQXkjGW1Lb2Pp8MFA89MEEpqKr
 HOj5C9hvfJIJgyemfJA5Zh3wejAPJrC3GBfROOS+XkZ7ZZuisIVeP3EsVG7ugf2u6rfE8Mw4P0+
 +tW9IK8Aqgag0ky/KILtXdOlk5156imCHANyujrDEWqlRRKx/ziLEQrmpupCuWve2X6J1tPloaJ
 dg5uLL7B1xmkoaBsu20R91839emZQFIg0x8QZU6UZYej6izT8lsphG0y2eDQ2Syxf1xOEwEgyYH
 HrxUeXZMX9Burf3iIU+ZetNN04lR0OSXF/zwTgRmmY13HbmzcQdwxHYEJtFtpQt3d3uGYRF0=
X-Received: by 2002:a05:690e:130b:b0:67d:c106:bb72 with SMTP id
 956f58d0204a3-67e324d2738mr9048771d50.117.1796108472950; Mon, 30 Nov 2026
 23:01:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-3-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-3-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:01:00 +0800
X-Gm-Features: Aa3M54pu8MmZkD4YKdA9bVVqAOKt9f3JogZm4YOBxnzN0cl9q6RlpIj2-BmbhwI
Message-ID: <CAEUhbmVxd9XJceyUCfe5oM2tQzrN6Q3Tnj_h3=smBDtF7z8ZZA@mail.gmail.com>
Subject: Re: [PATCH 3/9] hw/scsi/lasi_ncr710: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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

On Mon, Nov 30, 2026 at 1:15=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/lasi_ncr710.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

