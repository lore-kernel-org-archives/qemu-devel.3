Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB02606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3OyEp4Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGRb-0002CC-VO; Wed, 09 Dec 2026 07:06:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGRV-0002Ba-O6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:06:41 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGRU-00051Q-1Y
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:06:41 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d86f5328so7184927b3.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 04:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817998; cv=none;
 d=google.com; s=arc-20260327;
 b=FFfLBvdDcGPtJR7ueK1fTODiMhF4o/PMSnX62nwmyUyODhrF0rbWG0Ju20G+I7e/VE
 xjOzxh1ADP4p09jdJNmKMPSblLmSOyeuSMUOtNxY8MZS9oPkj+4/11OERqt2rcpokzRb
 EjQFKJih/9kS3fSWuJUSHgKh824p1mRgsZaH+TMRbT2D+kUExBpSFPiqqP3ALo2rvir1
 avYgKe1bTQ142F2hVwymu8zHn3MN1JsXXeUyX19QrqC0DOwi4hODxFw8OibKEDA3OqMB
 7SqmSwRFk7BQ3NHoK1883Z7I8Xdpcje8IvYIa2vdH0vNF88W5yAzoYqIfCFhcF1xfAGQ
 Oegw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mCsYC3x1zWwP7iT6yJm0O2h0pRh0s4JmMXAVJK/I2Bk=;
 fh=GT48xrQncoG3ok10s3r2onKPmeLkOLMNUSiuE52l1dQ=;
 b=M78Jws8LyAw5E0BQGrKNCk4dTlhwsEHy2u2DTB61m9umLoGotq5oWlsieVEnVemvjo
 S/kYeAcAGmsZuNzL/6XYUw5OkIISF1FrDpjygxei63MqKqlhJ9C5asgikkSPaITCtaOo
 MmRE5p26FN/MWRaOJPrXjLgTQawbRV5xhnnJikK1TSD1waxCK3o5+JoHP/q7+q09FHhw
 dVOpQIexSZN3AHRS0ZxlDqJ3VOXeIA5g+juKJOI0P6n7yacns9TVAZzBhnRo2VLywuHg
 rTmNF8CQSzc8akIP5aZcAP20WJwAdsg/i7KT7YbA9l2PELO8qUn30zS0oDUXnhLWVPaN
 BBbA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796817998; x=1797422798; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mCsYC3x1zWwP7iT6yJm0O2h0pRh0s4JmMXAVJK/I2Bk=;
 b=R3OyEp4Y+4BYd7b70u+iLQEKtI7/wjIPygdgpCLgsxIOJ2gh5UZLNGeEIQTNYq74eu
 Z5Xtgjuf7BlC3K4+gOfkpwLkKg3Fv/J/DOiTTuEo8abN8CVVtOFz2dh0Y4Xz7YU1RfAE
 52RosKXiQ7VsTHwLVoABJUIObZkjqfFYjCqNyE/1X0GAXONQBebCJJ6oHVuMUtoe2mpN
 HArssnQZ4a2aF4kdGu2BaLKvugQN53QE1ijLTzOi7UYEkx/t1OB2lSo+EkAz00puAfdp
 l+L6b8Hi/r7EeVCk7Kclpr9coiopcfSfU385NfHVDAl+/U818+EuJ9HH+dJ5curpyr07
 wH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796817998; x=1797422798;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mCsYC3x1zWwP7iT6yJm0O2h0pRh0s4JmMXAVJK/I2Bk=;
 b=iOtAUpyjXWu/d2+Q4AleuLe9Gvqs8b+dA7Issf6lbQH3CUSi3QvOQCbevcNhd3Plca
 GQoZSY2aktW2ftVyekwXwR6bB+b2hTWp6wQOwlSXJUCCFZPbdyD+mAohw612vd3ssrBq
 1DWTpKkQOKA6qVwXiWUy9ZGjyjHIRpCus/dYjMFONh4EsVta/hX6U9B2BjvuaxZXib+L
 8Sol3Pzw3YYr11b4NITIN4fLg66gExg06g79MTyS183gWBwuh+pHHCVP42k4YVt1kOmZ
 v/CSEnbbQX92waLJ4PSso0X4XzkeoQ9o+WkJ/75AHktkB0m770nRis5QWgbyVlUW6Qp2
 5VnA==
