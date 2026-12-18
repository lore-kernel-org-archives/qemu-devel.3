Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6340F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=orYzJJuu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVjp-00030m-Lr; Fri, 18 Dec 2026 06:03:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVjK-0002vw-Ot
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:02:35 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVjF-0002sS-7h
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:02:27 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso555053d50.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591744; cv=none;
 d=google.com; s=arc-20260327;
 b=RHitNRXniMPApcDuRJZ/HH3uIns/tt27EGiq83r4EC7kXUdrXKp4nUJWWfQ3JWypPD
 HN1dIIasV2Y2P++VY34C34RkdC33UJvlkxgF+yolarNFcHE1Gk1Cb13BBf9natMul5rp
 fc48pSzhorg1VCiX60+UbjN59nXknZnk0qsSyIncVoiJKbUTfYcm1mZxuIGLcC4qCdrw
 e8GWgwjrNiMG0kEYTg9zJVRDEH9m6YSbjC9CWbkJ8nm4dxKSLZYKYAUa+I/2YLPrlQsO
 jWtbnMWXwB56Z42zd/w85TkKODOYHDGWojv8CX7k5oYXYOq4x7m/0NAD1eP8e8LSbMo7
 cjBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eb1oijWc6Y6GcwUeWS3bP3n6xSFUr7vXV1QBH/S+SGg=;
 fh=K0cRFKUOf1QNjk5ou05FaPAgyi57czgUkifAueLgAtg=;
 b=jYg/Oj+Q9VcKMILcKzz5gZDfwLcYnF7L1E5Y5xHd9AOqleew9f1HKDbTAZNhaRWUN4
 zFuSB7F7+jgEE1aZFH3r5fsC1n2wKNgiiOCRXBqTdRI9G/ma0EKmK9hSB+zmLg64vHQZ
 XtI8A4oDnlSXjOAR7mEH2vYrJQeGD2KtxCbhjAtroO5CV2e2nBMbscRFtFipoT/aWTNg
 pvYu/VmGRlH43+RN4TLYW1+/jW0yCSqw6fDGqqSb5fSVaQPGtWNi9Hk9HwMVMrSqNgpm
 IyxnIaPlAueoEeFFyl3C/bErZ+4rD6r5gP5GdXQywT7FuPSU49iqKCphjuikm6+6puR5
 mJwQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797591744; x=1798196544; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eb1oijWc6Y6GcwUeWS3bP3n6xSFUr7vXV1QBH/S+SGg=;
 b=orYzJJuuNENseioJltid8c9FlbLt5YPeh6udf3B6A6zAkGZeUMYmT+PWM/L0ygM3OX
 3PYja5XcmKnn/vZTOtmKugBcMERWP1VnB9CIgWX1DVkPpff1J9y5WomW796qMY0MWmCX
 +qe6QkGCSaJhXRTpfjKNOuKQXJ6QqhhP62nWGdAFfK4ZCJzRe88m0oi2I+X0UFdFQ9SO
 aWb1jsS/RyTvbVzfAuc3rEQMM//Mnf0kNBwO0exQa8VqzGDim8y0FxU7dz/EHCDf6+05
 OcT2x9ZP4BE/5/Daznwvu2wVDA+BnpUBBcFaK/kdU3LYIUU8Vbvc30I7YizkqLWTzQ3H
 CLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591744; x=1798196544;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eb1oijWc6Y6GcwUeWS3bP3n6xSFUr7vXV1QBH/S+SGg=;
 b=RoENSpmsXtPWPOJuxNO8fEF9X9A0+6/gKJbeN12kXeRM2RHl7ptAkmXNhqeG2celLF
 2PUHQMe3hkIBg6cgz+Fbpjeyf+RBavbMALYHR6MqX7eIVrcMyK1OFsi71+trRFn3zOBw
 Xp3eiL+eB/bp2DXWEXbHN1MK2p4HJeFTFgPI2kUZYPHzRQ07yL6apb1jC/C4PnsBZoR0
 DxqNl1w2XRvHgy91Hlsx1ljauvy9IFFrKDyglsYEHsTcNzz56b0EbhY8mNYETgQuMcB2
 fLjGNI+7FmQaMEUV5kCqozA/Eaf5+9On6qSGcus0yeV741EyjdbXZ5EIc5elBcbhtKua
 2UvA==
