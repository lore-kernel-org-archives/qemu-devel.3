Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661E6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ih/VC4xS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjpOcBpE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayEC-0005p6-OB; Tue, 08 Dec 2026 11:39:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayE7-0005oX-C8
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:39:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayE3-0005z1-MW
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:39:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796747973;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EQnKiQ9uSwwZvOOKUruQB+1OP2q8mcRhr0VfwLqVlwI=;
 b=ih/VC4xSAPGFu/0/b+u7skrMzfY2WWFX6wsOnjpujS5uH1JjKZ93qOf0sN2bQQs9lJavij
 wLtGpXLvHwllD61CH8A1wnXTXlrPmqOmiFeeXWJc8xKz/PbMVw1bvT9MNv+l0YcWJevCK1
 OBYSBT+RKPx0b0ZgmnaBtOyZGv/rAsI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-455-mkin4eioMFe12I4sXiwM7A-1; Tue, 8 Dec 2026 16:39:31 +0000
X-MC-Unique: mkin4eioMFe12I4sXiwM7A-1
X-Mimecast-MFC-AGG-ID: mkin4eioMFe12I4sXiwM7A_1796747970
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4d16be33341so30715f8f.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796747970; x=1797352770; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EQnKiQ9uSwwZvOOKUruQB+1OP2q8mcRhr0VfwLqVlwI=;
 b=QjpOcBpEYvo19ZMiBALELjgmeqiItlK+2/x3G93r+Yc14nFu0XB0PX2eomZPYmvyMy
 f7HsgTgtlOV1gPIhKnrnixNlY0y4LPRXcFIo/LNbkIMVa4dnbNburDMOZVFBnlNcUcjA
 lHYxtP+N1xYrHdI925+5tZhse8R4p4PcFypwTZLKBInSkjSR/8hYsRqivTCP7RuE15+X
 4y9qjRCY18VT6W6KttkGov/Qvto9+QKffJyrIg0HSCUQrNzMzeByS338vbmLh1YBDeh2
 LnL+xU9jFnszLwefGV9/C2BcfUAK9WERO+Lid7MfLxQ8F8lqhHkTTDQao+pQS9H6/mLR
 z3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747970; x=1797352770;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EQnKiQ9uSwwZvOOKUruQB+1OP2q8mcRhr0VfwLqVlwI=;
 b=q4M9ov5ghr61g9fIFwcl33w2JE9mx+nlZxK2oyaPVwvR2Uo1A9QiU1Los8GUdSmGfg
 DpAT8bavTUTDnls17PmANj5u2NdA/+yCE/3OZoK0KUieK8BJVIoMPCn/uCg6tUME8Llc
 hgjee58Qj91+ZvQ0TVyWUDebdQb6v3e9zZTnSf1JykbWw86XZ8kFLz4nErlbBwqQXB+3
 W3vdBjkfcYd9uPyKMEPgLcJBWUp1Xz04UDn13OHYKdxwoT1NhkLVtl7TPIhzI9lVvOZU
 J3eeRbsaz25VD84aks2ldpF7Es824TU4/95KVvCcqah+wZvUnZsAK5zlMxqHHt5Ylr9W
 gfgQ==
X-Gm-Message-State: AB4q+uGftZ21qAJZi6qVuaZ9aXPUorqygjsarTgkbYU1vuf/wIve5MHf
 VQfzjzX8evDawUKvpyF7m8gJsmgT0y5KAEyKT7pNxgSmqOkhNZ+ozIPF7SoATKtoO0UF/RzihSe
 B9t2FumSjk6H0wIGvd6OAypAQtGJ6izi8uQUGWWUZPaCe2BRpDrjSLJkL
X-Gm-Gg: AZFdTZcKYrQDhc1LF0vWTNiKjlfjBTJuCfvmaiQLtoMjAo/FmuYeP+d+DjA46EwLbxx
 O5r6q2J7yInzBxlQWZm2t4y/lFLOafcfnMT65Ez6tDpZtMcm4Jq7JdH03nxqjyVF2T1st/qJC6y
 y7iBfxZ4Yr7P4pmdgeXLsfK+wMOJOZLP8hqWjHUqeBsElS3QKcVlzk65ghuxmnl4GWpks1Cs8dR
 ApYibqT82AzEjFO1NAPeFrhMKFk68j+5j8G0oQ31uw7g/r8i3RcbynTS1ZcBDDczsmi0kQ6P9ul
 6+y7OCuhspjuz/Jwn+XKdhQJBA6KH5zjN7VDImZcRortmHkseclk0599qcA5Fewi29Ug625ofFi
 5q2MczcnSzQHBKUqGUbdfmG4pdnMBqnGNY8yOALXijWGeUvC4RqwVvOi1Pr5yiH8B1m+5zmv8SX
 UzxAi0OMeQACSJAAY=
