Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D722A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXRszBva
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYlbe-0001vL-PW; Wed, 02 Dec 2026 09:46:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYlbX-0001v0-Be
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:46:43 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYlbR-0000xD-HI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:46:40 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so6369608b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 06:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222792; cv=none;
 d=google.com; s=arc-20260327;
 b=UcidjdcuLMyMAOmSS+LGISh2MrnCku5LGU/tmSNfltRfdRl0uqM/apNODFGNvkWpMC
 9WNOZj8LRo54suR0N7kxCW9MNyBMfuUvtkczD5OfxUqUBWFgJ6C3oVwc1SjduDiBP6ns
 4YLTK+rvWchqMfkcLqHX3MFoR11CdOGESVHrQlC8cY1TVcUjEI12i5CE6CPOK5jLMbpK
 WBFF+QvWPPOtcy8/8WB2ic76L08AgE70W2u91TP0gjgm6Na/dn0d+uQHSGuuHERPe/ic
 o9ujO2giQBybL9Sk2RdFFMwM7Ga6uX2pmHXpRmoJ6IMUqRki+REOqAHwQQxQhBc9TMuU
 zZlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=mRmZa30V9aKxWtpQc+wurNNr6KzyM/wqZeBJoNTq5Vs=;
 fh=0OpZL9ktR9CgDvFKlfXbaAwhsUj9UCDBwMqiML09Pfk=;
 b=f02BVmeoxYLYBMU/qgRq8JFA2Qoqg6ae39fd13Gkd4bA65BnnWFlVdh1RbmmH4aJpy
 iG7iXfd50ofWpoBhGsxdMaOR78SkfzyjusZ4ZQSOXrnI5pp/9ufc7Lp2D/nu3NRQBSC5
 HYM6b5hMIRFTs+b6SyTbymr5Qj6pdnaPfCSd5D8TXyUWQs43u6RThX8T0GwOy0Ancq1S
 mXQww8CwvWBa3sYmO8sqQZdeKqFQxswQwOtcM2PAuliJXk74L59Y7S4UTMLXKl/vsWmZ
 OzpHS0QWDn2IvW8Kj6xO8qv2nKQSq8I+t3LGJL/J840W7w2ruuyE6iYioWCkke2sTZKu
 IjEg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796222792; x=1796827592; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mRmZa30V9aKxWtpQc+wurNNr6KzyM/wqZeBJoNTq5Vs=;
 b=OXRszBvaUs75Blxp5+AmZnJ1zRMx3pyn2R07DmVXtt1DPDufo7Yqy/UI28/qp3ke2+
 tdU466Dg0Vngw6eIzDHj535CU83CRnmlrTPH4j0hhRWX5OpO32RVCYnfEDpI12zyAo/p
 EG/dU+BgUWodUXChfLAcGLzBQcJ7w/i80519Wu1zz5rIbkElrJJ8cyrPHrqlEFbH0GfM
 c8YgR/9x3LDmmXUegvYn2A0ACxsrEin70Ge166KwUi5FcyRVgmIx3vNwlE9k+IZWZ+Ty
 CxsZ17xi4knoEfTQA71vWKwWJX8o9a4/3K+p+5T+lLRTUIEQJthBmLOQ8xvO3pQvh2HP
 WxPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796222792; x=1796827592;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mRmZa30V9aKxWtpQc+wurNNr6KzyM/wqZeBJoNTq5Vs=;
 b=iIMHBiB2yzptYwyKpWo0WWBIc2i/LMV+UlUk7JmGfFnHoVF4BfNJMakQ1Dx+NIK2Xg
 sOFxpVrfhlJDGztHiZn6+nnl0lSmw7R8qN5rG4D1pPmwCvC/R0kRCQb7jAyUgHBo0gcv
 Tvbl4hHuqCY93FU1qrhYcmKrBdqbogZUYU+uj7mR2L8D7apHOYm7C8VBNJh6/YFSEVHV
 hwpR/i/VLwXXWdOnDgej860AIG9l5fnRCcYqhgT23/FLHxcyuIlcAM3FE6fgpwaZDm/0
 TvwsUWIsA0aNeOVpGLAGLd/sQq1r5cwbu42GiWmWJT6xwor5a5HrezqZh7umTx+S79d2
 +72Q==
X-Gm-Message-State: APuU4Z/1wHC4/8zxj90nbmBV7OTCKZqByQzU2YZSrnyZxBokLMpyjUss
 BMNp8oeg1SDOtcjbYpoNFTLCnVh+oNVPone7S4fq6EqtPcCBpp4kUdulvztmAF7clEadLnBW/cg
 mBddEX/lCAcdYiKerznqqkq1x/ol/z1viQ/+drdNpPg==
