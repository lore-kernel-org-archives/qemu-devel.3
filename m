Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01630606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOqGmoP2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNdy-0007qN-PG; Tue, 01 Dec 2026 08:11:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNdt-0007mB-Fz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:11:34 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNdq-0005ZH-U7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:11:33 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11569853d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:11:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130689; cv=none;
 d=google.com; s=arc-20260327;
 b=GsQ1NkX47ZC5QDlsuFOUDaXBOQmUWNrteoQK2+dv3WYp9yeNeKz0aw7wdVhQI9rW6f
 ZOObmfxkmAI9s4sBVTDjAebe1iEOqW6PsgPIYudTljsidcr1l5fqe7Rm/J8+MA7Qox2r
 S+uiE8Oayx93y7XWDH5Cl3kQ7JbRiN0+FXSEseMw6Xcpa5l7JcIJ+R2YswdepwBxw2e4
 GlYgR2G8gcfcw4iPNAd0NMwDgkwuIDLr7OnvTfKMAXxhQttE/ZjrNQ8gMtENRR1bwaWl
 B4S7mmy3wJieupLW1GVnPddBPF53HOUcCkXJ/00IoUoTYLF+o941OoTZ151Indl4BJty
 DoUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 fh=8Jx98UX+nWQ8MHygeK+38Jay9uLAwi1MKrGZwTfCtMU=;
 b=NKUCi7wBaIjoxwfGYzf72V18jaBXOwTUiU102ccyv1e39/Z27tkCD6YVeBxw7MEpix
 /GocsEQ2VuRIA84E3qVlKXBCbd9lsmNJUvuCWpkZxY3Qcmi25Zb1zfysF89oFoHOPfXV
 cyOCf7ihere6v0cJ5De1u6uWceEsjDdK9sUqXSrDF3JFT1oHxaNpxnWQN5RmPp9eM/Nz
 tDtAge/kNXYuiUIySOb1UAx7ibX0umypMvf8DEWDEBVINVQFEvZfjBcuSRRQYtkb0//6
 guMXvonavzMvXRVMT6j6S6hNljYsUyWpclabdUHiRxBuPm+UA1xVBygBHoYRJlwxxl/N
 +Rtw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130689; x=1796735489; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 b=BOqGmoP2IACw/U/6PrWormpj1g4mo9PYr9RIeKZXpolS4LtQl+8Qn5BhlLChHPEea8
 hioUVIFVeC9A/jp0OnEAA5gcK84kw6TNyipJAfNY0dgJOR9S7arFfptMb5qMSpq3/Qm8
 nM1BKU2eWNgAy05VgoHwWhBIv0oP24uNDsZLFbLWz8SadsXYCRsV/MHsy8b6/WTVgIs6
 sFmAcZgBYNELBylgMQYv7FpBFZUU0ik3y3Dz6Iky9lcyKyUkZJn4rlEwEXqcZwYhDKF+
 FPyvcl20KNIyDLTj72afu1WCcbX4cwsnJrTqz1J3/3JYK7Lfb0WHX7ihaCs7N/TeQrL/
 GDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130689; x=1796735489;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 b=uFd4dnf/yLpCZSlk1ILTHUx1sfuv+M55jruyFamli5Io4Cyf4gZe8n9TExg3pkN7fo
 SYdNQh1T7i6YDqHfYu9NaDve5qJ1CDcyvgAc0QJAWsQpDD08/2mhtcfUGrJrWxi6VoPi
 vRsL1UDid3LPTWiBv+ua6q+gHnziUenIRPiDmUml7zK0Mgh9PTogHvNoLNn4zzxU2E6U
 5dp+hjHTLONLJ4m9ckfvNIgLXGaesW427Jn0PwtXv09rpz9GCr9WHd42B/AXyNWUPom4
 uDP9oMRXM2jw7UNunNsFgVCSxehu7THBlXJwski2LYYGxIlsZE0uxXikjBD0i7HcXjJV
 F5oA==
X-Gm-Message-State: APuU4Z+h46RLVOc34AF7Qaka9Is/HL3WpD4ac+tEGNaSozuVt300DI37
 tp0wQyJIWUqJkwbKqWAvOKxjZYMafThCYk1x05zRFBMHciEpzXg1WQPhw/Qma48M9xhqAoNlrHA
 MwqpiSvNeC3d8/xIsDm9zBk49P7PlxFk=
X-Gm-Gg: AZFdTZdxGr+KW751WOifA9wStTuV6+Pc8+f6PIRSSxcZ6ARyLoKmzrmhoLJH/Y55mtk
 KBU7X7ERFeXLaeEOsctIkJjS9dKj0syDfmj+J4rj349STkK/FqwEdvXRGY9wdjEpG46w3Hh81Zk
 CXMz1nrr/+KkxQ8bbtsRFqlaQm7CkYfxE2/EmfXSslBcHAgTPAAK8FjoEqLtiZ06ZrkmSOhNWlz
 vxj9kW6yoINnF9/mMXpxFmRqP/6LUiFOVrDQwKSIbh8qyOSQoeVDD96+V2jO8xl+7smLrAHs0v8
 PYgPSRczbH//H5odqzBALKMspN3jo68PxOG1BNQpiKvA2WaHPufcMdXHbyYHtVxZi1bdsuXyqZm
 k35dNS1irtUW+CQYLGkS4hf+FDlRQTpkfP35FIo0Kh5yl6fM8EYWMm995CxNgSHEzuiM=
X-Received: by 2002:a05:690e:438d:b0:67d:a676:262c with SMTP id
 956f58d0204a3-67df45165b1mr7804241d50.98.1796130688566; Tue, 01 Dec 2026
 05:11:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-1-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-1-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:11:17 +0800
X-Gm-Features: Aa3M54prL_ezgizBfDYlZQE451xT8zkaHFhg2Vl8EBRFD1W1wQEbTDDG4KyrtLU
Message-ID: <CAEUhbmWvnq2ac1Z4zhw4cUtiZY9mrJdfzzhHpdPHJ6YCb+rcwg@mail.gmail.com>
Subject: Re: [PATCH 1/7] hw/i2c/bcm2835_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> bcm2835_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/bcm2835_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

