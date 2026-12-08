Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68319606A33F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GC4P9o3d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawbF-0001hY-4G; Tue, 08 Dec 2026 09:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xawbC-0001h5-ER
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:55:22 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xawbA-0005N4-LC
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:55:22 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4d6981c67so5912087b3.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:55:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741719; cv=none;
 d=google.com; s=arc-20260327;
 b=PZqvD0iJvOlCBH35d4UChrTLV2aL/j9HL/3ivz7NM8jApWJiaH8K1fNqmw32d06L73
 kIMwwMdwlcOATDFxVWhCC2Z2cfgmOmbOCLbGp+sV43gdLRpD54rFJp5D1N+rvNhgGBJs
 yigXUQhQKiH3neKlaLGvxgvxG8woauwPdAP9JYUIyAyMwNpiFVGU0oR/RLfSNrSfmeGf
 Dgy2xLA1qTapm7Wjk0ruBz2T21WqSbW+tcvmUOk6LwqPMdmY1qPvHf2Bsvnx5c2BqcqO
 1ldat5br3tm6EN7ds4u+JoGwKPsMwtChLJNqkCZZgEh1QvmhFqZzUkR0KPZh7uKjOUj+
 Om1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 fh=+hrPjvPyLDpsRHaEa+5zsFEuYBbcRUymEP2yCEfM6Rc=;
 b=dVvnltUDudZH/WfZPyjNbiBC9paNjcgKfW3fwF8rTep+2UlIlUqdYE7omqteNjIeej
 vg846LIkJLNNFZujWWh/iVnqADoX0uKCsNThqkbcqtm/Gd90mgiRnzCJTWYH3hZN49oM
 Mb6xuLPiOoHI7CjdmpUTnYtYNO3gy+APCKd1pTwEEz01TTfF8DscvCeUN3nHQLitBrpJ
 WHGQdsebT1EWSx5gpC6pfonQkNq0WzU6rMAUoUVn328uWpvJV91I3Nd/izJTmhDZf7LO
 dFNa1tjbHJcqFJe6j/47vpG/6r/icvu1fnNV7dOCyTLoBKXYl9vuqsRAUHrh2Og9VU8x
 sQbQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741719; x=1797346519; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 b=GC4P9o3dW684nUvrQwffh+J9MdNsLK26evD/Uor92ZSObjq/vpnhgSyRJWUYt5hsXY
 XuuccJl0/jWzxQuh8e/UCFtPywFKdKvZ+8GSml5wbPIteD4jBUHEfTAniKkvgTQqMQdu
 WIUwIFo4AOTpEJMyPrZMRLN7iPTpDiBFxc7Ri7DJ+BrXiuYUGPSa7S2lmutg2T/qjoSI
 y/F6jNOlgL81o6iOp4wzivaE81uu5avy/dLnia4TssER4278znnq5BXhHpB8pLfJPata
 AnTKKoGbBZ74MgCD+VvZE9xZyEiYHq1g1gBuKm9LR6jwQryydqK9Y5SM/Wa3INiSw9Ou
 ZUqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741719; x=1797346519;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 b=vxXhp+QbhoG9C+JRIaOmKAuKtRAZs1dM2TnxnBnpKu7pKFv8B5y82aP/OAOpznoHhI
 g0TGLbLu5Q277DcruSwYWBW5WePZKnX5p1zwSlsri74KQvfePq2BFNnuHSiCur9K14wu
 /U18SULRbGsx9QqNE6lDn7DG56mheJJ+SUyhOnEJbmFIaTOGJ24Nv4LhIpVYc68lgjJG
 fuaMi/C8QM8wZql/R/28iX6DDweaoGJyZtU6G1xD70esH90RzFv1us20mHs9tG5UO1Uw
 vFq6qNabhjIPV1ryioqsO2G+ocAotatofCEZZLACPU9cc6opK7tTqqD4p28dkZW3EiRS
 fx5g==
X-Gm-Message-State: AB4q+uHcL3MpCGUhBeohd5P/t5Dj5L0D5Xakezd7UCcVpVFcnKlkMK5o
 GZeuVLjo+OGFJJwKj6T/SAKBKa8NAlUFZFZNizRLY3965fFvy6y6kJP3mGfqiK5vssq7eUbV6BR
 HfnkDQZplnUe2JUASfMriwMFoiWpirS4pSBul0ssTyg==
X-Gm-Gg: AZFdTZdIv9LBXGVG9+m3m7gtzU/XnC0H5F63LuHap0YPJbPB6QupooNRf3xISrb6wAr
 2CHc9fw19cgcEdOdz2JK30HtbccRM1VmiZwJljcqltJFloTUVF/lQQACnMSeIX2rahN98jNqtmx
 lAOb1qYnZVwAIA4qHwP8P7hGAQnQpgtgs8LP5BU+gn+erXGp3vin/lbv8myT1OGJmiXrPKz5eo9
 n+Sdr+LEvDvOEOR5jABbpNUVgFLd4Qn/IiwoibfCD1ssNk27Z+aGZsON14GuJ+lsU27QK/bKtI/
 AcQ3rhCILeBpc7+fAR5rjujcFT2/At0SgYkan/KKb9bNU/p2k26dzc+5/aqgGYmZ0LZqiTC3oww
 pd+V/1V2USjhZIAq68FVao23XgeK1iP4c8VXaooSbGG/5gLbC7BMPM2Ht+PBl+lcEqs4S4zmd2D
 VXHNg1stjaoOn+nzKJNh2wQIE+yBiwbbnrHitfYF4HaA==
X-Received: by 2002:a05:690c:78c:b0:8b4:dc54:1d1a with SMTP id
 00721157ae682-8b660d63f01mr65956207b3.31.1796741719050; Tue, 08 Dec 2026
 06:55:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-5-peter.maydell@linaro.org>
 <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
In-Reply-To: <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 8 Dec 2026 14:55:07 +0000
X-Gm-Features: Aa3M54pzA7CgfJhLiF5OsBPjVTJ4qQQjriz11agywPHs14Wt4zPqmCx6uTklHjA
Message-ID: <CAFEAcA-ZX1h9VaqwLhnDcp=Cozu9CM4YBetLayQ8kzEo4OfGmA@mail.gmail.com>
Subject: Re: [PATCH 4/6] util/qemu_timer: Add timer_new_ns_guarded()
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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

On Fri, 4 Dec 2026 at 15:26, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > Add a timer_new_ns_guarded() function which is the same as
> > timer_new_ns() but takes a MemReentrancyGuard.

> > +/**
> > + * timer_new_ns_guarded:
> > + * @type: the clock type to associate with the timer
> > + * @cb: the callback to call when the timer expires
> > + * @opaque: the opaque pointer to pass to the callback
> > + * @reentrancy_guard: A guard set when entering @cb to prevent
>
> Should be only "guard" instead of "reentrancy_guard" to match the parameter
> list below.

I opted to change the prototype to reentrancy_guard; this
makes it match the other timer APIs that take a guard.
(It does make the prototype have one slightly overlong line,
but that's better than making this one function use an
inconsistent argument name, I think.)

-- PMM