X-Received: by 2002:a05:6000:27ce:b0:4ab:6077:32a5 with SMTP id
 ffacd0b85a97d-4d1ea4b3458mr20877469f8f.30.1796747970293; 
 Tue, 08 Dec 2026 08:39:30 -0800 (PST)
X-Received: by 2002:a05:6000:27ce:b0:4ab:6077:32a5 with SMTP id
 ffacd0b85a97d-4d1ea4b3458mr20877452f8f.30.1796747969899; 
 Tue, 08 Dec 2026 08:39:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5a54sm131803f8f.11.2026.12.08.08.39.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:39:29 -0800 (PST)
Message-ID: <608d2028-55db-49df-b284-c64e04cf3438@redhat.com>
Date: Tue, 8 Dec 2026 17:39:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 21/35] hw/arm/smmuv3: Make GERROR_IRQ_CFG registers
 RES0 without MSI
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161922.3647707-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161922.3647707-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:19 PM, Tao Tang wrote:
> The SMMUv3 model does not advertise MSI support, but writes to
> GERROR_IRQ_CFG0/1/2 were stored and could be read back. These registers
> must be RES0 when SMMU_IDR0.MSI is zero.
> 
> Make the Non-secure and Secure GERROR_IRQ_CFG0/1/2 registers read as
> zero and ignore writes. This includes both 64-bit accesses to
> GERROR_IRQ_CFG0 and accesses to its individual 32-bit halves.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  hw/arm/smmuv3.c | 24 +++++-------------------
>  1 file changed, 5 insertions(+), 19 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 716520d5eb8..144993243eb 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1744,7 +1744,6 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>  
>      switch (offset) {
>      case A_GERROR_IRQ_CFG0:
> -        bank->gerror_irq_cfg0 = data;
>          return MEMTX_OK;
>      case A_STRTAB_BASE:
>          bank->strtab_base = data;
> @@ -1811,18 +1810,11 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>           */
>          smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          break;
> -    case A_GERROR_IRQ_CFG0: /* 64b */
> -        bank->gerror_irq_cfg0 = deposit64(bank->gerror_irq_cfg0, 0, 32, data);
> -        break;
> +    case A_GERROR_IRQ_CFG0:
>      case A_GERROR_IRQ_CFG0 + 4:
> -        bank->gerror_irq_cfg0 = deposit64(bank->gerror_irq_cfg0, 32, 32, data);
> -        break;
>      case A_GERROR_IRQ_CFG1:
> -        bank->gerror_irq_cfg1 = data;
> -        break;
>      case A_GERROR_IRQ_CFG2:
> -        bank->gerror_irq_cfg2 = data;
> -        break;
> +        return MEMTX_OK;
>      case A_GBPA:
>          /*
>           * If UPDATE is not set, the write is ignored. This is the only
> @@ -1947,7 +1939,7 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
>  
>      switch (offset) {
>      case A_GERROR_IRQ_CFG0:
> -        *data = bank->gerror_irq_cfg0;
> +        *data = 0;
>          return MEMTX_OK;
>      case A_STRTAB_BASE:
>          *data = bank->strtab_base;
> @@ -2014,17 +2006,11 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>      case A_GERRORN:
>          *data = bank->gerrorn;
>          return MEMTX_OK;
> -    case A_GERROR_IRQ_CFG0: /* 64b */
> -        *data = extract64(bank->gerror_irq_cfg0, 0, 32);
> -        return MEMTX_OK;
> +    case A_GERROR_IRQ_CFG0:
>      case A_GERROR_IRQ_CFG0 + 4:
> -        *data = extract64(bank->gerror_irq_cfg0, 32, 32);
> -        return MEMTX_OK;
>      case A_GERROR_IRQ_CFG1:
> -        *data = bank->gerror_irq_cfg1;
> -        return MEMTX_OK;
>      case A_GERROR_IRQ_CFG2:
> -        *data = bank->gerror_irq_cfg2;
> +        *data = 0;
>          return MEMTX_OK;
>      case A_STRTAB_BASE: /* 64b */
>          *data = extract64(bank->strtab_base, 0, 32);


