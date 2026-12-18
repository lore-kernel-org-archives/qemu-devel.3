Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB27C60A3809
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Op69cBoY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVmF-0003aX-Te; Fri, 18 Dec 2026 06:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVlr-0003WR-7F
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:05:14 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVll-0002zi-5a
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:05:03 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-680abc553baso453998d50.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:05:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591900; cv=none;
 d=google.com; s=arc-20260327;
 b=YKRpZPQ3ETtcdobVVZ6e9w7PkuxFZ2rrLRupmeMAPxWiV6LALbh8a2rcTP4M25b3mI
 6rHgIrC2urfu3Ykobf197EytPQdVog7YqCuGHYb/c0sl48ANll2d6BWTJPab86V3ianS
 22l6Rjw9Pta7t82pbH8QGRXv1uNoKpBdtVhmiEWS6GfAwqKWdFC9/NOIxoWF7SKdS7Rk
 8Zzdx8V6RxYltxl8l0xKW5ORtO6HmcrIz2xoDBDfevl4i7BYRdHa80TaRLyfVmehAGzx
 mSqdQyZmTyn5vtCwqTTSfmkuylA2EsaKBJbZ7jeAo6oGK0sI51vKdKDVMcb6V0Se8V+D
 afGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 fh=/2pSzYg7xpABCLjUJijFQguXAYxZ3yEOs2Jd81VRGhs=;
 b=GwxTfsPonZ/Ufy+chN6illX/Q4oXS30kBGaQoTmWGqVDDc1nmNSM+1GKRtajCRIBO1
 xThaIqAzqLg3EQIKkeuUU0Lujqcjwy1rs4H7oGsz1Gf+NtW5Mu6qPGWKEAJilILN42Sj
 NcaQaVLIDa8lwwNaJCBAqqL4tfYEB7EWOgb33cVlrwUPkawdfqTVVc2FSmYHEh18CK+6
 M9CsOg2cE3XZvxQOyf9v6mcGywLOO9mVQdEwb/PzpAFzIi5+mRqsgvOc3D2aEfEPaRqT
 /dxBZsbaHilb/Xq+gGNsIPX0WDenp6kpC3P5oi3X+TwBBxWyVVIvKNuoYWe6k/ELP365
 XwxQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797591900; x=1798196700; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 b=Op69cBoYtuHqbcUHZ41huUh8KPArADk9R0g89GVMrzz3dMU1Zy2BNxJOIokq506KSs
 WBfyjQ1EQbeuVv8RuBb5EeWb3ZbjavnYtmXqvrIvwbnY0mvuL/eTUy+9VMfakRUcp/Rh
 wiLG+jGpdxsXH5f4ch3RWA3eDU3H6hwrZQTBpakIVWsO29nsiVl9Lzp01FglwyWGHVI0
 tI7ZtEcM+5MEmQhOOi+6Xq2zhmpUFWfMpYG3vFPTqSOPGzlgME+8TOvP6GJkTCnpVpql
 24v9LuK/rdD1T4vfAPv0tfcUjDN4V7LCCJppGq7sr+zVvFV8wwHYyOAH1ctQejJoXhXh
 1FKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591900; x=1798196700;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 b=Ha22IW7dLzaIICZbADzWHVJC8PPNvKlPDHMet2yCTgExb4d519tPbUAsU63Dtz0n6u
 QIUg0xkvK0oZQdUbHv72acMR8YbnHPXh6mFPUWhsmGvj6Rr2E2vUebNs39fwV3lWa1+M
 c8TIpPx1IEvVR2YX0/92qsyZVwN8B3ekTLsYtTVMMzLT/GnO3iDk0qk85jy28uokKyYM
 wd+jWQxZdxW3tR1r5weyOWxIeRxc05kf1YhPSKpyrE2RqFUp0HzN1P1+ekqCZvO+IYUS
 pBFftvcixk/aoF542xXsfQaV6GtGbyhkSEmLgrqENKdR9n/HgmwnNvBocGpxTlgU1o8k
 OA3A==
X-Forwarded-Encrypted: i=1;
 AL+hErGkNLocYs+WHu3BGoN6GpU+TQM3PI4GkXdTRwXvXfpnNAxOpptht9WZ9XLtZm3zKpfkS4vdI7eSfbsp@nongnu.org
X-Gm-Message-State: AB4q+uG2SFv+36FqKPawGgrLR+O5c1cAkKXflPQmK0gEEtbCdX1U6tLH
 392QcV88ZywlWr0805Z15RQcI54dflI8DlogKoXCRzArKeiwolG9EkxWWMzR88fDYbrz/9F4J7/
 otzhpvQXwniR0G511hUZr7kP6X8+MDtdhGzGXV/NFLg==
X-Gm-Gg: AZFdTZeFrPhTcM4ayVURehNT4ML77KtfQCtEKZ6iv8c61UZH9/MAO9CO+tM33IanEFT
 xOS1vRHdRxieXWjR1Q2mS8yohE4GVN0RWplIOmwy4EEOHtIhaV4I8btIFMHa9PZBeSY/MkmozOA
 hA81y3u3fu28THoBMVIbEbIzB+LZRQ7TDd6joqsq6ZKgkcJLdzxL5M6UvjrvPMBAwtORdKb1PAx
 3pUbja/s5Ea2Kwfp3QjT9wDBwIFdVFOugnbEGzpX6WVt8BTpQyPF/VGRg3uhssbX/xKK4fYOInP
 Re41UTtdtqzEgpkOByAT7rNrc8veOIVEPpkaaBpKJMBpRMOKP8ZkQgGarEb8QT6u0rXmjNFuqC0
 Wx//PT074LZ3UAflJCjVlpDZVnyK82x2IMV0SgpG/di0VPfLhzoQkVTmECdWf1g+4Qpk0XE7/iv
 ArwHLPW/ZbEim00rQ7WyksIYOH/Rk/H+vwIYmrX+6LUg==
X-Received: by 2002:a05:690e:488d:10b0:680:73d8:5885 with SMTP id
 956f58d0204a3-680bd4b1934mr1469819d50.11.1797591899675; Fri, 18 Dec 2026
 03:04:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118135631.3563037-1-rdondi@axiado.com>
 <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
In-Reply-To: <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:04:48 +0000
X-Gm-Features: Aa3M54qkRkSFHhoAWYfiZSPEbvUCFMz9wDg98HpoH1_5x4HMcrBKA97pSQ_OOf4
Message-ID: <CAFEAcA9Y4Eo7tajoOaC=1XEf3uP3MOiXoKUW54XKbT5Z5uQS1w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
To: Ratan Lal Dondi <rdondi@axiado.com>
Cc: "jasowangio@gmail.com" <jasowangio@gmail.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, 
 Kuan-Jui Chiu <kchiu@axiado.com>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>, 
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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

On Tue, 15 Dec 2026 at 07:30, Ratan Lal Dondi <rdondi@axiado.com> wrote:
>
> Hi Jason, Peter,
> Gentle ping on this v2 series.
> Could you please take a look when you have a time?
>

I do not at this time have enough bandwidth to review any
patches in the "add new Arm board or new device to an Arm
board" category. Where patches are reviewed by some other
established QEMU developer I can merge them via target-arm.

-- PMM

