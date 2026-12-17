Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B3F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hEEbQNIu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCnR-00060d-8M; Thu, 17 Dec 2026 09:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnN-0005xb-7o
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:49:27 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnL-0002jn-LP
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:49:24 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-680c5f45206so280854d50.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518962; cv=none;
 d=google.com; s=arc-20260327;
 b=TkB1/yo2SJMcm8Y7McvY+zUdk6UPlIiQXTjcaZjS4CErgVxoLIlz5A8RAzOyGaLbpl
 EJouu5SwS5k1D5M7xMM+rujFt9mqdr6V1aLaAZXVKfFDMWc+qEbyzG6rfVSBSTGSJcrn
 h1RwsbF4tzFWJarhGRbw6RPbyy7rkK5sl/MPfa7cfdZa+yuHg+TKPiFd/KWTQosv4mrq
 4UE0JQ4chsioNiHNbG4xrKOjnfgbIYXI61HYitiloxqOhr47LZaEQDmn3oXWOwnQjXFd
 Sfv5VVzS4+uMiVFGHVGbHlcFPa/uyEeJfPJT/6ncHHL8NgV9dpRDl7O25xbuP27KjMdH
 DPXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 fh=4iglatgEYDIDNr4RPISZefxQGoK+brQExrfWA5TiWlY=;
 b=PvOHju4JtUtTOSCQCF7sREsh0qacQQZ4HjnzJUnGQc7XPkGo0Q5N92PuQo+3f0sVm4
 lZ1mOnRWQ7APVUAgaDPcs0XJq6589q/4CwFinwH/Hce5defnrAtOM2OLLQsnRXoN+4gB
 3iGAYwnvjVIhyW+O/yH7DhKBx/nnNGHEL+ySPokYEpSWTtQdCp795uAd0TxFHvxBv7xh
 zO4uKJShB/AtungyoiglK9mQJO3jY/q8Gxxx3sI5wVHc9dta0+mgfAz/6UQh/1vorBzY
 QC7yLoKukbqFJavnRBj8kiflUx/Oh0FnsRijmYiZCeX4Bj5kZrEuCFNAFDpcCWhKhcY1
 7wGQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797518962; x=1798123762; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 b=hEEbQNIuEREvhEsFCFK3epfmaDiq9NbolAx0CD5cgcleI32LYxFKGRe6wag+G/XEhz
 ZhPn/sTSGo33ShdqRgRFszh3gEZixOFrZ/QR/uDsN1vAR/nYVRwy0cnYaK5U4Oo5ICH0
 82+A3rtheXNAUAAXY5LNg1ZOI+ZqW/tSJ+oXN2dANduYLT1AvXXxOZlG2qjpmVE/25tr
 cqmp4OXsAmq7QHQ7/nXrDrhPXDdyjp6RgOFxCTn2LS+dMRVDAb3qe20U9/4K3mo0s2zx
 j1P7LXjWf6gxhgxjartb199dTFFZnzld3OBEm1e7lIOR13GU4Ntp5CY7u84j9ZCqCtOa
 4asw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518962; x=1798123762;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 b=OTYUG/CVVotz8qgiuEigjCITrfOqPKM1lWjXvDBDmpRkr454+FIM1cROpNqqkJg75Q
 d1b28MyvQKYBrtLLya9nxum8AxSmK4RHXr5st6ItqwBosvjZhi7vSG0mQgZc/+ixrzdC
 3OA30UDPLdrzC4goy8Ge9+q4qFngKo5Gt78KNS/2vO+9XUbjNjazLR0xb1vinSL8RjfU
 W3rVqgG8sZF6vxR/3lzVnvipW05e9x1/UNSVXha/2sbN2uZKA6EOUsFtDjo/oPFIHNxi
 X46nsS1p+JOKFBIrl3BKiDUpYwrIs2MwjdDbTAllXkSdXYTqNYt3zdCIbvliHYCl08WZ
 zjFA==
X-Gm-Message-State: AB4q+uGLjolT8209KkHw+BPi85Kxq98wRJDqtfORdF4b+woKZyF4aNWK
 QFz10XTCNBoAmFeUf1TIKiB+aUqCEm4Y1KswIgFL9+3xflkm7CoPjTpiVpKz51P60oSfY/LSeVE
 WUdkr/2hwUv7rpTxwrPEeo85zd/pWlgZhRIntzr8pXw==
X-Gm-Gg: AZFdTZcVlGMoaWWHGfuLTOir4GiXGxBCNZxgIMPLPo1SUlMX523xx/6+lbgoI/MIfJp
 1BhIQIh9q4smDh4002wZsEuXi8exDEHWGR0k75eC0OEbj3OCgAaW+1VQwah2W3Ms4o79ojtMu5t
 /0yQwadMYHn4krH0cfQrrB7nQUfphoH4saK8k4RAZANaUOdjTPnxdTGITP+kqXZWqAA4xMVtChX
 NPF86Wc9S9haVFooVWUrFGexmsIacHLqSvpmXmBW1GHwH4T/+tQdlTdO/H6c06zxusiyZORW8+b
 U+RnoqgvyDw/Xei0MuGQyItrIlDQIv4cSMgFecBrqWuPHVEOT1e4I3Y7K5BIgO9LVlA+O/ffbPU
 C17qnPKaClj0X8TOC9Bryg3M45tUYiACXj8KpSz5kB6ubSihPdZR7xwezgTdCgqrL1V4s8bnd0R
 ViqYTX2pP8nSCG/y+Tr46Kb9nie576dMur7nfoULrd9w==
X-Received: by 2002:a05:690e:439a:b0:680:4750:929 with SMTP id
 956f58d0204a3-680bd4b633cmr370824d50.21.1797518961934; Thu, 17 Dec 2026
 06:49:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214062622.5172-1-q1969730106@gmail.com>
In-Reply-To: <20261214062622.5172-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:49:10 +0000
X-Gm-Features: Aa3M54reYsdxdirhnY3ebNqVQ9FLWIoPbIu-_x_DqVheqmu7JexfqF2WBGdkPCM
Message-ID: <CAFEAcA99aEnCBKerVYrK16Zz+7knV6cjvgo83dbxkgd-z=3oFA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 06:26, Wei Zhang <q1969730106@gmail.com> wrote:
>
> The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
> cp15.gcspr_el[2] instead of cp15.gcspr_el[3].
>
> Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
> writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
> causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
> 0xfffffffffffffff8.
>
> Point GCSPR_EL3 at cp15.gcspr_el[3].
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5172
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>



Applied to target-arm.next, thanks.

-- PMM

