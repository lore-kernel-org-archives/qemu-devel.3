Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01368606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DI4PNmwx;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M/w8KNls
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazzv-00076v-Uk; Tue, 08 Dec 2026 13:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazzk-00076R-Un
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:32:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazzb-0001z6-KP
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:32:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796754765;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3FIG0mTKIzXOEemxOhA1gZZM2ERy9gWMkesueq8xFWs=;
 b=DI4PNmwx2PjXnm3aN5QX3J7Rplzc8yo8uE7yfv4RdtkMlxeD57zVAhZ/GsJXE+zTTMSgro
 C2J5zTcVR+QkcY3+4b8aMDGdZ72TdQKN5o8Q3V/F2j4XUM/XgtuakwzPVQYD0opO9JXr0O
 Ix7ylgmtViGLTq+/VcGnAHhUOmDzebI=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-Grjt1yHnM6WSpgijSkDJ6g-1; Tue, 8 Dec 2026 18:32:43 +0000
X-MC-Unique: Grjt1yHnM6WSpgijSkDJ6g-1
X-Mimecast-MFC-AGG-ID: Grjt1yHnM6WSpgijSkDJ6g_1796754763
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bbe929886dso209565e9.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796754762; x=1797359562; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3FIG0mTKIzXOEemxOhA1gZZM2ERy9gWMkesueq8xFWs=;
 b=M/w8KNlszhKGJNKsOEbY+G9zZZ3CA9++iF5AuIKGPq/1GtaGVJ9etTNoGMviQ2DAZK
 2o7F0162qLSxZY7XdHVJm73aa48bhhOjdEPBRrd7HVgWL5VVzQ5oIHzPwYt5/qKudXOf
 z/H6Olf2KuL5JWr5txS3OoChGeAUwuQB3W2povf92cO8niY6HdD+MudmXO5JWkNiU/Yj
 0gKA/PnariD1bq/wk5VLw/mvvxr5A0+iQ+VMRS9k/gfruz7US0SOMskPZrSH1VX561AQ
 o92gFw8kNIFCTxF30ZEon7rDbBagXB726TbB8eCVCMu9W7McuIaU3jzrFY8FOhoQ38pW
 +jWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754762; x=1797359562;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3FIG0mTKIzXOEemxOhA1gZZM2ERy9gWMkesueq8xFWs=;
 b=sxI28lfP58LcCp7/Qp2ooUKFzHAe2ZPiejnccRxNgMDiba82+IQIEAJ1gY6rXK0xMW
 mznnX2tdCxHWWGhChMwRVYisTQNAxqNT94+qWJmuHps/3ucL6YBssETh29yerMgvphFe
 /hKdk1fzzAcQGUnIH844OI3ffZ1ztIiCMV2ay+wICLfSL8zUf+Tz1OgUHTv+AwIqqyU1
 jubKVs/vliHpjIsWGK8ReyZHXQkAx8zYo/ebxsnI/tJMI/1eKW4hR9Et/cpX/S8kE2GQ
 t5aHAsux8c/EKATjp6WzwSwl1hzKK+xl4BbP9xmXYQ0tezf22pvme/Zl8MCH2CM0lW7J
 X3/Q==
X-Gm-Message-State: APuU4Z/CuN6QBIPpRLbmliTbKG7KieOf9z5u3FMbnlOQuqK/PP15RLFY
 NAdPnotsGjf4JE0a5Itn+zvu0BXduTgEycC9hdmM3mcr3ICHO5nwfbbdjbY+WYx8GvsqEFAnS2w
 W4SMXE7tVLVCxc5yRMyjOdGKKPGBPyvX5FGvRAxXKMqEJmBOMvHSbv++m
X-Gm-Gg: AZFdTZe3650R3yRFOaqvvuJt0DX7xs4CFViVCCvwFqeAoisasJIkiSqX9pMfLdH2bNG
 M83KWu0illJwD9aFT6thX4AoShKyvIon/fHVcui47p4THmpmf8mwLGxuaHyj7UXkYAqe9svgDi1
 df1Iiq2MPsNfaGgo1tkSr5W+SMz0KekKhULUOVHOrETEM7HOXQctfrh981bch8AOOK+ueIFCQ/I
 Q0qHfhqcmKVOJcDr7xHMESN+wDN1FgXLfBnbzLrF108adceyRqq1lyRJUy4cFOYq3j0Br6zLHIP
 6NpB8rO9IjKwUrQ6aXdF1hpKBbRIoeBGrHL/2eMXUIdgPVfN60zxYT1HgEMNgvLTpABGzApNXxP
 34LYPiHXlJwU773GwJDTgE31XvChQ45+haHZy5eeHL7J1JKWI9AygCGAMnE0Xu6St94weNlWYGe
 TDV2+MkLJNdpgfslY=
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bc0ed484afmr3700915e9.17.1796754762679; 
 Tue, 08 Dec 2026 10:32:42 -0800 (PST)
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bc0ed484afmr3700625e9.17.1796754762347; 
 Tue, 08 Dec 2026 10:32:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0eca145fsm5183285e9.4.2026.12.08.10.32.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:32:41 -0800 (PST)
