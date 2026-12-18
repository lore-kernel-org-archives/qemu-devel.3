Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A692606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSdcj1Sw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebyz-0004Ru-C3; Fri, 18 Dec 2026 12:43:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xebyv-0004Rc-GZ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:43:01 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xebyj-0003KP-Uq
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:42:59 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f045b921caso12636825ad.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 09:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797615603; x=1798220403; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=721kGJVTHUC+s99ldXDc4AZ+dnH+cv7EqIunhlUSsvs=;
 b=VSdcj1Sw4ENTA2EbRDYmewsjr+x3sDCFaCQfsL+3aVT3Z8cpsxMhHyQp2weB5tl5j6
 ReH/w8pOou2bKsrqaI4wTEBVObkV97UPrOQptSOS9YDqG+MypxpPopoP251A679HzTS4
 05ybakd3ngO1goM11KaaB2AzW5B0EKUJFtK6gkRoSD1L8oQ72EbN6VkK4YMFIwqBnMHX
 N0llO+cS8GUz19wTG2dienfsIyNBsOEbtqIa362nDP01l7XhotPFx4Tv4YJNib95I/45
 yF7YjB75OSAVqhXAED3EGQKZeksB6Kf/aZpF9TOgDjeKL2Noi+qsBdkLGkKfFvclmH0v
 MEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797615603; x=1798220403;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=721kGJVTHUC+s99ldXDc4AZ+dnH+cv7EqIunhlUSsvs=;
 b=QCXkKgrcpxa3M7XtYT4JPq58b39tnpzY4ocl3m5SLaJmvvo4S74ij7ArkJ3Ai1PfcK
 +QBF0brzb1sPTb0tQ/ClVKhl9xGaUmp1Yfvoio9lf4qm2M30A30nLUAjMDkupHE2+RNs
 XjU2WLBT7BKiJ+SKnmbHKcLoOAwps8SrrsFvn+tviUNpMoEcKDcV/4Qj1USJJsmtoKr5
 ESF6ujSlZZyhrm9T/s4d/qLEw13udY6pNRkJWyXc8LgPU9Kt2HL97Lp4isw68ZA2ycCa
 Bc1ZBXMy321+2/SPsZBojSOEX4SXd1srwcGZ0d0AjuYzyvWJ84tGHtnTryqXdBIjBUcN
 ZIxA==
X-Gm-Message-State: AB4q+uF1Gf9HRbdziB7VIbV+ShhSmr9/qATQbeaoFqJylcrCcsAafTDg
 XHAK1rWsN3/rJ6FlSAeEeyS8KB+e2ZNTFexrXFzcs/f80M2LdX9fCyBr
X-Gm-Gg: AZFdTZcnyXIjF+ewSwZiGhaHsFwo22XU0lQlLRP1RRYksIlVD++20x6a9XyMItIgbBa
 5cXflEpOcYPrjU3wu7tSWxcY791rXJcdzOHAm5yVGJ7XxaYo9KgLSfDZH33XkoC5BOCdL68bsjT
 3VIVa2MzyY1LtQxECl4tXR2yb300dzHiFNeNKnsP2/8Ylbax+9++Xn34STcHurcr8P1Co5yHzmf
 6UyPMzpflEtVQRDr3WuBuJ0knt02fZJndrzWuvsLrKLxClw3jCl2WVEc3YDsEl3w6mCnHWymT4D
 kZ5ePWiW1kJ/6jSWByxkeup5uaCfKpTuPoXtmzo6X/KYUU21YnwZm3C0PoGrbr5rn8M8RUG/N//
 ojJVyvclc1NPTVsHs9Qrf/xjt7JtLJsKUWK7cUII45X4uT/NCnAdoppRXJ8/zsbjCV55bQaFlHX
 J3871c4Wossu2Zjtjf66uAqWReInVOHgdOyaRlCFdEgBaKw3AytzNuEdFwDDReaNBi1eWcWemiD
 EC/E/OtkaunS2RwozMrLYw9XtM+eSftuJIQIEmV7b06gWAzO+FMaJWSrlCzgVPFCr3uIcBd26OM
 7LN6Oi8Pqbq8yuWq95EW0dZ4jLgOMMO4GG/O8nDH4QSrYYl5YSpANkTXwkI8/9Qp/cL56XDH4jv
 oRIYsp2Yqaw==
X-Received: by 2002:a17:903:37c4:b0:2f5:7bd4:c728 with SMTP id
 d9443c01a7336-2f57bd4c7b3mr18281445ad.61.1797615602830; 
 Fri, 18 Dec 2026 09:40:02 -0800 (PST)
Received: from google.com (61-230-28-125.dynamic-ip.hinet.net. [61.230.28.125])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56697sm99737045ad.30.2026.12.18.09.39.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:40:02 -0800 (PST)
Date: Sat, 19 Dec 2026 01:39:57 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, qemu-stable@nongnu.org,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
Subject: Re: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
Message-ID: <ayVv7b5C9rpFCKkx@google.com>
References: <20261216100855.34564-1-munkhuu0825@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216100855.34564-1-munkhuu0825@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=visitorckw@gmail.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FSL_HELO_FAKE=3.296, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Munkhbaatar,

On Wed, Dec 16, 2026 at 06:08:55PM +0800, Munkhbaatar Enkhbaatar wrote:
> While looking into the implementation of Milk-V Duo I found that its

Thanks for the patch.
The code change itself looks good.

Just nitpicking, "While looking into the implementation of Milk-V Duo"
feels a bit redundant, since we can tell from the subject prefix or
diffstat that it modifies milk-d duo code.

> timebase frequency 10MHz does not match the Linux timebase frequency
> 25MHz.
> 
> https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi

Also just nitpicking, the file name or path in upstream Linux might
change in the future, so I would prefer pointing to a specific version,
such as:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi?h=v7.3

and marking it with a Link: tag.

> 
> Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
> Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>

With the above changes:

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
>  hw/riscv/cv1800b.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
> index 9386c40de8..7fd971966d 100644
> --- a/hw/riscv/cv1800b.c
> +++ b/hw/riscv/cv1800b.c
> @@ -19,6 +19,8 @@
>  #include "hw/sd/sdhci.h"
>  #include "hw/misc/unimp.h"
>  
> +#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
> +
>  const MemMapEntry cv1800b_memmap[] = {
>      [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
>      [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
> @@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
>                                 RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
>                                 0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
>                                 RISCV_ACLINT_DEFAULT_MTIME,
> -                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
> +                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
>  
>      plic_hart_config = riscv_plic_hart_config_string(num_harts);
>      s->plic = sifive_plic_create(
> -- 
> 2.50.1 (Apple Git-155)
> 

