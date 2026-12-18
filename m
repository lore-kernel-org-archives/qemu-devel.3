Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B19606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oKRmafYR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWW8-0008Po-Ej; Fri, 18 Dec 2026 06:52:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWW5-0008Ml-NH
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:52:53 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWW4-0000g4-82
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:52:53 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-68025ff7ea2so1478906d50.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:52:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797594771; cv=none;
 d=google.com; s=arc-20260327;
 b=ikaR7fdqCl9DD408NkAp8N3zWnrd9IYUxuDCfeMUjD6rRRM9wSJDOcZ8c3GzsUmN7g
 ZsDkKQYfVbT6tsMwmWMKLKZnwAFAjm3QCnHGSRfs76eC6mQntOh7QZtHoDrb9bw8Fi7i
 uBZkL2v8Zn3QXmJoCMd3ZuIG1Uf7pHLeuXly+/M/q/5i55aR7FKYoVNolE8dgJWy9Bbn
 KhrgBJOf0AJTWXfXHH3f8RS0WxBNwUqSkHdkaL1TpO6DwLNZLudXYbRs0tpEORPWKZiI
 GEQrHfx+VrnV2dUuCtSbelIK+7jVX4r2679PeOtTB+QlxgPftw6jz+1rUSKfWYCG7Xqc
 /F4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ocpIgdFmRObekdv5pkUUoyhgLhVLHhp2JB5+aFXEC8c=;
 fh=Qpl77bHkcE0bYSjiKXT9vs9obKUyn+uhBwvH7ERnfRM=;
 b=RXUdVTuRFHYOtdTmAuseHh4sJ5X53lvH7VLGo685eG+7UnmBn1jvJJ42ekgetnspII
 phrr5Lmi3ayWDV2ZsG70qDZGZsKl5aAvd3Pa8QvXF9l6daVCfccPFrlkHGvhP44SBict
 0aLNhWWraWlQkiXXADisubqwtwsYTaIu/0i8AmTFgqLaGd9Y4fnlpc7ysfRqrLan8fM8
 b0HHbe0f39o5m4+HdrJB3xcqWXSc78rQwB0VX3dsQOQf2lS3+EyGU/ZSr4wxHr4Wr+8g
 1WVEtmdAB4nPvDi4mZtMyEXuY4BQCZI30/erGY+Eqbrd1h6zWl6USkpjaFlLAj7ZqIfK
 2cWQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797594771; x=1798199571; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ocpIgdFmRObekdv5pkUUoyhgLhVLHhp2JB5+aFXEC8c=;
 b=oKRmafYRyvf/eikmF1wg9Xd4qK/68/fkjqvrXkoclhlfLY2L+YEiKkKYIt8UxvrEPi
 X4/NDcJFjMJcumWCmoRPB5w80NYENaV5WHNy3WlAQl04v6nEyM2fA7/TtQj+Y3v0xySt
 HkBpylHitwhgT1+czNll1yc7wXgfw9gz5ebH6vMaSitw6L+dkQyvHiUOQqlH+HImmDMx
 I2W7EAAeugaLZshiCsjbHVkEoPPHKxXfWd6ALTPC58NBQ1p7DIi+/TZKVbZPCZTY/WTM
 TGoHXmb3vWyBa1bhDPXqQbmaO9UKMcRMQs6cfUTvYlrriT903huwN+bqmfbz48PuewOs
 t9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594771; x=1798199571;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ocpIgdFmRObekdv5pkUUoyhgLhVLHhp2JB5+aFXEC8c=;
 b=GfS9zL0VNpLIlmrW9cE57JqmSTJJeoBVpdqgWK1N2OqvZFuHNFtyDmdRGTxJY4g+JG
 +UOxwB3QFgA9SJyd4HlgTObnye8ny2B1yttGCohGC9h8fgi1RQH+0zAp4V5/xexA/hwH
 EF+4RAjnoNiWfEldnG4Lh44Nf8knD2cqiLSXZEuM0cxYBQLNN4LWjbbT8g8NHR1Dz0Xe
 8h93ZXXtUhEz+RM9grxeSPF7gtRQ0mbdoIWgLJtJJWcd8Tu35ZzT2B3+eVbT9nCbCQ8B
 B6Is/w+FsNYVGki9eoyBTF0MCHIg/WEZDcoAVHEhIhGV0nzZEyxyCXDBkDVdoeFuvNkh
 qgSw==
