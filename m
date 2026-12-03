Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A799606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=beni/az5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9Ah-0003LU-TO; Thu, 03 Dec 2026 10:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Af-0003JB-WD
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:56:34 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Ae-0000bj-9q
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:56:33 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso43605e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313391; x=1796918191; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ao/g9pktilKlE2H/OASvq6QVuRhD/5fkfl+VFE2PvCg=;
 b=beni/az5aVd4+NLj1U8FlhrMLozH1vG9/wZs9PeXlQ2Tms8cWaeBOOdO2Y6iG4Vn33
 rJORv+Ckxn9YQpBDXrsskcPSeSh7qJJWClVfR8tGBh4eu6cz2SQj6CU/omvPUDEmJyCl
 GUfsFcobIfE8nPmnv7gBtVD829fZjn7Qr5HYeYjjt5Ip+7tUVG9N/ydsFMNB9WUzltft
 hETCYNdJ7IkIW58qo2pd+agUP3YhCOJWL0JnYB2ZLjkA9/eqnrLZzIkwwQ3EVy+aYocJ
 1R93woo0ghffmqaAAWVkG+KKXXY+MTOYaus1gpFxgf5ZrxfP+cEBoXYOslAPc++Nv31F
 DDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313391; x=1796918191;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ao/g9pktilKlE2H/OASvq6QVuRhD/5fkfl+VFE2PvCg=;
 b=ataPtoTvwXexIFqHwbXdi+L7AVpju7awcJKkZ0v6ovGxJyMqht/RfsFk2vhCRSCZk4
 zoQW4vw084KyGR2Mni+Oi11q5XALpx2auSXBhPZSyblAjl9bAs6rYvQ11pBhYDEUDU5X
 cTBrLZ9UreLkTKSEff6Pnhis4FvPEwwtq8HddG8Njt81weVWcwiAZVtqPS6iH2awzicx
 MVlKg0xaYMLHSadYVfla20wTtPnbWxKvlmqLMaFhVJ+3RIKUjAnAcmQPctTpbV9ibyNq
 PMZ16MsFoNq3ST5ki8shkJsQxdmX0HjUJ4hujzkov4muCgPr81XG/OFGsgRB6Zv6zsVK
 I8dw==
X-Forwarded-Encrypted: i=1;
 AL+hErGZHYOz3G0mbWX9RI+W5OS+WiRfqq0F8uF6adk3XnP03W1Ho7FFDdlAM/NGYUlPxLwVdoJUnAap6Luk@nongnu.org
X-Gm-Message-State: APuU4Z/SxYuCWHjx+2IRCWRdT/XqzfCDrbQXaQsfBOBhZhN4FFbH5tRv
 tsZ8STKZ+iWxXhNoqniwY+Rnw0/lwC38/tNKCquRtY7QFON8asy/WAeh1nMTLPZcAw==
X-Gm-Gg: AZFdTZeYR5AbtlDQ9zbbOmRbpUkrm7umg70GbNGlAxSX5gpfEC8K3wH9CJu4Z5oi6kB
 gjh5fGnnBAEweyv5rqITjkpD6/Qz4xfIF0PXOGh6PsyJ7SQwS2JyNJA9JepDqG1j8heceXUiAeS
 Dk6livMzHBnAdgjKDhLQW0MhV5hx8sBXzhutGNfmPFBsYKVq/paap4MJeYexvHEcjIuxKBU44IN
 aoevkdZE1McesD9WhRlToGfD0afvgm/ZHTH2zq6n09Tb9llX3bYTptJHLF8QOamAhpYJqW1rgsY
 DmxWH/3+YdPpT8n7Ea/9JKbqlnkgWQLukzI1xqneRjGdDGcXYEd/d9+PO40OQW5PzYxaAUTutds
 cHcMa1NO33uRxjSaL4WNe1Rju2UoTI5EdTPcHscMJAPMswFp39T6ZfzLhLXju/oIK1npgEnLFaA
 8VEpEqc/ZeBWBNgleuXHUqe00tkhODWNYNvUD9wJr2303KxdhpV2JzzYMl7mKBsS1dzWFAfRmex
 uW7v8xnKO1Mu9mIGsMVzko4SYlAvqB7oF4Paa+/E85au3N2cBVmFP4MqD3Wv0S2SxAiwY+jlSjy
 4Gf5XDEGJ5z1eOBKC0wk1oJ67cGTcotBWtNVpJHkscIVc6ncLibID7G/wvHa1y7WVgiXJA==
X-Received: by 2002:a05:600c:4854:b0:4b5:bc5b:c5f0 with SMTP id
 5b1f17b1804b1-4bbe254f39amr652465e9.9.1796313390281; 
 Thu, 03 Dec 2026 07:56:30 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm84606999f8f.51.2026.12.03.07.56.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:56:29 -0800 (PST)
Date: Thu, 3 Dec 2026 15:56:26 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 18/35] hw/arm/smmuv3: Fix VMID tagging for Secure
 stage 1
Message-ID: <axGRKk85_XPudBrt@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:52AM +0800, Tao Tang wrote:
> With Non-secure S2P set and Secure SEL2 clear, decode_ste() tags Secure
> stage-1 entries with STE.S2VMID, while CMD_TLBI_NH_ASID matches -1.
> The mismatch can leave stale translations cached in the IOTLB.
> 
> Use the internal no-VMID value -1 for Secure stage-1 entries, keeping
> Non-secure VMID handling unchanged.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>


It doesn't make sense to have fixes for code introduced in the same
series, I believe this could be squashed with the previous patch.

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index fc5cd46d1a8..93d5b900806 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -643,11 +643,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          goto bad_ste;
>      }
>  
> -    if (STAGE2_SUPPORTED(s)) {
> -        /* VMID is considered even if s2 is disabled. */
> +    if (STAGE2_SUPPORTED(s) && !smmu_sec_sid_is_secure(sec_sid)) {
> +        /* VMID is considered even if Non-secure stage 2 is disabled. */
>          cfg->s2cfg.vmid = STE_S2VMID(ste);
>      } else {
> -        /* Default to -1 */
> +        /* No VMID tagging without stage 2 in this Security state. */
>          cfg->s2cfg.vmid = -1;
>      }
>  
> -- 
> 2.34.1
> 

