Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B77606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CTzGtK24
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc8os-0001yN-8U; Fri, 11 Dec 2026 17:10:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8op-0001x9-0P
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:10:23 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8om-00063l-Kr
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:10:22 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3282db206d3so2965254eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797027016; x=1797631816; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qPrQC5tMmpoHoGKUs+ezQhvy/m0pPEe6vSQaoC3QjJ4=;
 b=CTzGtK24RpoYaFZMyv8A1Onmb3nx7jhpj2T95zm/+HRV7l46d/jgVhG/ZnnoqQQb0C
 6qqx9qsslteFuvsEuE6Q8kEJneMcDTrnStKRvw0ePOvbBWMFFMD6xuAo/j+e8/c4tk3j
 nVFJlyR9vr+bWrcJZDRFPNCfyuY1zfMJ7uWQ3hMdiwFQNDg+/qyy37Ouk5AiOjymmag3
 x0bjjExYMjtiPt7XpkqpmbBrbND45Yic7LV/Pt3a1pkOA8OuhOG7mDnq+LKZ6ThoJbDD
 CYyrfPjgmEzD5B5UV2IYzjWNZyzAZ9cbcFT72J4dZ3t3L4ou0i/qDoQQ04NlsNEdpGDv
 9+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797027016; x=1797631816;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qPrQC5tMmpoHoGKUs+ezQhvy/m0pPEe6vSQaoC3QjJ4=;
 b=rhZAGInOMey1h6vH5SUbmBo8GiLgZzduaZjLdJMaB8poxEDRyy/uIhi0qpSLtC862R
 91rF0aUy+2UaHJzKz6PO5n9oGQuGlHYK/Mv+ipkRnGGy+ILts5KqWcmUvvmq8xAGuuMs
 O6QfnQmXOjfIOmSc/NFqerPzJBYuEbRXHhS6Umvftv/CcGf+dLGTi/s9oJgHkC7UZvoO
 QYVQzr8bux0YZRBPJVYi9iZ5EHRPki7bNgquWqJfm2KTeBKk3ySDb+prTPCtEnuK5zz0
 r5axkH915+0L5qqA8SQsZrsN3bLvqhOrQQMZErnrI+rMtVW+POqvUcHdpYWG4LwamAIu
 8joQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEWrQlnCKbrcj/qZ5n/nBePE33jBcB8ao17ytPkubSPG5V1P744BYYjHrrGgA6cjLKm4XPKaxzpx91K@nongnu.org
X-Gm-Message-State: AB4q+uElyzR3Rm0sISlqO0BahLCrXasEMnCaMdwz/j7R2FBw7eR6gNwG
 SrD4t4IoICKudHJwiYv7u7HAA6jijcaJKr1QIAQCjj4lzrsiqJDJspKYdgrgD0lCoOQ=
X-Gm-Gg: AZFdTZf3xtamhXK7f8swle8FEVBk8p0XS0FRu6E0uCrCIbUozmXuk2o1AF+97Hg7gfq
 rnx1r1DWpS+SIobLaCVjW31Fz1A/QVT0YHS7kBfrWayEHZMJiRtsltnk7OY7+xGCbuVe1sUPKPz
 WTu6CT7/79zDxtGhT7BXz4neLI6EP9yA6BS+7s91JrUt1+YZ+Tce6PfWAx4uOzY6HFGMtMeGyjh
 8Y/vOvaw1XJbKJo7JFMXF6mcTkQ2G2lVVrV2gtlYmRNXjZO7t/ll9p+HyxPJff6NhIYb0ZpC0K8
 TxQgmWO9OOaMtZAHrjDauRVW1Tnqi7I53FyPoRzs+sZX1a8mxtqzF/zGCZ5KnyFPOcf4apsvzMN
 wHi0Cvs8R36nbdC5YtmkCTAMeo0DQuLPVJZDZHGT4XfgIF+6144B32hNnWB87iMAWQRX7mmo5gp
 54MmGuIGjqtc/wbDS31oZbYIBwGGcmwarHdHPUNhE6c4MsYnlqZ32B0ClO4n3Bna2I8nlNvQGem
 MG2zat4LEnmuVKa8YKsksQQHW4uY8FGhua/TlQPQmDLDgwWCBG0jjkckQ5ovjL4euA3/t64uWwu
 6K+7yBk5eQXnVGo06IsSO+nJ+W/OyFgRTiCMz9Iq1UbK+xc0SnZ0N03TFlDrjnEtMooMxYcmjus
 DpnZVtjFc
X-Received: by 2002:a05:7300:cd87:b0:387:3d9a:d2d4 with SMTP id
 5a478bee46e88-389e35f3692mr4159163eec.19.1797027015957; 
 Fri, 11 Dec 2026 14:10:15 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f39599acsm1440643eec.18.2026.12.11.14.10.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:10:15 -0800 (PST)
Message-ID: <f9ff51d4-bfb5-45de-8c1c-d44570c07d3b@linaro.org>
Date: Sat, 12 Dec 2026 09:10:07 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] tcg/optimize: Use 256b integers in `TempOptInfo`
To: ash <tnuha@proton.me>, qemu-devel@nongnu.org
References: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
 <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 14:19, ash wrote:
> Signed-off-by: Ashton Hunt<tnuha@proton.me>
> ---
>   tcg/optimize.c | 75 +++++++++++++++++++++++++++++++++++-----------------------
>   1 file changed, 45 insertions(+), 30 deletions(-)
> 
> diff --git a/tcg/optimize.c b/tcg/optimize.c
> index a518707887..d9621583de 100644
> --- a/tcg/optimize.c
> +++ b/tcg/optimize.c
> @@ -38,13 +38,15 @@ typedef struct MemCopyInfo {
>       TCGType type;
>   } MemCopyInfo;
>   
> +typedef unsigned _BitInt(256) BitInfo;
> +
>   typedef struct TempOptInfo {
>       TCGTemp *prev_copy;
>       TCGTemp *next_copy;
>       QSIMPLEQ_HEAD(, MemCopyInfo) mem_copy;
> -    uint64_t z_mask;  /* mask bit is 0 if and only if value bit is 0 */
> -    uint64_t o_mask;  /* mask bit is 1 if and only if value bit is 1 */
> -    uint64_t s_mask;  /* mask bit is 1 if value bit matches msb */
> +    BitInfo z_mask;  /* mask bit is 0 if and only if value bit is 0 */
> +    BitInfo o_mask;  /* mask bit is 1 if and only if value bit is 1 */
> +    BitInfo s_mask;  /* mask bit is 1 if value bit matches msb */
>   } TempOptInfo;
>   

Why do you think you need this?


r~