X-Gm-Gg: AZFdTZep8SUGbST5D1RIKkz/9H9G1eS/4CVELAy0kmvZcJ8j7fFw7k7c9BiQOculi7j
 KaSA4HDNI7BWOradhSHikSPhylBPUQF7MyJjOT/ljO3c5iwKBHiTL0uVhGOhePk0MgAtp1xWRDj
 H59MR1u5MNlPj2c9p5Zchzl/Z9Ube0LraRFNWtd6bavZBG9Kem9/eDLqHsG4FA4qLqWmTmEzq23
 cQ6MShRdw38/EmYghg/2bUYPEnOSNR1JOUNXV7Zl4Qfnb0m9rk2N2uLao5N1Ljwn5At2tSlmCH+
 2lTcjzWetlb+tjjXiaOiO5NvDAEgir2LBTEharEJDh4R01dPEKRrYkKeceoXcU4uEilTOrIPiKx
 9UYQeuj0mIKqrgsIRvqS3xMxgGmST/0eIOw==
X-Received: by 2002:a05:6300:8095:b0:3eb:485f:7c9c with SMTP id
 adf61e73a8af0-4014c94a4c6mr33183350637.29.1796222792193; Wed, 02 Dec 2026
 06:46:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 2 Dec 2026 06:46:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: boa <daoen.zeng@gmail.com>
Date: Wed, 2 Dec 2026 06:46:30 -0800
X-Gm-Features: Aa3M54q60YmyMZx_d4VBeKIzO6NZeWT_rcItdTc2J3zHq8X-zHfLZ-BQZwiCjbk
Message-ID: <CANKpWRRRjVS2faPnFBWp5GUcYQK7FXCwXQdxoBxy6HJQyRkkyg@mail.gmail.com>
Subject: [RFC] SPI NAND flash support in QEMU
To: qemu-devel@nongnu.org
Cc: alistair@alistair23.me, kwolf@redhat.com, hreitz@redhat.com, 
 qemu-block@nongnu.org, peter.maydell@linaro.org, daoen.zeng@gmail.com
Content-Type: multipart/alternative; boundary="000000000000775bca0661a7b523"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=daoen.zeng@gmail.com; helo=mail-pf1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000775bca0661a7b523
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

While working on emulation of ArtInChip SoCs, I have encountered a need for
SPI NAND flash emulation in QEMU.

QEMU already provides SPI NOR flash support through the m25p80 device
model, but as far as I can tell, there is currently no SPI NAND device
model in mainline QEMU.

In my downstream work, I have been experimenting with a Winbond W25N01GV
model based on the existing SSI infrastructure and BlockBackend, supporting
basic page read, program, erase and OOB access.

I have also noticed SPI NAND implementations in other downstream QEMU
projects, including OpenIPC=E2=80=99s qemu-bench:

https://github.com/OpenIPC/qemu-bench

This suggests that SPI NAND emulation may be useful beyond a single SoC or
machine.

Before starting work towards an upstream implementation, I would appreciate
some feedback on the following questions:

   1. Would a reusable SPI NAND device model be of interest to QEMU?
   2. Would it be preferable to start with a single chip model, such as the
   W25N01GV, or introduce a common SPI NAND framework from the beginning?
   3. Would a raw backing image containing interleaved page data and OOB
   data be an appropriate initial approach?
   4. Would an independently tested device model be acceptable, or should
   the initial submission also include an in-tree machine that uses it?

Thanks,
Daoen Zeng

--000000000000775bca0661a7b523
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<p>Hi all,</p>
<p>While working on emulation of ArtInChip SoCs, I have encountered a need =
for SPI NAND flash emulation in QEMU.</p>
<p>QEMU already provides SPI NOR flash support through the m25p80 device mo=
del, but as far as I can tell, there is currently no SPI NAND device model =
in mainline QEMU.</p>
<p>In my downstream work, I have been experimenting with a Winbond W25N01GV=
 model based on the existing SSI infrastructure and BlockBackend, supportin=
g basic page read, program, erase and OOB access.</p>
<p>I have also noticed SPI NAND implementations in other downstream QEMU pr=
ojects, including OpenIPC=E2=80=99s qemu-bench:</p>
<p><a href=3D"https://github.com/OpenIPC/qemu-bench">https://github.com/Ope=
nIPC/qemu-bench</a></p>
<p>This suggests that SPI NAND emulation may be useful beyond a single SoC =
or machine.</p>
<p>Before starting work towards an upstream implementation, I would appreci=
ate some feedback on the following questions:</p>
<ol>
<li>Would a reusable SPI NAND device model be of interest to QEMU?</li>
<li>Would it be preferable to start with a single chip model, such as the W=
25N01GV, or introduce a common SPI NAND framework from the beginning?</li>
<li>Would a raw backing image containing interleaved page data and OOB data=
 be an appropriate initial approach?</li>
<li>Would an independently tested device model be acceptable, or should the=
 initial submission also include an in-tree machine that uses it?</li>
</ol>
<p>Thanks,<br>
Daoen Zeng</p>

--000000000000775bca0661a7b523--

