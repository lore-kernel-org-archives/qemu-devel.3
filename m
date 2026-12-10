Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048AF606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BUVJD5Wr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbnOW-0004ta-IC; Thu, 10 Dec 2026 18:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnOU-0004st-47
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:17:46 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnOS-0001lE-II
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:17:45 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so983975ad.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796944662; x=1797549462; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fqvtfrV/EMwhTL/j4hYf6V6YrBm8j04HFb78r6tjb/c=;
 b=BUVJD5Wrqc8N6vHDAmUs2nmCH2KkwTHPOMQbMVcJwgDyGjQxDWAisQd1Ws7ZD+dXSC
 zqWzJcChYYQ9m58+7xrFovICNx+xuFSL/aOJi44ERrisS5wYsQs6Wf6it7n920WJJvYE
 EtjkPGpfqJ+LF4W56yxvjsKR3JLeC82xVGZiWGZOxb/ojA8xBkoiUKIwNfrOpNifCNiY
 ftDq2LhAItjwkWf3pKhX15wJnhXLUnydKwS/8ZxUMw4fPNuI4jdUZ3B1a39cBsQltuhy
 97B4csoB61Y+2wwysByRp/m++b/GWKFbPqbNJqLBq24s6VEdttn1Gl9oLa0pGa4wK4Lq
 Fu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944662; x=1797549462;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fqvtfrV/EMwhTL/j4hYf6V6YrBm8j04HFb78r6tjb/c=;
 b=ymBykLWSlEE+2iQz9NHRT4/PIt0VzdO7Yvp57WqmOnX7cBYa9fDK7vB8cItGKKrKDk
 Sw8cbLhbx3M72ohBgeot5XheVxwI1LWmQ0RL5C+PCGgmAMTEjmNkvOHVukUnsx32tTIi
 LAk6Q45npXZOgf+dolQpR2i+ghvvrAdaGvJc8y/HvBWSeoG0kJyrOCl4k9fPRFYtE7jl
 J55zaoYa3b5tVr1vU1G1pJtNiGk44OEH16NjnPQvYDBDoQtlhM9P/cspoKhR/gxY5f3b
 DuuG5C5G/v+XsGQjWkhVd47g7J1LR0pendZTFvsWuvZRrJcWssPK7rd0rZ7Ve70+4UpU
 bNxg==
X-Forwarded-Encrypted: i=1;
 AL+hErEr4ShzGwO00/QSAhiKE62Y09m1jc29QDUHkaJqYXc7iF6MS8gHOb5XubgZmZumqfF3lNjnXViPJ01o@nongnu.org
X-Gm-Message-State: AB4q+uG45xFlBGqVMgZzuHjBDDNEeau2JoMaJTIXahQsMQfYJyoyoE03
 vIGKrUIVf+mP7NjvtPfc9bZEfluq0N17+UKhOfUdFltnESTKAyEASO4E9zzhLYM7XEb2nbyXMcV
 7x4GNnGA=
X-Gm-Gg: AZFdTZfVv4czV21fT7247PdNQrYRyQOfAsXpj8zhEjgF//h3cKOP7/NG4AgjYhAbxmP
 488pjdkju9c4DTQLnbVrulejBwAOaIn+RSRVKgHmnY83wrzdeB+/BQUV8ht7W4/QzzAFaZWLmpj
 fILm3ySEdkuGqA+ZnsRW93pCvl/3GCpsu8KxGtfAXCyUyPViWSTtjjT+MZE6t25KoePdHnyvaGo
 oFlgAtkMOjaBsRcYoMrnGvTZPjKQfm3wB4zqxESHEH3+J+tudHysQz+1f158IgqWcKPYo0nQILN
 unfDRqn5b2N9jThF/HPoXyYkyPp9mAYjRIvWQxS2AvzU1PM+qZiyxYZN5IUbW5USW19na8OvKeZ
 IKlRLK5FUKxan3I5UMVcciVRkHnqQmgNZNXCVpcqghj8WUf5cuIasy/k1omjOiY+3QJsk6TfjNW
 89ZwV6+rl6iauVM/P8CGVBk4ocf/xzErFrGDmJ+X31ovePYQKFUS10xR1hxfw0G25zaXFcFvaPY
 wBKH5KPib/j6jUOgpWUDribCbgZz8DygjEiQ0Ncbp69DAGXwIxMYttVRHY4YHx145AxmrxdTOSF
 nOX2ccuqAAp68epfN6UXTEOeBZRGPTtmrceLm7mqipxrr4vNtVMAfYOKpbNGUtggayIWzHxly2f
 r0jQhDdiK
X-Received: by 2002:a17:90b:1805:b0:3b3:bb55:d9c with SMTP id
 98e67ed59e1d1-3b8ba1c2f0bmr505692a91.2.1796944662506; 
 Thu, 10 Dec 2026 15:17:42 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm156066a91.10.2026.12.10.15.17.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:17:42 -0800 (PST)
Message-ID: <90cf95eb-8c0d-43ad-bb96-6c987f0d7122@linaro.org>
Date: Fri, 11 Dec 2026 10:17:36 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] target/arm: ptw: implement enhanced guarded page
 bit
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-2-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-2-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62f.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:45, Mohamed Mediouni wrote:
> FEAT_BTIE exposes an enhanced guarded page bit
> through FEAT_S1PIE.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   include/hw/core/cpu.h     |  4 ++++
>   target/arm/cpu-features.h |  5 +++++
>   target/arm/ptw.c          | 35 ++++++++++++++++++++++++++---------
>   3 files changed, 35 insertions(+), 9 deletions(-)
> 
> diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
> index 5d1b624e6c..f95552e67b 100644
> --- a/include/hw/core/cpu.h
> +++ b/include/hw/core/cpu.h
> @@ -271,11 +271,15 @@ struct CPUTLBEntryFull {
>            * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
>            * For shareability and guarded, as in the SH and GP fields respectively
>            * of the VMSAv8-64 PTEs.
> +         *
> +         * Enhanced Guarded Page is defined only for FEAT_S1PIE indirect
> +         * permissions.
>            */
>           struct {
>               uint8_t pte_attrs;
>               uint8_t shareability;
>               bool guarded;
> +            bool enhanced_guarded;

I think this should be represented as one 2-bit quantity, because it 
turns out you pretty much always need both.

This could be two separate bits or an enumeration, since egp depends on 
gp also being set.  I guess you'd store in uint8_t here, to avoid too 
many target dependencies in a core header.


r~

