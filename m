Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97437606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qF4Xv+fZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabVe-0003wW-O9; Mon, 07 Dec 2026 11:24:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabVd-0003w2-M4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:24:13 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabVb-0000AI-TB
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:24:13 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b0d126f631so28082087b3.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660650; cv=none;
 d=google.com; s=arc-20260327;
 b=cilL0it1OOyi3DwRFurrJyhBJTEAPDzYy8WD6mJ1+lM/bgqrN43YGNucH4+yAyRClj
 Z1xqruDf2BbWNysj9xjZhsRNpebv77GfDbQA7vqmzDGagA9extiN4jziPSkZCEaBtcY2
 ArldAoLxmL/VI3qrlA/GzlOxW9Ar2eTSsPAovBg3AHZ7qEb18IszoqkqX8f315Ad3D45
 wCbX5xyRqLdrqMEe6PSJLCcAHBIQyCWV8usKWGJl4xUEjjuisZLE5+LCEkc/AznyLZXp
 uewn/orFoegMNS5Ej3cKwDspS1SMh3XPoE8rG72GadsRtSFuPNuLm/KRizuZVssMgMEJ
 g+jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 fh=IPVB2thA7MTC/NUtKyQmc0t6qPNebTxVsSV1QCJKXFA=;
 b=OCj1dE4wrlvz1JafMNSOCOfeHQ5uDYldDuQWUzYRSDAbjIFAeas9nkv6Gyyw9u3jTp
 R9mbySSR63NjsU/X7eaiYxvYSivMFZWNwe0Erbr950jfbPlYI03viUJsEBdHoz+dEfWD
 yM4PlOEGTckUdQU1z3fxAW7u7FVOBjvU6ZMoOfGFzxdxxy5CkIXcc2OrAJ1ktdVjE8fb
 G238YhTdXiyxrqJ/+0pwIzSSigf9nEy/My2At7nbMJAI1wtoyACQWUBK7uuY6NALe27i
 ah7SbknnL/iWzEIlCbAcO+2kbFFkMzsCNU0ghFoGRVYsoVvQXGTlEryfB5Q3qLctPf+A
 XC/A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796660650; x=1797265450; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 b=qF4Xv+fZeXIc2mkz2kAV+rUSGk5DdO8AgvkNhU/lP91m6801qLwlo+o08so8ZxxWGl
 adXiEss2XH8eIngEcgOPYcAClcCUHXvvpqIGZsUWGS1z9qdxlc3RgTKLUCCFZpbenhht
 VWHObewiSE9ttXG7YcB/tvJaZB28kVs3LRQoDdYp8tj/+gh7M2Zl39AbJkzh4PnCi87e
 zp0UtPdQ95xUASv8ijIk0iTkZdLx8XuveuHAuT1xTK9B6Bg59Va0IGzkSWLG7Xk//eoa
 CYe1a4+Q8OGwZpR35qlk597ieZ+5Iqqv6C2F5HXNVQAQpSLC7swceEmx90FJjFx/FreR
 EEag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660650; x=1797265450;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 b=0IS1/8COKn53GcAz7rcwceEZyhqiPa78j3nAgWCncc+7hdy/pFRsrO4Njlya0MFmKJ
 HcW2nUEV8FSY9SfT0W3FCL29HWsKomxnatarOvkfljt4aPmAHyS2KdFJ8vzZ64FCe4Sc
 DzSE2JCilBtZy5oAC1xpBkLJDTnrR04ktGNKsugyO88LhkIU54DfuBspb5o9c7Y+R3Z+
 xnJRGtQxsEVSfsHwX9YJ+EJIz4wkdthrrhWEVySY5EVuEQ/OsfVPnhHCKvS7E8bBcNqq
 1kQZN2XcswSDHE9fUXFAblKuSRFBz7XddCvcGnqlC9E5zI5ebIliUJ0bPAGQCtShRxjO
 RVdw==
X-Forwarded-Encrypted: i=1;
 AL+hErHyNBSmMjgVJiYZucaouUSZxnSmSSdSX8T0AHknPuPy4ysB8d/ioLzq/syIKamNEzmgZHuEVSsAA9oS@nongnu.org
X-Gm-Message-State: AB4q+uGF8ttahPbWYfRWTmnAbNiDqkzECReuk7+cStZ70DjW9NjVELzL
 x5bkNSkJx01vBH9l3M7fKIOXwxPsBitzstMrYTxBrhIVtrCwU6LdUmqL6C3tDfa/E9RyTRF5EOh
 w0NEFEMRLitDuOGrwwqsRG6qP5oaprKd9upPS9+WfEA==
