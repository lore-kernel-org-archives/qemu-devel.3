Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77E7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gLFchJ/J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYN2R-0005NG-LB; Tue, 01 Dec 2026 07:32:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYN2Q-0005Mr-8Q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:32:50 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYN2O-0002KE-Ly
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:32:49 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so80510675e9.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796128366; x=1796733166; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NU8Aoi0PEbQoS5dABCdPUu053aKDKy9aeFamQZ7P8GY=;
 b=gLFchJ/JjETxuKmZN/C9M0N9PqBQe1R6fLORbLga4U9vNvI0WB2FwzjNhHil047ShO
 6tt5e7/PWq4+WeFuRqyHW6M+9kYdTvlu3zSf9XKA15LclTdQsOoBKtcgr6MDM5/x+Zjx
 toMpQSlOOdgw6HKH7LkOLzzVaBee8riPdraLTlG/8QoTXB0lC9cJ9j6YKrNQMhtP5JjT
 DdTGtgzfInKGILMjJ0oudTckaioSYVNMRkZRgHnTHJ6VbL6T+CHWoCbZUBEx50vjtZDR
 E2oQC3aY2ARMnpaBGoWZl5enQV32pknUqrF09S6/CfKS4iclfKVfs0OqoVulRr9RI4h+
 M9Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796128366; x=1796733166;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NU8Aoi0PEbQoS5dABCdPUu053aKDKy9aeFamQZ7P8GY=;
 b=Xp65SUrxBDg+Ym0OEBvupx/4OPAAOHlNALaatY4KNO4ieYCOECkbJMbOvbDeuNtrjG
 9JdgyzWkfKRLxF9WOXc0y4Wa0LfF/SpwkDpBBHvOW5OwcL6BOCyBmWRpcf2DhCPqSBK2
 f6GHjB+Oa9YgtSY/VU4/hT/gN71UOUwtCns4WMYL4iNILPl8i27bQl1ST1ZCskqZkvrA
 vVwSWDQwWLJPryu/AGam/r07xdYInPoykla3ZzKvUWchU6sagv89SWtLvRIE2oip8ymh
 tY1CwHZCZJCj7UmEj0MWoZMCVCQAdNbuMh33OlcZinWSA51xTdPszi7ckR59qzd0WpOB
 zV0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFHz1I7+jyeRa2m9YAWQnt4sSREasqCNIR9+eR/KFpBIC0ilm5J4GA8Htn37NgbJavvAlHHy0qlxC/c@nongnu.org
X-Gm-Message-State: APuU4Z9FpzgKKzuObPy3cg3wudnMFPbNa8nYHTYB+5vC/0y/SnSZ5u/l
 AP+Wxegofzo7zg1LRrCfvCNkzsXaE0Qj0jI9D5QGTfHNLcXRAhYYoDf8IWrZaHnzfak=
X-Gm-Gg: AZFdTZdOnoRsUfbqTNxiO7AqW2vIis47j/7mzHZOg3MF6vozQfxXpCU8jVvRjbN2TeJ
 jswccjBFu6M6qGI2VppHboI8H8JE3f6madWOf3I1wo8GcDeMAsQQE0bXIzfiOOBruuLhQowIvqD
 EpnsIncOlH4XU8SmTufkj5JVwqh8pa68sy9m2sZD8GIRn/BDIa//ZwJmrqvvR1QvCnf1FeYsfSp
 2TqP0r5DbWYg+l2i3YxjIUwlUFq8khP9STkOy5u0Q86gGiApLhxijs6GcIIl5Tpa0+6C3j+qdlM
 sdDaAHToM9tPzsPHgefEePmYZU6dor/OII5xsnZ+GpqG+2A3f9xU2DxFZMuD+02+REGda+fPhi8
 /6sR0Gd4TSMINNmjBAIBAYCaKUGcki7P8s0BbjGxN9og6EGenBnnnKYU3QLX9wq87MlGzrjxhDw
 HTvXKYf5J304LXkGPSaZ4DGnqNm3neYLqhc/zWrxrSXuA0f4MGMYwPkg0IfeMwlej3iRIwVH9dt
 Cd6jaXAk6ntlODFGkDWwogd8g71Ftka32dGAiOcXMoLCM4p56Kspvbt1VgMECuAVoA9coELNzg6
 PZN2yc09YTB4roP1R9PJN8GXery+giA=
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id
 5b1f17b1804b1-4bb888130cfmr832065505e9.18.1796128365777; 
 Tue, 01 Dec 2026 04:32:45 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067846esm751938975e9.4.2026.12.01.04.32.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 04:32:45 -0800 (PST)
Date: Tue, 1 Dec 2026 12:32:43 +0000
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
Subject: Re: [PATCH v6 16/35] hw/arm/smmuv3: Scope configuration invalidation
 by SEC_SID
Message-ID: <aw6-azAh2gI7WdeC@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x333.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:50AM +0800, Tao Tang wrote:
> Configuration cache entries are keyed by device and SEC_SID, but command
> invalidation must also select the matching security state.
> 
> Add SEC_SID-aware configuration cache invalidation helpers and use the
> command queue state and command SSec field when processing CFGI commands.
> Keep full-cache invalidation available for operations that require it.
> Include the issuing and target SEC_SID values in the affected traces.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  include/hw/arm/smmu-common.h |  5 +++
>  hw/arm/smmu-common.c         | 82 +++++++++++++++++++++++++++++++++++-
>  hw/arm/smmuv3.c              | 18 ++++----
>  hw/arm/trace-events          |  9 ++--
>  4 files changed, 100 insertions(+), 14 deletions(-)
> 

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


