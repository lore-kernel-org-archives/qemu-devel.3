Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9FF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uyd3pSSl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9Mi-00020r-JN; Thu, 17 Dec 2026 06:09:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9Mg-00020P-5w
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:09:38 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9Me-0002wV-K4
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:09:37 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso489991d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:09:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505775; cv=none;
 d=google.com; s=arc-20260327;
 b=laJU39luw9k3ejfWSUKl96/TFl7Pvr7a+c+4JtUItW2oteGZNYs1nmx73CJWOnw/k1
 T+nVfYRxfpnB3ucWFvNqO8IFgFLZQd7kKVMqZI9MgoMN06bZZExQw6EhdvVTRz5bBdTt
 frs3FYEBPnO+ryv0vkQhXz41DvMKeZq1GgyDo1hHC2gOsax2sYGRAlDpay+6lX7hngCJ
 pHHoSV24z3QnO+NA6mDYGpAAp7qQo465CwRaK/RFpIMpUxA0+4zGBtBtA1m23gyuTzZg
 x7AzF52OdH7kN9nDLG+NL0FtxQtikC9gDC+HUnY0AFugWeg4+tRE0Sf0rqZCq9cs8n1A
 3TFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 fh=1qDxxG7hiwatpeDesGpZiLsY0A4MHqerjWgIzi6J8OU=;
 b=mgxsdnia7q7tK4pcqpSlz4p+a03OA8qDMv+EiIxUtzOkyFvuuKouSXZfM0GkqFmuUE
 TXoW6E6aG89gqU1uxtD2OO4vMo66yu1BIGJxtcmVvO6a9W7Gq2uSD/BCiFsZSD3lr2af
 QHWt8sg53i6Kz4OZ5Ty8fAgZmAXAUsAq3TBBGlW2kVsk1d8iw1CT+lTCMiIjFSEHQzTk
 26mlcmlmGkhL886/F6w5gp/vNSIcDB0Kg+514lsOZP0xdRNv5dPjTLPkHTKcN7gyeYej
 DT4aX5ZA7ZQBn3wF/nYYQEFJDrM0lcOtY8wsiJZc/fazZIVLJJ771iPpnfDWYyJZYCBg
 kz3Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797505775; x=1798110575; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 b=Uyd3pSSlDyfsv6Dh1Vqpt22ksTKVBzm4J4GmYEiaeIvYMYESf/R6PW3MIGZrPLWtki
 EWjT9WWoRJ9dLKayabZgonWiD+/Xc+8VKdZtjCcsdwDNTHXdNlqdIzMNjaV4tzNSfSQI
 PTl7lIkCn/yYX/wMUWDyfKb5qaQ5VSG/BAMNdHIxDh2qvPyjSi/cYpGyUYOAQwdGMxw9
 GrROPEPd9im6Yo63Dy8dk1gXXbklVLDa/wGGcn4LEY2RplFKuiMQuVrrYoKWecS67xXP
 uKoJ3j1Toe0auPcuGV/YFPX27LI958rundd72a1P6KaBor5JoGSz98HMkAwyGVgXoXtx
 iL6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505775; x=1798110575;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 b=PC3AdgiTDPt47+XAywqusxM0ZtTm4NCv3gn5CxcWnCV9kiVWqv5KB6D9ODvb8ObRko
 EdvSZCM598ns6vRABxv/ywhJTD5mMJOf0XSBEst6eoJ72YjniUUCOepm/siwYDGYV62A
 TnRpJupZp9OyTSFBJQ3fJf/LHL2JUVTAhAVkM4ZBm39O9XBN6YqTDoUOwp1pPkBix1fs
 X9oar1XCnm52XL2sfEkVAqscFy13X/vjmsbOn/4UoKcpVpAi6xdQaFF+95LO+a9HN6cY
 c7BjE2r6hb0dvTxJn6kiiAk9Gvdgt1XqjuIUfxcrgbRONxjjxd8bCWBUmSDHqNRKVykt
 O2jQ==
X-Gm-Message-State: AB4q+uEUUnDj39BruHu4Djw2xR1cgc+3p7VFxqIIdEWUOx/Rk7VWZxcx
 1aL3g4FNmDvv+n/9a1hoEjkjTE2raym0UY8X3xOhm/4PPZRA6npQj86Je8lDK4wRrFuRtrGL9mE
 q+p/UzTNoMJByfb9xcIKHQcULITkMJ0vSHdbcUDpoog==
X-Gm-Gg: AZFdTZfvy1dERK2EO9Ptb+gO1HmGUH+XPH5rgRPV+Z7XcG2qyp9x52NQS3uxvCLxt9I
 kwk/cxBlzwb6+n290XyJ9SN6JI83ULguKPP9rJ0G2QzfoqnClU735746DLlfYXCtmHH6ppitjsG
 AT/Zwf4TjGBSKWIXZ27/2mTX4aIMehIFAjWbcfo46mRfAQxHz7eI56nyuvbFDUdBJ+EWiU1LgYQ
 DtBKpqDLCwbV3k3VAthGy6VfA0GFIoxzACuuekc/mPp5sr+FakOJaxc6H5RTm4aIBQfuvRDcuIz
 jto3AX1qPI+4by6AoAvw2Po6IWFD5H/MXuFWwXVfcVRndb2S8EK3VeBXjLiqzx6Osw/aSeiFmF0
 2uBHRa+ehxHwhoQmmVvog/bghEd+UGtPHHF1jhY+zyM0Am+25/UH7Nb5IHmTkXHWIgRoetfnhuK
 kdj+BLXVHzax2EQa2DNNGDRkKFHWX8z/+018X/mfsf+Q==
X-Received: by 2002:a05:690e:23c4:b0:67d:c184:8f8d with SMTP id
 956f58d0204a3-680bd5af271mr345367d50.54.1797505775125; Thu, 17 Dec 2026
 03:09:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143039.644003-1-khushit.shah@nutanix.com>
In-Reply-To: <20261209143039.644003-1-khushit.shah@nutanix.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 11:09:23 +0000
X-Gm-Features: Aa3M54p3S8R0KjHp9-EP1c1lE2Rc4SXy2V4GK8S0q9pjg0BX0GbNfPyKkbbK5JA
Message-ID: <CAFEAcA_fTHwmeqDXvnrUsMY=0PbUKk9ODOsr9L1NyO1hudT93g@mail.gmail.com>
Subject: Re: [PATCH] qtest/arm-cpu-features: Replace __builtin_clzll with clz64
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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

On Wed, 9 Dec 2026 at 14:30, Khushit Shah <khushit.shah@nutanix.com> wrote:
>
> __builtin_clzll(0) is UB, which happens when only a single SVE vector
> length is supported (e.g., vls=1 and max_vq=1). This leads to a test
> failure on GCC 15.2. Fix it by replacing __builtin_clzll() with clz64().
>
> Fixes: 6fa8a37949d9 ("target/arm/cpu64: max cpu: Support sve properties with KVM")
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  tests/qtest/arm-cpu-features.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>



Applied to target-arm.next, thanks.

-- PMM