X-Gm-Message-State: AB4q+uH8Jv//ACE6DX7cW2R9yEErnmpYuRtYl9OU7i8ZDKLsXcn/lTqI
 UmkzTNMI1JryuPoHStzcw4uM+FcduAOssOzOMJ0ev+IW5Hj1r8vCeDFpoMh2zgletHvNRVV1COh
 raQL1v8F0kFnH56Z3t4ydsIJeaj+4oEwGkhmtGMgGG8UBRnu9CEWoN2w=
X-Gm-Gg: AZFdTZf4AE9iSIn2r3sr45/OYi/1Njt2ZdPGYZvtOVJtdQ64b8HLyOM8NbTQort7jpO
 Lu9YbvnVJNVq6laiE9rxlFzEsJuf3w5qfXByf0weQk1/wSDE9ro9lnOcm1cpBnyuRtoO1zGaz2I
 i7sidKkLJKvNUa6smZU7c8D8h/CwfUzYqoNDXzKeiH6CUy4Gy5YvZLyjd5u/yEoi3xQ/NUBkCR1
 dqBOK4fg3P/5gpDGxWHN/18A898qKfpI6smWqnrtSO+LILkmVnqSrHyh4uWDTRBRJDa/A+a98BW
 iLIX4th075DN7An+k8JE/JEV1TmJlDyio/bSo1a8eCv1kiff2vLxq+nPFzYAoA4KY8EDHMl2KcR
 yBcYaBR9h2yRyMnnbLm8bO32/NHzgE7xNH/lHqlRmMhRXuhs6GOSefFM1mIsmkAZ2NNTi13E4wW
 MkXZtTJHPjVeZI5qZp9+TJ/6pe0wZFePC8y6IekxJRL8rluYj7xSlN4vUqYJWAMDs=
X-Received: by 2002:a53:db51:0:b0:67b:f25f:2bfa with SMTP id
 956f58d0204a3-680b50637e0mr2196880d50.51.1797591743754; Fri, 18 Dec 2026
 03:02:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:02:12 +0000
X-Gm-Features: Aa3M54obiiKbtOLaB0V04Ov94if1d77dUzQSSUoJ5POwtZ3O5vOf7s0yzv7C8po
Message-ID: <CAFEAcA-JUoykr19F7rpEFZe8CtRQfdYJp025K72gm12quvWMUQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject,
 self-reset via MemRentrancyGuard
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 19:06, Peter Maydell <peter.maydell@linaro.org> wrote:
>
> This series extends our use of reentrancy guards to close some classes
> of bugs (which have been reported multiple times over by different
> reporters for different devices). Specifically, at the moment it is
> possible for a device to be programmed to do DMA to its own PCIe root
> port control registers, triggering either a hot-unplug (unrealize) or
> a device reset. The device code does not expect or handle this
> reentrancy well and the result is typically a crash or occasionally a
> deadlock.

> Series structure:
>
>  * patches 1-6 are the "use guards in qemu-timer" patches that have
>    already been on list and reviewed; they're here because the changes
>    in the rest of the series also need to touch the code they add (and
>    I needed to roll a v2 for them anyway; trivial fixes only)

I'm going to take these first six into target-arm.next as they've
been reviewed already. The rest of this series clearly needs more
time for review / alternative approaches / etc. I'll get back
to this in the new year (or if anybody else wishes to take it
on in the meantime if they think it's urgent enough I don't
object ;-))

-- PMM