X-Gm-Message-State: AB4q+uGRWT+flOsGbWxbjWySbOHYN1lYkTFmg73bPhFFKlUdU4uiSznF
 pCnx+m1ai+ETAuKaHtbYFK1m6roOBvC1reJHfY44Ytm14MimnkillnsyW0Kndcj4SgYNiqyXsO2
 lXDUBevDn2p617DkYXBZ/FeahFZL2T5xaMeXsDR8yTg==
X-Gm-Gg: AZFdTZd3gGOF9oWv2fsNjAcYf4txF/eod8SHuv4HvTKlGSjMibXUnEtDjbuadA6D5VX
 TjwxhFNOQfAf4Omv0OCGrcefLYuQbMzZn+53StRCdzQ8pwpto6u7PPO2nsrrgPxD4T9KB4ggn5K
 oesrYiuDFnSwoIzyNEP+LOs9Uu+eEJzw+m5/P4ivgoIRfAFWaYJD60umEniaKuFRgd4wwAc3RNk
 JWGD11WztZ0KMyT++DfBJ7YOZpLdVHC9aT2drX6I/qjRUE/b3PUFFs198U5iADcUlrfEUZCFNRS
 hsCtOargEnd05xEfucfpALkCCcK4oD0gTn2/MfeaTukp2bFKpCBZxR9WURLHA4DL8ARv3ZTePwY
 Wy1KhYZn9fFYvXlGFx2QrlBaG+NteRSXl9bYQGU2pJeKtTGAdL57hJEKxv7kE71XT04M4jUi7sM
 R8BAzEkqXAzj3G5elNfjWK4JBGVuGfattb9AQXnnfY4g==
X-Received: by 2002:a05:690e:d0d:b0:67d:b299:df60 with SMTP id
 956f58d0204a3-680cf916682mr704987d50.85.1797594770747; Fri, 18 Dec 2026
 03:52:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-22-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:52:38 +0000
X-Gm-Features: Aa3M54q_GcJMc8hinyNc87nD_y4l7NGRyeeJoyivlzY-bHWEehCnO0ie2DQ_6gA
Message-ID: <CAFEAcA_GUNU9B7GJ2fAqNnrzxP+tHpOxFzpeqikY+S7WcZRdJg@mail.gmail.com>
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> A number of buses are used by default as built-ins from machine
> types that are marked as secure. By extension these buses must
> be considered secure, so mark them explicitly.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  hw/block/fdc.c              | 1 +
>  hw/i2c/core.c               | 1 +
>  hw/ide/ide-bus.c            | 1 +
>  hw/isa/isa-bus.c            | 1 +
>  hw/nvram/fw_cfg-interface.c | 1 +
>  hw/ppc/spapr_vio.c          | 1 +
>  hw/s390x/css-bridge.c       | 1 +
>  hw/s390x/event-facility.c   | 1 +
>  hw/s390x/virtio-ccw.c       | 1 +
>  hw/scsi/scsi-bus.c          | 1 +
>  hw/usb/bus.c                | 1 +
>  11 files changed, 11 insertions(+)
>
> diff --git a/hw/block/fdc.c b/hw/block/fdc.c
> index 3809f1a754b..6b5c038a4eb 100644
> --- a/hw/block/fdc.c
> +++ b/hw/block/fdc.c
> @@ -80,6 +80,7 @@ static const TypeInfo floppy_bus_info =3D {
>      .name =3D TYPE_FLOPPY_BUS,
>      .parent =3D TYPE_BUS,
>      .instance_size =3D sizeof(FloppyBus),
> +    .secure =3D true,
>  };


TYPE_FLOPPY_DRIVE isn't marked secure -- does the
bus type really need to be marked secure ?

-- PMM

