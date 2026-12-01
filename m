Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE93606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HOS7ebe5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNn1-0003Xb-Uo; Tue, 01 Dec 2026 08:21:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNmv-0003XD-8l
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:20:53 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNmt-00013K-M0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:20:53 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5198302d38so1178535866b.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796131250; x=1796736050; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QFmJ5M8Fb1lcOQ2Fi+/snnxCl/3Xxp9pIb8SU1p7w5k=;
 b=HOS7ebe5cGNmgoijPs7f/Vj79NTGwyx9vqLl/3/ihCREhqy5RBv8IMOMGZP8tamn3x
 9zPzaVtnIrQT4qx38mZKX/4lxrd+jl5yZd3umb9FLQVhowjBum0oDB3bLuR2lBHXzY9S
 q60G4EcLRQgic3yRT4NLeYsXujbmIXKmiLrHMn0gmKHubSmn8sEhSoombNeVM3D0fVDC
 8i/uwb/VgUEye8F0bCRk5J73mbQgx7fwQYfMEO0DsgDaUo4ZiGbc3TkN3+JCCmGsMb76
 Sc8H3Q4jJ7Lei+lwPi3BL+AMmQTRmZwen8T7WK8ieBhpsbwOOScXjZUzJ7uVNq3p4I89
 Y7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131250; x=1796736050;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QFmJ5M8Fb1lcOQ2Fi+/snnxCl/3Xxp9pIb8SU1p7w5k=;
 b=XprSCuMm1B56NdhPL+VKovWeiiRz20eQDrOzQCF5JHyeOyPMT6Bz7zs53gfNs2jGTe
 ktKC16b3F1RRLSOCv2WTbwRta1eFZrsZcjdM1LY/wbhGvV2x5T3vHPExOjwL7LGBb4LC
 +0ANZ6C0yRu210UTt8ok5ezrYEaV4BWe0cRUhPMmXsI/qssXXNdXJYd27AdL6xikwOD+
 0rYIT83k+ozMEj8DeUXCw4vNC/G5uLMTDnpkwi7rcssd2EtrXPW3QSh9QeC+PmmX2Ori
 olj0ySDmA/YmlVoPBe+27RmEdTKNx0aGppSreBRNcwuaQ2xazRXm09BtfCYzfsGuJTeG
 0KrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGjedJY4DuT97OgLpG2F1K7Y6Fw/XAFnEr3R3ZtzYOlVAKdGqRJE8BL9vvQnY7ewPpu9oqDPoNZcoXG@nongnu.org
X-Gm-Message-State: APuU4Z+cQw8MMldrFD6XhoBhq7ByQAIiG9Zjm0s79EL1AycMIYAZYVY1
 ZFyEaAVukmaRfNoCDozWnUjijqKQIsQ8FULMMg2iBPQtQDED3FMCr3o1ILM9hwwOvTg=
X-Gm-Gg: AZFdTZeih1dFCGqjxjmUfV6kFCTZgUxQWcRHM2o+025VRM7Ry5rT6IxCh2AjAgW2ukQ
 axu7b7l2L3JBgK7wW3QeVLFYR3P9nQAYj4P6WqXuBhB04ntL9uJ6uWmfy1DEMpr9v8WEvf7Fpfg
 xATtXJmtw4BsjyOAkn/EAagqNbELulCwLbvtA9DXVFCkMYJTbZaYgTDqQJjSuwlYSe4mqyBBsE8
 FoXwwSl3sJBLMLgpMR0wblyjazx0NEhPc9iSbT8go+SI5rWKEmuTehc2dtAShGGLUfo0I/RDmk4
 AdC+Rkq9on5zMFwxbLzL7/ZhkN8G+nmpVn24EWsQUt02orqYSsOc4xcsER/Gga5eLF6j8rOWCXL
 8hoe7W5YTN5vFMxkQ73X4inX/x5E4EPx4Rfov82vztGc3rFOIwS5Pt+FBjI7ZCiw+vQwgcKTb9z
 drSwAc6vAAzqRniZlR2sttJm6jZhKm2U2qnl95WdaU/NuWmMRMfu6sr14rTE6WU13zIy0BCWgIo
 ms8x8+hHckb/dXO7uObJuhVQB+sotzd0mDy6ing7K6WqKkIyhJPg4O3v/6fokeaIAqP8qVp7W1u
 LzialPAhOIs8NgEsGZZc+uZqw9Kuwn3cI7b8S9NC40b9GLU8LD+q
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id
 a640c23a62f3a-c51b3bf1f93mr1615703966b.39.1796131250032; 
 Tue, 01 Dec 2026 05:20:50 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae688f8sm1290205266b.25.2026.12.01.05.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:20:48 -0800 (PST)
Date: Tue, 1 Dec 2026 13:20:46 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>
Subject: Re: [PATCH v6 18/35] hw/arm/smmuv3: Fix VMID tagging for Secure
 stage 1
Message-ID: <aw7Jri5ACRuVJpHq@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=jim.macarthur@linaro.org; helo=mail-ej1-x62c.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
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

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


