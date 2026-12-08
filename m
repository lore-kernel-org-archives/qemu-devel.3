Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D092606A698
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cxG8F/Dg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJD-0002ei-Qh; Tue, 08 Dec 2026 10:40:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaxJ5-0002Sh-O9
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:40:44 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaxJ2-0003dJ-SL
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:40:43 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso32570177b3.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796744439; cv=none;
 d=google.com; s=arc-20260327;
 b=fKWkz4eew+IFZh4wUV0ShzayqncIQBeWm630qPrbOZHHJROpW7WnX5ANumoAYQN2sN
 kY0wU7snJPZ3WH1qPD2n/77BbkozkMXYn2cCUO0TN/PG6Gcmnju6DT6OuVUmuzHm2eBj
 RWHKCtcoyKG5tVHwukhzo8vBJo/IQrOYEByjd0gwdAFIcSJs8j8WgXqc7+ptl/ZPwXM+
 SMUYburajhquQX7fMdLYlMRgITehHzd+hEZfXLF4uVrLMPVFbKENXRsUvVQ4feHV13q0
 mnpU3d+rp1rsm0+1kG8uHpZUrruTqrtEnehr2P3V1EM47pTfqxzJ/5Q//xH9p5YVKDN7
 pM9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rJGOmTjFPoyUfOMO4APWLBBgnQtCDvonFtHZkyz4b90=;
 fh=a4C8HD8XO5d4tkSIrZs0nZAoh7BMyrXqMNwmHDckvQg=;
 b=AGi0hh2ch0UnYCg77x9+EL41ZaA5ddCZJZZ9YbTbIj9VLIsdrvoKtRFzkubmjm6bDB
 WRI8Ndq2qXSipE0ClQ7LTtW/cMNdfqipEBonQO4NfJfx+iBCy6cbG/hErNBX/6z49xnC
 wZs/DzwkX8KxPgc28d/BlHthe/aFcEy8Pzo1H+inJ17zJuLqnBwYYXJNicxcw8mYmn76
 gIQcQw9w8/Y46L/Agba/I4VyttVpLeD8pkTUvHuEPA4PS4cvOhdN3OW6sskhadOb9Pqu
 u/I14BxS2SAE+aQdpUkEIVEMmtz0Rhu+4m+De43BKLhf15M0l8jvq3fSvxCEN8iUKjHw
 tL1Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796744439; x=1797349239; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rJGOmTjFPoyUfOMO4APWLBBgnQtCDvonFtHZkyz4b90=;
 b=cxG8F/DgZNTf2jfwBaLS6P3nEP8u5Swlfu7XT4gD8RexAFij+DmOYGDVDMfPMdrTq4
 Mr6xER1bPlvXXJK+9FF+RGCv9gSv0okqThfl9+LMy3fDrTTTIfPc03iUxYN/w5Ev7yHW
 SNAUX5Ya1iwi0TqDSzVcmDCMOYeEF5xORwvR+9b24aWXyNNVfhHODoiBaRepdIIMBQ4P
 DBhHNVPFYydyX8zh9V4XnErIhUvdSHDYsAmSlKujPwzBu+GBL4ZsiPDCTZoAEao8HIRq
 +vXmXOy2eNyUNUqyDL7JHgTSZE4S0W+wBEp9cVlB6vvOdrPsM4OsUVd9I+0KfGsQu45J
 NKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744439; x=1797349239;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rJGOmTjFPoyUfOMO4APWLBBgnQtCDvonFtHZkyz4b90=;
 b=ShVAurCVmWlgNzJXmNRr+kEXN1YldXLBcGFvpwlVo9gGyN9bt+afi87w4T+TM30uSZ
 ZlVFqDrrjgQhLWXcQ6usW+8DHhboZ3akVpvAd4zy0bmeBnQeTqH3UIFjPVHVOaeQs1Yw
 7kyGjPAC9f265ozvohr4mcGioF3y/wjCkt1wt0M5vAdOSPcj/9Cul1z5UV9jiYeBr878
 EBvp54kzxIDj3yPSY7gjqxHnL54P7kBNQsjeYjO/yRENB2EGscxT/U22+NvBSO4dLc2g
 /X4K3YY6j9OvUIaUGv8fatyopn7lIqyhuI8ec4VDCYon2jn95rp8URNpK+EMQpZS65ws
 NbRQ==
X-Gm-Message-State: AB4q+uFClk+4XAcBYl2v3YiG1FoZbPHooHA2eAeCF6v2/LIJsdSROTea
 l+1EYvADnFqDA1q98ru5Ek9a26NswyUiq7MZziRJiRd8zsUoMgRr+K9kW7Kjbm10Ko2uuDaJLQn
 EtHokklBgCQlSZ4/hWthWg1aoO4ncuLsSysuotnNzZg==
X-Gm-Gg: AZFdTZd23GyHtOrur31hYCTHy1fi5ywNoX6bt7Ac6sucr3EYnYJjpxqVimLMJC/x4wA
 NG0THNpS7I1DxU772mqLk/QCJ8Okpmj8Uo5hkHTQGe+nS8nSUf8+tqsmC8tvP4KWE6Xoypl+PSj
 nmZoEAHFWCLrP5qOUnu4J58QXoYVgdSS/c9PaTa025qWnzhqFKfbDjTY+Iu+6S6ctNKidxNgmP9
 bp1L+sn6RFh9m3ckmsLYcaGQiM8CV0rHeH6WlAzFtSGNc0bEN8uqTO1knU42rdOtrjGFk3xizJ/
 9N6HbnHHZVxNR0kUoD0eo2ai1d8A5+wootoXnjyXXhBn7y9TkqWL71fQdidEGOgGt532EiA8jhF
 FFTUGzXZumXIk/lR2bPSf6NwbG9uFYSOEeMPwQd+CHjWpUqfl2yH9FQeJ4QD57cjrdbeBKkcCcr
 0YXOCZAtlI/P3cK7fhADyE
X-Received: by 2002:a05:690c:9b02:b0:8ab:422f:a8a3 with SMTP id
 00721157ae682-8b660dffa9emr48076847b3.104.1796744439367; Tue, 08 Dec 2026
 07:40:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208153541.89661-1-philmd@oss.qualcomm.com>
 <20261208153541.89661-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261208153541.89661-2-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 8 Dec 2026 15:40:25 +0000
X-Gm-Features: Aa3M54qd3EZm2YHal9SjfVcbjKvGTlsh2oIWTGJ6rWlqZwuQ5bVVGh-qGEmBRlo
Message-ID: <CAFEAcA-aSLxK+kj5ktq23=5m2422PX-w71PRfZs==PxB99emRg@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v3 1/3] net: Handle QIO_CHANNEL_ERR_BLOCK in
 net_stream_data_send()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, qemu-stable@nongnu.org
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 at 15:35, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> Commit 1f9c890fa3b6 ("net: stream: move to QIO to enable additional
> parameters") changed a recv() call to qio_channel_read(), but kept
> the errno test.
> A would-block read is reported as QIO_CHANNEL_ERR_BLOCK, not -1 with
> EWOULDBLOCK, so it fell through to net_fill_rstate() with a negative
> size and hit its assertion. Check the QIO result instead and return
> G_SOURCE_CONTINUE.
>
> Cc: qemu-stable@nongnu.org
> Fixes: 1f9c890fa3b6 ("net: stream: move to QIO to enable additional param=
eters")
> Reported-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  net/stream_data.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

