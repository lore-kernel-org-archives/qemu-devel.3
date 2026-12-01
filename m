Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C05060A260B
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FATv2jzK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO1S-0007FX-LM; Tue, 01 Dec 2026 08:35:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO10-00071W-Bw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:28 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO0y-0006Sd-6s
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:26 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67990a45e02so12142832d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:35:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132123; cv=none;
 d=google.com; s=arc-20260327;
 b=Twa5Elds2X3xKVjrun4AcBgSWuQTzyK47mLCpQaqz9UU+ZzKzCk6h8lrGCOW49Yx5r
 avArlK1QU6Dq1KbG9GpHcUOS8prRhwY6Z5f/5Km1Vz+aqs1gsKdrzQCa8FEcGFwvkQCq
 z6tTImrmpNj2iL308ioDPxSC3Qh8aXDna16lrl7IJhWCk3ZktgwqDXVtuMAeKHsQAges
 TrB6GrmmcY9BBSTz53l3m9d++V0byRFF6SvDpmPyZ88T4CMkcJ2+RObTc1HRpojX9HJ9
 lmX7dNSyJRI+neJUyP4mEe5qZAvkm20egbdljjt1n4wHJhf+0MzYtGemYboM0MYSimfK
 eX2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iWAPnbZSnEojGQI0ksG1nYg87HaDF5VmavXkUJxRVF8=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=Tpk0MDRJBqSh0Axthl/20WCzzj1hX0zf4xsoRt0rXg/RomzJCGxERPKAZ6W2cPov+T
 +eCHrPwryCzTeOzkv0W/YqDctfG1BIs9y8li7W0JvxuKz46pAQJSkBus2zGlWaJDIj0y
 1w5upcJ9rLZKKihVYivNxllqWRTu9M0MmJ9xTiLDBE4Iuwx4YPv/DnX25TodqhX+DE7c
 AbQIxpY5x3TMKMeMHJhPxbzsYTBQn5Ah/GxcUPx0IGP8vD/G9+972YuMSS8bvC6Cqy8A
 zXodgZ69uR4ISUK6AX3As67Fs9YW/iLAPneGpA6wunzkbZTJ5B8Wq4xrykMFpJiuJ3sI
 909A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132123; x=1796736923; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iWAPnbZSnEojGQI0ksG1nYg87HaDF5VmavXkUJxRVF8=;
 b=FATv2jzK6g6/UhWq/arXQfgPkOuNK8q80X/EyXtktxu9ZOn0PIA2yUBtX+1R5N+QfH
 Dlhq+Law7YZCvVpwN/kHTwIjy4SLMBk6qy8+kQyJkwaiKRqOHoJnYyMPuRegyydiSB3x
 LS+vZ5oI2wRZs88WmaDahcKbUk8I0/b/5QLgtMWrBWPLuVbi7S2MjcL9/PgjUTlWQDbo
 nQRt/pD/Hwwjeid9YfKaUPRxxQKcamUHkxqD8ZEww5JL7xODSqJa/DxbFlfs15nP4yUS
 pQ8vMfjiPSxBAGFYBnElCGze1MJ9XRdPXposu4Jxp+4MC4tTn+WzesfiYjJEWGoFwKVK
 DgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132123; x=1796736923;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iWAPnbZSnEojGQI0ksG1nYg87HaDF5VmavXkUJxRVF8=;
 b=SMh0qZh2xSYT3S1z6lcsT78qWVfPgvileVkPcktV4nPFpLecUDBLnL75P/CNWg1Ifu
 yvhkjhKWECCqTFZh0K+nGAZmpXBeBhttAlcdBSJqgPYmz/xNgHOUgL8t24YbM4jQqv1/
 2q2lMRye94d/BC8lA+f1xeebw2w/xZBUSKFc3MFcrhfCIrwuErmIlr7xQSItRLqJ7qLf
 pWRZFFGLXO+OESmX0OtAiwB2g6NqBc2oxeUO/+a9EOmSYaoRIoC20k3dH0MJ4r4wpvSY
 pkCw3Z63Lgo4hxGY/gSP+DtxAfidzRXjyjQS3cMEsWxukBUw2ZpxKERF5lWYwDo7o78h
 y9MA==
X-Gm-Message-State: APuU4Z9EwMmc0/zSHDBJcn9QuUbPiqLRQ2x+04kejQi8zSLX/7kFyVNG
 85wn9FvessfLyRNk7bTZm0JfqhI0Wx+IieExwIAmAbix5t4X62tPS+OlfKllGKuVzwZrrHyFMGI
 aEugcFx2rF7He4oMkpqXDFZbzpaWW2bo=
X-Gm-Gg: AZFdTZdCaDp9cpSdP8/c0gNRZ+cnLTaNpDL3jzQvPIB5U1chmwrin6auR5jsNy9x6Hp
 tpfWdRgh1k47U0CGG9wdobeXc9mWowECepYrwIEsPuAKeYBgB4gBR3AXeSudBtLOLEKGBoJ3Dv1
 CXfHjjkifMc4ZTVahTSPK60j+5L0xbV70vgUR9ZpM6NNgFRfq9Vj7+mJfKTA56mEqPZlLOL75/I
 Lt4iWlxJlgqkmjQ/Zew/jfO0b5vyInsnLS/bAAgo3zWt/8KnnAzIJV9Tm98j8Tm5ORRSyqd/dgS
 JD+thYjXZ/fD2CI+HFyvQ2tCRdKolcW4N6ZPELnoGykm2jFi25K7/f6sY/gJ0yrbSZDwInQXciq
 N/WP8TJH+RmZilsgCw1ifSQ/vZ+uN/G+Rxxv/Ci1PsDCEPvuEw9xZrB4jy0Wxs0kt+0c=
X-Received: by 2002:a05:690e:a4a:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-67df44c2325mr19494066d50.105.1796132123084; Tue, 01 Dec 2026
 05:35:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-5-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-5-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:35:12 +0800
X-Gm-Features: Aa3M54q0fw9jE_FBppXktGlib3wY6JMg-Hlj7dcpruJ244pFvCmI6ZKMPJ1OxJw
Message-ID: <CAEUhbmWLn0yV0T2YP4ZQC+awwzD2prJzLM7inQcQTZEfVdOhLQ@mail.gmail.com>
Subject: Re: [PATCH 5/9] hw/ide/macio: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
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

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> macio_ide_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/macio.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

