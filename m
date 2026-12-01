Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330E8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuH2r4cT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNaL-0003dJ-Lw; Tue, 01 Dec 2026 08:07:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNaI-0003b4-NC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:50 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNaG-0002sf-Su
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:07:49 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67921b515a7so11910460d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:07:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130467; cv=none;
 d=google.com; s=arc-20260327;
 b=XW974qhZd7r+yPgCkHoDMSTVSBtT8+HWq/2IttcgAu7gm+lXQTarunzoi5ZcxKpNPa
 zTz+EJwJm20cKgvSRcgShdvQUh2esgFwGhod+ttkdrkEhGoJPBiqDF8u/D+hW/Y1SS9R
 N5/mwF27Uaaq/xLLullhwMZOkd8AcJZd9KAkBzUBMZIvDCR8yNf3fRuYZiULnhi+Az5Y
 nIU/mi32shDU36LuoTNMsEmjPd5YF6gX79jn2nIhuQi7PGgW2gUtxrJMjuzjByxD7/rq
 cF/wKy07wY1kbaUVUe3qLAxyuwyeYl6EjCgDzLEGbw3MLcmJANbDpDBjLFksoozItlpF
 YOHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iLexlWAwzOWjEdfRCDmN48ep7tw6DcHPXixv09aA6Ys=;
 fh=Fvxnz0h9F6aMe0z0fSf2qZfySn16+HXKJhmgkTzNX08=;
 b=R5BTzNMNOPeI2RSgy2otQA99n1/WMCboLLRKDI4BtY+pPHzUZfDbD5TDuRCIutvp99
 +Yy7yDiOQDCWJtYQD9JrO/TxOjJkrKDX8id+HN4YTqv1JlVdRKrLD8fCvI9CL7J5XQJX
 YGoQfgOvMu5in9d9fIgLV37UK28Zyxs/DRluEiSa952IKyBxyt51jRx95d1MJh79C9vi
 qLOku3buYS567JO0QMhhzxQrtuZC/Sag7DR3rLy4OcT9XfPwgNNZ4s+2FF3D0/lAcRz6
 9RDVDsjRlSVwK7hXSAKtH09Zq0/E4dvvcc7OdtGa6Wk4dMwxJ+68pjD4AxC6LbOipxnk
 b7Mw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130467; x=1796735267; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iLexlWAwzOWjEdfRCDmN48ep7tw6DcHPXixv09aA6Ys=;
 b=UuH2r4cTIt+uyaDYlYPv0kGIj3jotghav0cx/SbRQPoLyQpGd7vVDT1FbEHbTL5BZd
 UJVkqsaXn4on+/CInwob7KzEf7PtynvKtC1Qszr3aFwlWWNZX1nCm0XbtlhTxGW/bay2
 Vw1JYm50m3pp8naaeDsH+NFsdd0jFmKbTWbllBxVBwy7jXqXXaVeFZTNv1SmYGB8Zztb
 X/hwpfVnKe/Fhx9u9X5KBmQki2hJp0lE+Bra5USuXjz/Gg0RKuKz8T53CYyTh9hGQTEh
 TOLgDmSJ/C02JsEojrcj+Bz5nGDHvrP8NXb4QLXtQBEjvwMwZ34Aqdr01IeO4NOScce0
 Gabg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130467; x=1796735267;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iLexlWAwzOWjEdfRCDmN48ep7tw6DcHPXixv09aA6Ys=;
 b=IJPFEQirvFXtGIdm8vGRzbQpsJ5glsLQQXLgJ2dClpCPfTpZDWIwvfKbFXNalcPLW/
 xbbYAf4xVHVM9fi9fyWvMp7HMagACuraeyJtUNhp+caJTCjEMFxfScvdsYEl8ARJ0rIT
 +htC8xnQky/oF1+22wef+EHmsgukKlsplXNrTxEXLTNW4SVGsyT4iWdT0UV/iRgQvRWj
 u6xdbHc0R/v3ckoEgfCyVlcH0wCk8iw7b/MnGCfviIcXMeuLqB55yugh4Fj9c0urnFVv
 Vzv5CSF2Copt73avmLDFSeHbiNyMQYmYXR3R2DmE3X2TaBLmm50Ff0lN7exIabXq3w9T
 /sXQ==
X-Gm-Message-State: APuU4Z+TwxFTdVUNzZbNAAKSGH/rH+OqqMYXh2otVm/HT6zXZ5S2oYS/
 o7YPRWD7AdR3NqQkH7L1O93RMv/ZGcwqhiuffE8rnUH9nJw+1a8HanOlUSo0AzRdwkehTZtjPKt
 XM19xeAhIjPDI1dTYVl+8+dYlYQodn28LBzZKtHxk+A==
X-Gm-Gg: AZFdTZdP0Y1fk99WT9CAHPeBIB5PjVIyaexdxPoFiDIZN8VIwlo/dluNDM8COQo87HN
 eeAn1dAPzadsZxv8nwkliOll0FiSMRfRg3EWzJrHa5HGKSBXPmkdvntJt5mrM8e5DtzUEM53KJH
 cJzEelmIVeCF1t4/yilcd5S1cKhy6YcZ4AwKiEa+1SOdNA05dsu9jBvdxc3hQczBzsT4NnDnDtv
 tYZMqF3eW2h6GjksASFHtRU1nRvLU1WyQguCIdh2mXYZ44DTIA+tyusVUVvmaA4JIhCVi5kcJjh
 vpf+A6TfUkJ2mECuf1qs7n4Z/qqRET2vihlxR7wa7KMy1skcAAsYx4V0HKzBg9MrAr+ToY8v8II
 oRUqZ9ZgfzRjAz0A/g7zrAuvi3TNwSTitLKOBRIGzt9IOHiLT7VlReeQo1WwuyBZIk6o=
X-Received: by 2002:a05:690e:130c:b0:67d:d775:3307 with SMTP id
 956f58d0204a3-67df4493c44mr17272260d50.100.1796130467245; Tue, 01 Dec 2026
 05:07:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
 <20261130-watchdog-resettable-v1-4-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-4-e6616b35ad64@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:07:35 +0800
X-Gm-Features: Aa3M54rPaj16ahpOCoYkxpQd5v_icmd45eUaPbuctf6RcokdnAunv0DNd0QMVzE
Message-ID: <CAEUhbmUBRxoPKjFqYkBALwawGMowDHdQRfuymr1d+sYi6_S12w@mail.gmail.com>
Subject: Re: [PATCH 4/5] hw/watchdog/wdt_ib700: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> wdt_ib700_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/watchdog/wdt_ib700.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

