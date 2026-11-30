Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC597606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFf06ANG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2gV-00025R-7Q; Mon, 30 Nov 2026 09:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fx-0001uA-Vx
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:20 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fv-0004Ov-Ni
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:16 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67c0bd676eeso7209095d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050094; cv=none;
 d=google.com; s=arc-20260327;
 b=Q10Ve/H9CC0Lp8JrbNd1hBFToVnK4aFx6Ma7Wgvc3PbD+6Z/z5zZcuT2n3Zih16H+A
 C93lc43+e0WHPXHV9dI2RW4nisXKxyNjNBNBDWE8C6a71zX2Xa2iLEhKU4reFS7gqpXF
 JDz7lHjR3uJVit0OzC0JLDZPM4yfimoSt1Mm/0K/OXKcnWgXvjXI5edJipJ28LDOe3WZ
 9pN3fBH34F6MtGxZDFjnWbWcK6Ys9O2NJE+BP4q/SIcGPz35t5XDE3+AkAdpC1oASt0b
 z5I6UEM0GNZ1f5wFKd1ScYt/Z50t69as5SryXAVluF6QMb+nde99bY9tlD6Rnq7kYcv/
 JX1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=BaoM8Ea4dhOpU/SOi5RCjroHo1CHyQKPilPRT2K3USxOlikO496ZzSG6QzlTeCSe67
 pTTD+qTdLI9kmyF6mjeDBnvlTt74dd21Z2T282aqdrZVlfe7+rO2exnxLq39QoRF+Gj5
 9nK+pJwavWrfUtY3oJ+e7oSf8ZDVoOjPazCecknwJN1srDTuyiVCvLCAhcDzzSPix57d
 QtlCfnifuwl1H/JdoZxpGgBWo9AAZdssPj1kEScCteNNifNBw5wxsn/Lc3hcCr41IYv5
 IAlrJGKxv5zo0+SYYYHrv/JYPfUCCGd1FKaqkgjHYHDeyv+d29t6L0xyvU3n6KbawCW8
 fRLw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050094; x=1796654894; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 b=HFf06ANGEEcG2s7cj6KfhpyI26xXMr/29A0pszrDc5O/s9T0PepSphZFej15PkbfH/
 uFXqEllGemK/ICl1Pa5s4FYrUBJvYSvUMHzhghe3cl03qxmazxFXJRkwLJ1Jw8A/7fpE
 cuJDMSX9eJpoJSM6Q6lcZqlNAzCuR+Zf+yGnuVN5vDw2bc12iXJFMktR+/doGjN18vts
 VQrsHI5Jb12cugv64HTnSvEN3Gwp3+ra3t/SOOYHPMhac6jxMtU+zWNrpjpVTlGD5QmG
 EdIF+/hgCDeLtL/h1bYxuM69x8WnP/Z8JwTTaUv5HtU+julJq4epSJekGVNGMDV6tDtx
 nndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050094; x=1796654894;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 b=pJY6Cq+ikUrPTpHC+lbKAHaP5lAzzXPPp5jh+Wsfa8/NXq4u1bhUB6jUA+P6ghcSL0
 ahMeFKbmhAUKSg6oYfVfIFbRTaPK1t4N2zdEN7qcelMGVKxBbZDybJ4tnw4GgadO4GKX
 zjHA/aPILke9hS41RZKzs8TZfENBTO4/AJazD7X+uL2bAvAKZlSrV1yPTq0CSj5ybJAr
 l4L9puDS4zSX1e+qkXodh3IHDcqOie9qUR3NNSrgi4HIWru0iYYvPi4XYDL/jYtGEH8A
 6xv0gPCudobU7dPRb5gsxGCm/f2FcmGPZ4El9uT2HA13jktMNVeO9b3Y0k5Kf2mTLM6N
 OVQw==
X-Gm-Message-State: APuU4Z/Hlic5TIPIplvgNPau3e06Xvyud5CF5eK85kK7lQ/zmpMTaaAB
 intVZNFL5I60a/+aDKQiTpyWHa6yOww0Ek5c/55DbwxZpU33ojURjNN24+t4y6rWr/Scwb8l084
 BxYfIUr9Zd7qXv7x+aCfOIAavpc6OBIc=
X-Gm-Gg: AZFdTZexSAlTS9e5BsO3l7rus0M02EKux+idR3wrstxZWaBaJnlIZIgO+WN9F8YfFDx
 FEegLjowan8cqyhQM00HhzyJdu4AH4u8jVhqXQVYHbLgwabMVwUrsuWLq3GkPZJ+et89Yq6gQaL
 sR4CXSsD50We3imkPNTj4aAHf2fJFrevq8X90XHhgFC0aerllry7W5Z1Anhy9TOAf9ilNMK+3gS
 8HoO1GhcFMnvkF4v5WdR6wZ2MlPdob/PIfcRrYOo8UiAjpDkh+ClGIvN5IUf3kmCFwAMsUcQ/TW
 AlOT0gTvjUU5Nsk6CbOFBedgzx2f3Ua5WBsMOFfJK875tg6OSnmgsBdDMdX9mzBJKSWkqRLa3QD
 mGFM5GAl/0tiIENJFrWr/IhoBKsVXBQU77ymF4nr8nmUVTjRgX0QrVvnj70WfEWFpdJc=
X-Received: by 2002:a05:690e:400c:b0:67d:e6f2:bd03 with SMTP id
 956f58d0204a3-67df445191emr14515880d50.68.1796050094530; Mon, 30 Nov 2026
 06:48:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-2-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-2-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:02 +0800
X-Gm-Features: Aa3M54qgnhv6wwR-Mv55lNVcDRgKBLWMIX0Ma6Ya78PJblZBr1A2csLfSNLIS5k
Message-ID: <CAEUhbmUNA_ZRWO3UCMifBBBmh7rx4fsw36-5S1-jwEXUsF9+mw@mail.gmail.com>
Subject: Re: [PATCH 2/8] hw/sd/bcm2835_sdhost: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb130.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> bcm2835_sdhost_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/bcm2835_sdhost.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

