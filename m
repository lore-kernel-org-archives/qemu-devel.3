Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C87606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ItA6GiaU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVCm-0002Jq-IG; Fri, 18 Dec 2026 05:28:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVCi-0002I1-Ai
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:28:48 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVCg-0003AG-Qt
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:28:48 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-6804a308d57so1637812d50.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:28:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589726; cv=none;
 d=google.com; s=arc-20260327;
 b=HwS0UZ6782ghTFfsddct6pR5/WM8c1CJKM98HRxG7/1fgMMlJeGb60s0LZBLzYeh+4
 ywRRf/N2+iJ79pGceZ4KW1RySZeoOyB4VRhzQbyM40gfkWBnB4vk6Fgt+3sjnu0RLcIw
 j/u1zq5Gkn+tZmGTXzrqyPZVhQH/xRm/u2gqvUfknOkF/Iy2EhyPLhcL2qPeEzeLl3TO
 WG9ziBp2MpbsebykwcZWo1LF8tSM2vwfgVIld4vrVcdPtz21GvIyHMoiMz3u0fKahlAt
 0UyHGRD4ezcxRD6Zx/MTt/qfsa4yFlWOQfloO/RqFCu7RVDgO+ReR15JVhc+iBASUWe6
 BqCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 fh=lEFUOo0Uv9tapFtLi+Iz/v/KGTJMqLhE+7z3jwEhWsQ=;
 b=pTqXK9qUGl44iXcrfUM3E9kxuKpTvE6W4w8pDBV9ETVPSqoiJ6vFzA+P4NWxqTWcHa
 vQD4tCOgc2YGTBSF/P7/fHtpP2GU8f8RjCX2gXe/0AMyrOiIwGiYh1aGizQiYAgn5qZr
 7V30DYHsTRmzjABE2tgwd6MGjW+V4QaUq48XHzHKDOmBtw5Lon+4z8QIArJI9ANx7OKF
 ALLDRXbdayFwt4C4EvA77I6nDssn2bTq1HF8KfL7RYZP0xC2LCkJyQQhITJMoszJEY9O
 L/gDlrIfmWN2nosVPvYkEy3y6A5ujaRz/l3BbzyL5ra/bzNMo6sdhdY5j4jsXNf6TbXI
 rB9w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797589725; x=1798194525; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 b=ItA6GiaUzZxFWGChIxJO2jrP094VOsuJhyvM3hPUeQ/TcVhi/l2H/Mcy/LPIIHT8gr
 lVCVQeBHyVRr5WtmydaihluQhXISeXGkbezloFeYokjdZWFo/qP+s/i7mJwHCiZQz0Px
 l+PP487H0j4jNx2ip1NShXUXZfAV79JC3/K34xlA+nfq76Au78u0XC2ll5GpJ3w2ezAX
 f/72u2LnD4HaVtpT0/uHmmIjh1gXw053ovuPFB3KkYd/QBvR9nVPKzFRXD9l6RscbW6n
 wUTyoo40UxdT0a9doJupnJVxkPU5PCO0zNSLHgEH0b5T3LwfS2CHGMxghZ72PBj9Hdeh
 Z2BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589726; x=1798194526;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 b=Fy+tlLJV7vvw+uq16axAkVS8A2Acjy7qZfkcj+YVm5+DqQcUyyNhXLT8eaGMgQz2Xn
 hujgx+qKtLeskcbofgcZn4wonlMSDHAp+2m8X9ZEXRgo1Wor2qG89MRz50sZFqulWANo
 CcfYqo8AIY4a2qr/+6K5pKQkVUlTfJlhY/9BzjkfVcxkvWlxKJj7mPsZVluQZ/XJjehp
 gK62PtbUhBt5srp96oghlbTJe4FNt2TO/+N+bxBvHpAkuYRPhA9biKuzdyxW6VR78VQD
 zgD3hL2vxBhHaD/tHqebiCq1kWeCrdOcPZfoj0+T7Kz/Ng6bmr7I/ZRvKxQPydeGC18F
 3FJA==
X-Gm-Message-State: AB4q+uGgphVQgMZUAejNTHYh9WREWetXb91h4uDMC3cbC2NwLKqP6iBw
 S76fprztLSl0gBRxg14HBCHGVyx42yH95pxEXo1adng9BINgw6xk6StpwDJZ0cA79gDcSeg0ve1
 nUk7lgZhqwI4vW1ghEDXAo+nr5I5nuxItBzmsuNIt6g==
X-Gm-Gg: AZFdTZfxK77EZHnUU6x649FgM/C/MhB4bAgLA+pLhg565tItMXk9ycs+6zr/MnzZ6iv
 Dg0JxmTMgydflXXeXBZUcb9Z2WzErTH2o/1vtdhnX61nTPdTmVno7tgaiYucTBlqsvSA4Jbep2m
 vMwZxZH669pv69WNS2ixnv9VkjGM2FVYfikpMDvLPAoiMEML7FP4Iy4ahU0wlNroKeK1SpHFefh
 BkOJwJdJkX5QuZ2HKnjzcNU32gvnhdsWfwuvvjqtHeYfC2hfFKbKlFH6B56HaZ6scPvv/aJRWnM
 XhHzX0ZdqwLWZvOoFdfrS+pbUdFL1W9Pxbuws7y42N6co6PPlWVi6FimJEFKyRQ5iCOM2tp3YkA
 Sel7Bnfvx8TBl9qlspUXeQj+L+95E4enRWE0t4yH+MDYWsF//PnB9+r+xN3EYM7xJv7NOUAiZdG
 gjEVehMG7Ku/vXS8j9ZImK96J5DDYW2M+JHOR6T7wn7g==
X-Received: by 2002:a53:ac95:0:b0:680:94fe:fc39 with SMTP id
 956f58d0204a3-680bd4a4625mr2163320d50.18.1797589725582; Fri, 18 Dec 2026
 02:28:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205174729.193108-1-bin.meng@processmission.com>
 <20261205174729.193108-3-bin.meng@processmission.com>
In-Reply-To: <20261205174729.193108-3-bin.meng@processmission.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 10:28:34 +0000
X-Gm-Features: Aa3M54pIudh6Aod000AwiM25Go3TauYlJdSLSrzRBQCtmjMtTJrI8dur8jh2QL0
Message-ID: <CAFEAcA_oG1PwrXSoyUmjAhBYf4AdKRd8-d_2hfDd7fjFS64_bw@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/net: cadence: Support write-one-to-clear interrupt
 status
To: Bin Meng <bin.meng@processmission.com>
Cc: QEMU <qemu-devel@nongnu.org>, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 at 17:47, Bin Meng <bin.meng@processmission.com> wrote:
>
> The GEM model clears interrupt status on every read. On hardware
> configured for write-one-to-clear, a status read leaves the interrupt
> pending until the driver writes back the bits it handled. Clearing
> those bits on read hides missing acknowledgements in guest drivers.
>
> Use write-one-to-clear by default for Zynq-7000, ZynqMP, Versal,
> SiFive FU540 and PolarFire SoC. Add an irq-read-clear property for
> integrations that clear status on read, and report its value in
> DESCONF. Apply the selected mode to the main and priority queue
> interrupt status registers and update the IRQ lines after a write.

This changes the behaviour for five different boards. The
people who know those boards are going to need to check what
the right behaviour there is...

-- PMM

