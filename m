Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BDA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 13:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y9Yr/I+a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXIDP-0006Cq-RQ; Sat, 28 Nov 2026 08:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXIDE-0006C8-L3
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 08:11:32 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXIDA-0007Il-NI
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 08:11:31 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4e04eda5aso65586467b3.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 05:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795871484; cv=none;
 d=google.com; s=arc-20260327;
 b=dzqdpHpN5Rip1GhCYlythDM1l4FQoqreuJS4M6ILau5eWJdlA9Th0YDTPDyQsN6cdz
 OIkwxbyMg5jADjZXs7QPRBt1QVN8o9MqANDPJwgEOgQRZZMUhw5kQrqIUaI8/dPsaZRk
 cy9TmIRCWYH2ACFEs02IOq3VvNaRrK+Bx0pB2XhMfUHMJ5GInFean5DMUcKvxW/sgl+2
 kh3HiS8xl6BX5X3igutTWorCpm147NnGTFedmAZhLOE3Ls01m26iSyeYGpRFCidugo3J
 sPt+Fim3hqAeihlmMIDhznlJxUzfeDrohb8Cu7Fwgrpy6hmPpxYgp69Z2TC3tOab4Wna
 ZvpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=QWppRPDLY4cEJzSYKbQOzfDII78xvWbAGmkCmu4fpHg=;
 fh=6CE8jxAqEF526HSqlaLPR86Lv+HXvioeH5JzMC05K3U=;
 b=jZAblB+4FHLClElH6Ma7nWaW+sd2x4GUeRyTJr2rKvTNyeD+vxrlK40ZLsjGflx3Mi
 tTnLRp5iAh1rYjzLVvKx3XqrjOOhXtmLkxgWOzlQ+ZosrErlwaDSO5YysMFM/mXFxjAO
 IPszrAT5Cvfqme5H1Algu/McZJDLMjuk7xfvEXQh2RkIloewYZiu+UUZMygg7MaZ9CDS
 +CYZB6PS5YO4u16UBEWmk8w3fGLqHtkhnEg2DOi3Zs3xDBWSVJ6Ad1KQQGA/eQ/j40yu
 5BhobUchJguFkCmgMvDJi+gVopPJ7XyDMdRAciiC5Q5r45MJ/U7KHjEZFjsc8D8WXua7
 RGiw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795871484; x=1796476284; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QWppRPDLY4cEJzSYKbQOzfDII78xvWbAGmkCmu4fpHg=;
 b=Y9Yr/I+aFaCHUoYpt9LPwbq93CENPK4NwXPQljD1BLsFJztjrdha8umnhDV06EeHhO
 nJegApo9nWoT3rDQYjjWiHmpmsdUO5LNslLefOTV7tWIJb/Q/afaGNYJPo16D/u8eqFc
 ReNXHgqW+dXLontCgQipZ1fEAno5JBrgZhjfbWpZNjTkeYSQnD/HXilRlqqh0AympAWL
 EVGvjkcCg9jtxBJHy9S6XU6EKq7lgW3zpGZDXM7PQAx7aAmWsfh/LNslI4RpJd6+bm1f
 V5Kn5wtNS9xfoCXrzjmFLT4E+AnlzQSHyYHfw4ZZqztosQOHhVou1UHZk8XoriMt5+4v
 CQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795871484; x=1796476284;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QWppRPDLY4cEJzSYKbQOzfDII78xvWbAGmkCmu4fpHg=;
 b=AcJ4HO4xbfgNdgbGAFN6AXZJpbylYC1DRARPslrGnbL29gwpatIc6gu4dfPoONfXOV
 c/YJtgSGNJfEgaZoKa5e0p1zqOI05GHse0VacVZqwug5uObhQ09ysxp5zjpwCcsuUSqs
 sfmWxfqRSAqLFGuuRrjscmCMm/VSDR+UdZD9BB7baWn3OxU7sBwXvyA9a6OzvzgKaqP3
 Ap59jKRkCa1NCqg/TU3hm2Z1TvNN81XeKw2CnTWeXO7jRjE1WcPrFl9UmJaN1we/Ca0l
 VdBLfhKfZrtyF4z7vdBphs71ObOXI/J2XSFVaB5dzi2vWVXDgt44JMs3t3RlzI59W700
 eFiw==
X-Gm-Message-State: APuU4Z9uUgGw+ZYB1nsob26D1QdCtfZ2vlrCseLxK7nm75edESPwPN8Z
 nRAIthjaF9igE3cN1bRMJ43aRysrquarn4nQqa3s+oHFGw/ATVL+zXyAU0WNNk/RG181y9us2uM
 bL6XyyQv4etBDYyXZkvbxAEcXKTSWj6NjM8ePtoCd4g==
X-Gm-Gg: AZFdTZfZr+e9v6hyHEQ/4PG1qAzY+ryiSQBcoBlVdT6C2f+ap6f2xE23isk3aR6FuqS
 6U/ShIqX0COfUv4UIBIiqDoDwqtHohpJKy5AjwDPjpb2yLFsPpft9M8O8ztLCqRqKw6ELxmJkqS
 1halWfERQQtmSVR4iXQAl92cInV8fzuAfLsDKqT8vs5KXnZxi8keuosdQYlMwtIFrWBDX8/lG3c
 K5CGe1IaVU1/3lZHhCWYln6jgO/nytidoDm1wgZyBcpPH0kvjn0H60bIUO7T0AFFx8SY6VkSgTL
 2b2FODh+MhVFYx5w6kTa7BKCW5Z7DAw2QAKpj9iNsyO6+umppG2/K7xM4QMqQ6h9ALF51IL7d2D
 hwN2S0wPc3MJjPhzWy76lbtmltzpSwNgCqr+bkYiaNtFa1GbaGZr2oPXybl09XJbPH9DKX4v1D8
 KOOHD7gwZ/c2Bs9VbMpWaM
X-Received: by 2002:a05:690e:1382:b0:67d:9d2b:91c7 with SMTP id
 956f58d0204a3-67df443cac9mr13851067d50.54.1795871484565; Sat, 28 Nov 2026
 05:11:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com>
In-Reply-To: <20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sat, 28 Nov 2026 13:11:12 +0000
X-Gm-Features: Aa3M54p1H6KwI9EFZFGky3cl-_kfpIH-dmBZ_gL2paxWVjZIxMmMWJg-kqUgJU0
Message-ID: <CAFEAcA-VwWu=V=2MTB4sor=y1BZ6hSqse1WQUSOVKVAL66W9iw@mail.gmail.com>
Subject: Re: [PATCH v4] hw/net: at least one TX queue and RX queue
To: Andrew Nguyen <xmphyr@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1134.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 at 06:03, Andrew Nguyen <xmphyr@gmail.com> wrote:
>
> Previously, there was no check for a minimum number of queues when
> validating a VMXNET3 configuration. Therefore, a migration state with
> zero RX queues and zero TX queues would be valid, meaning there are no
> interrupt indices to validate.
>
> This change will require at least one RX queue and one TX queue. Although
> there's no public specification for the minimum, zero queues just doesn't
> make sense. Guest software doesn't tend to program zero queues and other
> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
> vmxnet3_indicate_packet():1052).
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
>
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
> ---
> This is a resolution for issue #4729:
> https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
> a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
> queues is accessed anyway, say, rxq_descr[0], it could have an invalid
> interrupt index that was never validated in the first place.

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