Message-ID: <dd51ff9e-cb2d-4e93-a711-60339d9b9d4b@redhat.com>
Date: Tue, 8 Dec 2026 19:32:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 25/35] hw/arm/smmuv3: Guard event queue register writes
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
 <20261114161937.3648060-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161937.3648060-1-tangtao1634@phytium.com.cn>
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
> EVENTQ_BASE and EVENTQ_PROD can currently be modified while the event
> queue is enabled. Ignore these writes while EVENTQEN is set, using the
> model's synchronous enable and acknowledgement state.
> 
> Mask reserved EVENTQ_BASE bits and update the queue size when writing
same remark, you do not change anything regarding the queue size in this patch, don't you; so no use to talk about that> its low half. Use the high-half mask for writes to EVENTQ_BASE + 4.
> 
> The model does not advertise MSI support. Make EVENTQ_IRQ_CFG0/1/2 read
> as zero and ignore writes, including accesses to both halves of CFG0.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Besides
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Eric> ---
>  hw/arm/smmuv3.c | 49 ++++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 38 insertions(+), 11 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index e5f057113e1..138ca178a1a 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1775,14 +1775,19 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>          }
>          return MEMTX_OK;
>      case A_EVENTQ_BASE:
> -        bank->eventq.base = data;
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        bank->eventq.base = data & SMMU_QUEUE_BASE_RESERVED;
>          bank->eventq.log2size = extract64(bank->eventq.base, 0, 5);
>          if (bank->eventq.log2size > SMMU_EVENTQS) {
>              bank->eventq.log2size = SMMU_EVENTQS;
>          }
>          return MEMTX_OK;
>      case A_EVENTQ_IRQ_CFG0:
> -        bank->eventq_irq_cfg0 = data;
>          return MEMTX_OK;
>      default:
>          qemu_log_mask(LOG_UNIMP,
> @@ -1927,6 +1932,13 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cmdq.cons = data;
>          break;
>      case A_EVENTQ_BASE: /* 64b */
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED;
>          bank->eventq.base = deposit64(bank->eventq.base, 0, 32, data);
>          bank->eventq.log2size = extract64(bank->eventq.base, 0, 5);
>          if (bank->eventq.log2size > SMMU_EVENTQS) {
> @@ -1934,26 +1946,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_EVENTQ_BASE + 4:
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE + 4 write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
>          bank->eventq.base = deposit64(bank->eventq.base, 32, 32, data);
>          break;
>      case A_EVENTQ_PROD:
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_PROD write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
>          bank->eventq.prod = data;
>          break;
>      case A_EVENTQ_CONS:
>          bank->eventq.cons = data;
>          break;
> -    case A_EVENTQ_IRQ_CFG0: /* 64b */
> -        bank->eventq_irq_cfg0 = deposit64(bank->eventq_irq_cfg0, 0, 32, data);
> -        break;
> +    case A_EVENTQ_IRQ_CFG0:
>      case A_EVENTQ_IRQ_CFG0 + 4:
> -        bank->eventq_irq_cfg0 = deposit64(bank->eventq_irq_cfg0, 32, 32, data);
> -        break;
>      case A_EVENTQ_IRQ_CFG1:
> -        bank->eventq_irq_cfg1 = data;
> -        break;
>      case A_EVENTQ_IRQ_CFG2:
> -        bank->eventq_irq_cfg2 = data;
> -        break;
> +        return MEMTX_OK;
>      default:
>          qemu_log_mask(LOG_UNIMP,
>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
> @@ -2012,6 +2030,9 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_BASE:
>          *data = bank->eventq.base;
>          return MEMTX_OK;
> +    case A_EVENTQ_IRQ_CFG0:
> +        *data = 0;
> +        return MEMTX_OK;
>      default:
>          *data = 0;
>          qemu_log_mask(LOG_UNIMP,
> @@ -2107,6 +2128,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_CONS:
>          *data = bank->eventq.cons;
>          return MEMTX_OK;
> +    case A_EVENTQ_IRQ_CFG0:
> +    case A_EVENTQ_IRQ_CFG0 + 4:
> +    case A_EVENTQ_IRQ_CFG1:
> +    case A_EVENTQ_IRQ_CFG2:
> +        *data = 0;
> +        return MEMTX_OK;
>      default:
>          *data = 0;
>          qemu_log_mask(LOG_UNIMP,


