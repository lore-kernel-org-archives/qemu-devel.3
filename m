Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96002606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gIj2Tl/3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9UA-0004un-5b; Thu, 17 Dec 2026 06:17:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9U8-0004uQ-4Y
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:17:20 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9U6-0008O5-Jc
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:17:19 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67da69e7c31so549139d50.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:17:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506237; cv=none;
 d=google.com; s=arc-20260327;
 b=q0ewMVLQZo4LurAhDthcP6RUUZPU0azT4HkgBHopt79bSGCGIgYh5Jlrq/iXM/DJFY
 ZdCaj1lFkkH1cp55/yYkZASCemewwZikuJ5wDQsX6euSNdwF3TWChhKhRDFG1ZuSopFF
 7bST2FYbHQMZ1WCuD5PqJ9xPppnxrmoZsijRqkYdrqDwCU2IWrpy2Ub2QtJx7MT5GFSF
 rvoqXqL3Y5T2qtfhf0UFQTHp0YiEc0EHKpY9LdQyC/wXQfWX+xEHUpHFeB5zBLElL9gJ
 lbm5tYAU18766DdG3QQ/63Tz8IsZOyYrmx5pUVAEhynv5niJCEc3j8V/SFVyKLoqYgN5
 2sZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ePxgFL/wmN8+oVmJ5jUQZELaADlyFV+M/AgNZoAg4AU=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=leO0fcrqFurW4EafNrSOVNMmlrBP2XwI+wqfUur1Fjx38BbRd5LWIP3Tm3d3HDYXFV
 k1esawMEYWAKxWq1UXzheW/ZIL+Q/HQht265lV6zj7TBzGbwJqYrHJn4L1hliAq04t7g
 eE75p4bknKUMv2aKPZ1i/sbxj05HgqmXP1LLBQeHteagKTZ60kHQeQ3UxtxN2GeM6aWi
 S8hB1xsomSysn4PLLX6oPpdFuDbss/kt1bcaJo/eloPL/RP6hDwqVMEINaTDa/HlUyMS
 OiRa5DWb4dBakaaHkZwpTpMKfVtZwFGfTFVM+khxDTzfGLXUgUM7RIg3wyFtvUxB3fus
 AoSA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797506237; x=1798111037; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ePxgFL/wmN8+oVmJ5jUQZELaADlyFV+M/AgNZoAg4AU=;
 b=gIj2Tl/3DLY+YKjibdllMOfd7X4GeyqrO2wKtmlPqFu8koh7WLEEGXw7Zw1xXskn8o
 LH9EZ0wVSJjI7XqHkAr5WqtmEXSJbqQAo2+8LBNSOPjbJRIehlcJyvxnFOLSi++wZUD+
 6JLdkUSqNxF7CRJrlBAO3BDrGBANKF8iq4/3dz7ixr3nUADzxZ/5ANQw0W7cASOuirDu
 PLBj+E64LyTK8cslUmplKZjsXxmtxQmupBC5ecDYluHUxsL2937t81sEdjGZbw6KUY1i
 SH98HUEeXQDSR5euNl/wNwKLpqA7P9eKGfPI1PS9qrRApQZH0UyOaMAHtkkxUXTdwGAe
 ZriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797506237; x=1798111037;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ePxgFL/wmN8+oVmJ5jUQZELaADlyFV+M/AgNZoAg4AU=;
 b=0bFeV6ScSHvGUKOu/lUf7AvB4ptihcEWG7rj/UbNaZAcLQ+t9GJ0XBjwWxa0+iGn1B
 eI3TeZyM4lXC2PqReQkej4hSrPr0clqtmfxZPOV/03CFcH2lwm/VMKegTNgSU4XY1DLe
 rK0ulpWUrQNg/HC+NQjmTOHoiQh32wwo7HIMU9/j7RHC+nu6bKSV9AywCAsiVe4F7k6r
 Dn6Jr78z4vGwrz8dRZPsAtAwkvTPys5Otb/Uf0HFzW4cCPhoU7whb+nGj/tqQsX0E4P9
 TaSAk7grd343y8AkFnkGnBxLyJP41g5LlbZo4kMT3gnqXSzPoBJqiXMtdFYixLw9Tr79
 MCKw==