X-Gm-Gg: AZFdTZca0euusZ7fGsJSpqPdVvZe/CLuRM8IHwaZaSi/gw3QG8kZE5UuBXYS+eS5l76
 Q5gV11PvbKZWcleYwzS55WEX9hH6cV02XgjbpNG5HGC4sfvrL+wNydCD6J/dih0Ob9KKzGCUlTO
 IDHuXSt7LpFEDTw8oGlZeWZLwhZbSBF8F2F45LWanMg80LUqNnThhXAmQTHwkwbhmfm/NqhfjPD
 TEvtJ/alD0jbi/xBBEz7q+r+1kmmyG4gx7dU0P8qR4/csu/ZXXn7CD47GIUjidla4lvQNxdQAT2
 C5VhJmJ6gZn4BbWPKSc7qFqfpjIrIWREAC7GBqBqQIRxxqHjmRkzMcXiMD4ZHkglzFgdBCdNyUT
 0zrwJzVTM6c2/jSTLYFHFvbcKxkJYWoeYkDVgIuaLe6/458453V2HCj5799t5QaS041s8KKIzSU
 pcUuZMNQQ5kfT458y7X0SyrA==
X-Received: by 2002:a05:690c:4ca5:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b660d90ec5mr54708057b3.48.1796660650106; Mon, 07 Dec 2026
 08:24:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
In-Reply-To: <20261207161124.GA26765@shajnocz.csb>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:23:58 +0000
X-Gm-Features: Aa3M54oeXh9KHrGOFJbl_GDKRczd1pgux6aYs8LS03rqht_dbtC9b1djZj3uU8U
Message-ID: <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Thomas Huth <thuth@redhat.com>, qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 16:11, Stefan Hajnoczi <stefanha@redhat.com> wrote:
>
> On Fri, Dec 04, 2026 at 04:32:56PM +0100, Thomas Huth wrote:
> > Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > > Side question that I thought of while doing this: should the code that
> > > enables a reentrancy guard take a QOM reference on the device while it
> > > holds the guard? This timer code, like the AIO code, imposes an
> > > implicit requirement that the AIO BH or timer callback doesn't
> > > actually free the device (since it holds a pointer to the
> > > MemReentrancyGuard across the callback call).  That seems reasonable,
> > > but maybe holding a ref would be more bulletproof?
> > I'd say, let's start small, just with what is done in this patch series. If
> > we later get bug reports that we can fix with additional QOM references, we
> > still can add it easily on top since we now have everything properly wrapper
> > in the timer API.
>
> Merging this patch potentially introduces a new use-after-free when the
> MemReentrancyGuard is written after the callback has already deleted the
> DeviceState. It is not safe to merge this until that issue is solved.

Doing that would be a breach of the API by the callback. I thought
I had documented this in the API doc comments, but it looks like I
only put it in the commit message:

    Note that it is OK to write to reentrancy_guard->engaged_in_io even
    after the callback has returned and potentially might have e.g.
    deleted a timer, because we are going to require that the guard
    structure itself remains valid.  The expected guard is the one in the
    DeviceState struct, and devices shouldn't be deleting themselves in
    timer callbacks, so this should be OK.  (It's also an implicit
    requirement for other uses of the reentrancy guard mechanism.)

> One scenario is that a malicious guest arranges for the timer callback
> to DMA to shpc_write() or PCIe ECAM rp_write_config(). Those functions
> can call object_unparent() with our DeviceState. When the
> MemReentrancyGuard is assigned after the callback, that's a
> use-after-free. I don't have a proof-of-concept but I think this patch
> series should be designed in a way to rule out this class of bugs.

This entire class of bugs (where a device is persuaded to
write to the PCI config for itself so that it ejects or resets
itself) is one that:
 (a) we don't handle correctly right now, in multiple ways
 (b) we should fix by having the PCI config writes check the
     reentrancy-guard and reject the attempted write, rather
     than trying to individually fix the dozens of problems which
     you run into if you manage to hot-eject a device from itself
 (c) we wouldn't have at all if we modelled PCIe correctly, because
     in real hardware memory transactions from PCI devices can't
     hit the controller/root port registers AIUI

You can find a patch of mine that has a go at this in
https://gitlab.com/qemu-project/qemu/-/work_items/4895

> (By the way, aio_bh_call() needs to be protected too.)

That's the "implicit requirement for other uses of the reentrancy
guard mechanism" I had in mind. I think AIO BHs also should not
be deleting the devices that own them (or their reentrancy guards).

thanks
-- PMM