X-Forwarded-Encrypted: i=1;
 AL+hErHYP3CpXRwjlF6ES63XmKVChYThJzD7136PbWCfkgmwht4qf/Xd8qtDX4NI5k7RiYU2pTNVvbFSaO3p@nongnu.org
X-Gm-Message-State: APuU4Z90j+9FPVXUKiexdajlmg6vxFhoE8G5C/cNd/rGXw7Urnvdk3eI
 A95t96+uyzShBLA0F/XtOGv+8ml5z1THcDNzq98YBtDkooNYGaEOO+XfMmW3Qlrb3frT9YRpeNf
 waskhhBdxi2CrYUbWJbmHY8rU0J6w6Yfz2/5cJQaRrA==
X-Gm-Gg: AZFdTZcEVe35vEdCyXpvK5WQ99dQ/Rt2fePIsGmvTn+4u/B0RtU1V4xhgVXXxJpsqP0
 ovKwUkCFzCcWCaycRjng/yUAjos+Vd9UVLM2m3RDBtM4X/DYmas9NfupcyK4kSTFEXQQrpWH78s
 es/YcDNFwhLTcsiwbYBsi0h/SbJkj3pJV+dBaFeN2IMMKeCOmTFeF9xaQx1hhUx6YB1Y9lUSWtH
 WgWBqRwTBfJaN2hZ31NEHvaQImcaF0Kxtf6xWrSBxqRJGnrPBn8p+MbpCAg4mRgLSvwyq5uGxdY
 Sw4IDhMd+sjCYJLJm/uK8gR8MHrghkvovSpIyEfGWJSC57Pq5xGo9p6DxVJVVPgr6kGjxDYoAHu
 cVra//FoIlDASxN6slQoun7IrAFwNcuFfecqAVBSyKGJt8RxjqV0XGSw4daKNuChmvAbCs6US52
 gPyHH9fblyEBqINXOb0ET5
X-Received: by 2002:a05:690c:6605:b0:8b4:dd9a:91ea with SMTP id
 00721157ae682-8b7358eac80mr13107757b3.4.1796817998088; Wed, 09 Dec 2026
 04:06:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
 <389ac7d1-a89f-47d5-a463-c2f8f994828e@oss.qualcomm.com>
 <da9bc351-09f6-461a-9534-f772e90bf96b@oss.qualcomm.com>
In-Reply-To: <da9bc351-09f6-461a-9534-f772e90bf96b@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 9 Dec 2026 12:06:26 +0000
X-Gm-Features: Aa3M54ptis7H2vmaZZxlnsgV5FowyB0LlofoEco1FuQu_8GaF1WiU4fh_kwfW5o
Message-ID: <CAFEAcA9Gf97Wnd7q61Fdr6m_y=d2VVW_=U-LmEvSbSQzqZuQBg@mail.gmail.com>
Subject: Re: [PATCH] pcie: block DMA access to ECAM
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 08:28, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
> FWIW LLM confirmed that path with a QTest (I wrote the
> patch description myself):
>
> -- >8 --
> Author: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> Date:   Wed Dec 9 09:19:44 2026 +0100
>
>      tests/qtest: Reproduce ITS MAPD DMA into ECAM path
>
>      GICv3 ITS table accesses use address_space_*() with
>      MEMTXATTRS_UNSPECIFIED, so they are not tagged by the
>      DMA helpers and can still reach ECAM.
>
>      Add a test placing the ITS device table in the ECAM
>      window and check that a MAPD command completes.

Checking the reentrancy guard would I think catch cases
where this is triggered because of "device handling MMIO
or a timer or whatever raises an interrupt that makes the ITS
read/write into that device's ECAM" (which would be a
reentrancy situation). In this specific test case path there's
no reentrancy I think because although we can write to the
ECAM the ITS itself is not on the other side of it. So although
it might eject or reset a device it works no differently
from the guest doing that directly.

The GIC specs IIRC make it basically unpredictable
if the guest programs them to point at something other
than real RAM (because in real hardware the GIC is fetching
and caching results assuming the behaviour is RAM-like,
and it is permitted to do reads and writes basically
arbitrarily for that kind of thing). So we could also make
our GIC models use memattrs that set the "must point at
memory" field.

thanks
-- PMM