X-Gm-Message-State: AB4q+uEjbDGM/u1QHZADeMr0FNmdVyjR6sFJirljZM0rjHGcEmYyGBx5
 jViMosldz3dQ/WjtC0wrqLyMnv6rXEqbmhTD2GNbrw+VyGZ7aEdH1aCH2Y+BbnxDUZzH1TJjW6H
 chfDk7m2OdnreOTL1ZmaNyYVbNkRQgD4yEn3qxnbRwQ==
X-Gm-Gg: AZFdTZdMPfU0e0rW0QFfcJtJORM31IVQIj3zym1sDjnqZqTbuJ0ihx1umgrQQepLPfN
 LigzXLWjfDAWQt+VRY4aKNMXXVGVjbWDXMjaxQZoGuRyHOyt9pw3/RMVFT0WBBFa8ucgeIXkTzC
 hxyymHX3A+6wMGVedaA1ipMkyFDxatz2e2qD/ikEHl4/eXIzTErGDNfkzCoi+WY/wVfteTV4IoG
 uPgaLVC6kW39lui5NZ7XNeJbmB+eRNjBJ2f5UQs/qOmS8mzUtTQhIYdCqTO1VTufBsYDOYsPMP9
 PTCLz2fdyTpTa7OWkdz85435+BrUZrpKFnGVj+pFNAw21ksw1zqAB2450DnHNxrPJ3rOkOlLgmq
 noKF+SmCmO7D4OqSa+h/BifKIRn6wldDHhRukvFrMm47r5vHd6xCrDLU1x6R/9pW2ciO5BmvZR/
 KCf1li1UyCEfJ3oItBfzJy2rM7OFIm9Mu5Zx/43HINPQ==
X-Received: by 2002:a05:690e:480a:b0:67e:3e6a:5911 with SMTP id
 956f58d0204a3-680bd5abafdmr345235d50.73.1797506237364; Thu, 17 Dec 2026
 03:17:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261217060535-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261217060535-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 11:17:05 +0000
X-Gm-Features: Aa3M54pM2Us1eZuJhRPv1-3v70xDGbQWVpByF-ugxYqPfaOy3ChjRfhL0d3sSFI
Message-ID: <CAFEAcA_iBDgR9YfWikA1WmiCkZKQzyJdmqek1JrK3+8sg5CfFg@mail.gmail.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject,
 self-reset via MemRentrancyGuard
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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

On Thu, 17 Dec 2026 at 11:07, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > This series extends our use of reentrancy guards to close some classes
> > of bugs (which have been reported multiple times over by different
> > reporters for different devices). Specifically, at the moment it is
> > possible for a device to be programmed to do DMA to its own PCIe root
> > port control registers, triggering either a hot-unplug (unrealize) or
> > a device reset. The device code does not expect or handle this
> > reentrancy well and the result is typically a crash or occasionally a
> > deadlock.
> >
> > The assigned CVEs for this are CVE-2026-144214 (for issue #4895 about
> > e1000, but the fix is generic to all PCI devices) and CVE-2026-132203
> > (for xhci).
>
> I have been thinking that maybe we shouldn't. Yes typical PCI
> does not allow this access but there is no knowing it is always true.
>
> What if instead we move the unplug/reset out to a BH?
>
> This solves the problem elegantly because it will take the BQL.
>
> I'll try?

Sure, that seems also worth looking at: I don't claim that this
series approach is particularly elegant, it's just trying to
fix the class of bugs in an expedient way.

Though for reset in particular presumably guest code can tell the
difference between "I prod the reset register and it happens
immediately and my next instruction reading from the device sees
its reset state" and "I prod the reset register and it might
be a bit delayed if the BH doesn't run yet and so the next
instruction might read from the device's not-yet-reset state" --
does the PCI spec give us the leeway to delay reset like that?

-- PMM

