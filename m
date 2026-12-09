Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC04B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YIhRyNIe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s6GiTLiL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbE9r-000625-I6; Wed, 09 Dec 2026 04:40:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbE9p-00061J-FN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:40:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbE9n-0001Tw-Fz
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:40:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796809214;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WnYkeHYbmLkgPx8oEnl3R1hvtjmlF2jpzOCNTiOgkKo=;
 b=YIhRyNIexndG74ZsYWK5sOgxZDsLaXkiQbIKOCB0R2Sl3l7tiTh90Z74XcVqQC3+1TDf24
 1G8/8VNe+zUqqTV4R2kJwCBgrnWkUkrQngw0tgUTLPAL+l88fWBCjRtICPIQncYB11u+LX
 nRQ2cW8kCrqD6DplXfHl8yDXQ2OuqRA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-400-EyXsR0sfPSq2focqVwZAjg-1; Wed, 9 Dec 2026 09:40:12 +0000
X-MC-Unique: EyXsR0sfPSq2focqVwZAjg-1
X-Mimecast-MFC-AGG-ID: EyXsR0sfPSq2focqVwZAjg_1796809211
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4a4654add56so3984235e9.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 01:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796809211; x=1797414011; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WnYkeHYbmLkgPx8oEnl3R1hvtjmlF2jpzOCNTiOgkKo=;
 b=s6GiTLiLXy9suZqcPrgjsHHYSJqwBfdXLvOHqhSzubPDTszGOIdVjI6ybaJCU3ENJF
 TsQGpLZnJt9YRtq4pfS2Efls51zffEypMm9pNg0bfrgmuxwSPAaWe6CB9vL1B8OWxCF/
 X4BbUOmp6tpiYxoB+ZAwYFf/TM9a6qxVoGfV1Q/6rua03Cs8mQif+WU/wji+pe6yaUSy
 la60O7HVHDPXNVUaOhZypDJTiVPZ2HDlibr+nTvAoUI3tfNZs0addyBzaVJlPRpc1sbm
 bJrWHE4cUODqUxFN1pcf64+TfwET64MOQofbgFyge844dfgvh+rccJ+mbEbp4AyNFVow
 LWcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796809211; x=1797414011;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WnYkeHYbmLkgPx8oEnl3R1hvtjmlF2jpzOCNTiOgkKo=;
 b=zK/+VoWmDeUose0MQPhN0cazDuwaCKEv3l17Jdi6/v3yvth3XBpC53ruu7UEaLAQF0
 EL6m1cBk/Dxxw98E6dAhMgDVa5HHAhALsvGyLvyJFChACcJ1Lv+5mmsWHiwoytmcUvPz
 8coDZe1aL5DofzOuK8UioOetIYbamczW7qa7nMQi/vrG1DmCyrBM93yVdEgnHrapxs3j
 GtMfz7O+iTqtl2+70iqTR1JfiMKp2rSc6D4Qdy9pYCEnCN5P7hjx8xKAhPRC1hlO15di
 vmq2GqF/Kzjx7sHP1hN64wMF9vFDHq8C9RNzDApfIdeOmpdHf1uG9Z/op/r6Cdiu1Xl4
 SXMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEEbazfppCxBI4Inf7H4ZXD9Ta0o03H5uoeH2+YS5LMw2ha6Jgma9/SozmJXZY8VuotFZDkrgp42+Dh@nongnu.org
X-Gm-Message-State: APuU4Z9W/ictES9Qn1BMtJCaIKJj5BOmmJUAlnNNBNrJ7a8qOURAUMou
 uqoERruKSzN1VPVf6Hqs++UcNnfQn1TlGsOc12q78YF4iLvJHp3mj8UDA3hLlgxI8b/50vCurTs
 tSF3s+0qFnb4ygHMVUKiA4aw6Ap7xCxBd7lyOSxChe6R3l9UR1tTn8/4d
X-Gm-Gg: AZFdTZfD27Kb5ABIr/o/H57YHi0XoyCq71OWMcwysHzNIvLzzjnHDM86ao269HeIaQX
 1fqbUO+lyFvJecj8mwDhTWBVzaS8A+fYqPoxLA/1PEb/n/x65jAARhuNSYewjiXfiFIfIf7TiPO
 qFyOUjG3mVqWxbFvfHRkniLLdmtbs85orOUoXvmRoFTZliJ1ZHE7976cXXVjUY1TzC+MeYVWdRf
 1H1r+4nS0v75KOHZoCtJ2mxG6vKMEzYNdYRFPpCjJDu970DTGg0D6gKrlN+RmKHXn+Wd4qZrt+V
 fcApOayv+flICG2a15B02fxA07MijnD1pp9m5DAuz0g/XMbtv9z0XA7iZPFCJjsv7DpHkCRnELA
 Hdq8BTeaK5HxTlYXcPfwvo/gaR9mcpYj6q7IiIhqn5jvQiFwlY6PIr6ByEjMndSm5RSMo8OQqIG
 RyrKYkSOVfpRhHjRQ=
X-Received: by 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id
 5b1f17b1804b1-4bc0ecc7b29mr33471645e9.3.1796809211313; 
 Wed, 09 Dec 2026 01:40:11 -0800 (PST)
X-Received: by 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id
 5b1f17b1804b1-4bc0ecc7b29mr33471295e9.3.1796809210903; 
 Wed, 09 Dec 2026 01:40:10 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d8ffd9sm22601095e9.3.2026.12.09.01.40.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:40:10 -0800 (PST)
Message-ID: <aabbacea-80eb-4dd5-a333-2d90445360d9@redhat.com>
Date: Wed, 9 Dec 2026 10:40:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 28/35] hw/arm/smmuv3: Implement SMMU_S_INIT register
From: Eric Auger <eauger@redhat.com>
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161944.3648321-1-tangtao1634@phytium.com.cn>
 <axHaBrROQp16-43y@google.com>
 <aec48a85-315f-4d61-9993-f8e3af214cb8@redhat.com>
Content-Language: en-US
In-Reply-To: <aec48a85-315f-4d61-9993-f8e3af214cb8@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 10:35 AM, Eric Auger wrote:
> 
> 
> On 12/3/26 10:07 PM, Mostafa Saleh wrote:
>> On Sun, Nov 15, 2026 at 12:19:44AM +0800, Tao Tang wrote:
>>> Implement read/write handlers for the SMMU_S_INIT Secure-only register.
>>>
>>> Writing INV_ALL provides a mechanism for software to perform a global
>>> invalidation of ALL caches within the SMMU, including IOTLBs and
>>> configuration caches across all security states.
>>>
>>> The MMIO dispatcher decodes the target register bank from the offset and
>>> normalizes Secure-window offsets by subtracting SMMU_SECURE_REG_START
>>> before switching on the bank-local offset. S_INIT is a Secure-only
>>> register and its A_S_INIT constant is an absolute Secure-window offset,
>>> so the handler matches it using A_S_INIT - SMMU_SECURE_REG_START and
>>> rejects accesses through Non-secure banks.
>>>
>>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>>> ---
>>>  hw/arm/smmuv3.c     | 37 +++++++++++++++++++++++++++++++++++++
>>>  hw/arm/trace-events |  1 +
>>>  2 files changed, 38 insertions(+)
>>>
>>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>>> index 97a8663349e..5c3d8b4bd98 100644
>>> --- a/hw/arm/smmuv3.c
>>> +++ b/hw/arm/smmuv3.c
>>> @@ -402,6 +402,23 @@ static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
>>>  
>>>  }
>>>  
>>> +static void smmuv3_invalidate_all_caches(SMMUv3State *s)
>>> +{
>>> +    SMMUState *bs = &s->smmu_state;
>>> +    QEMU_LOCK_GUARD(&s->mutex);
>>> +
>>> +    trace_smmuv3_invalidate_all_caches();
>>> +
>>> +    /* Clear all cached configs including STE and CD */
>>> +    if (bs->configs) {
>>> +        g_hash_table_remove_all(bs->configs);
>>> +    }
>>> +
>>> +    /* Invalidate all SMMU IOTLB entries */
>>> +    smmu_inv_notifiers_all(&s->smmu_state);
>>> +    smmu_iotlb_inv_all(bs);
>>> +}
>>> +
>>>  static SMMUTranslationStatus smmuv3_do_translate(SMMUv3State *s, hwaddr addr,
>>>                                                   SMMUTransCfg *cfg,
>>>                                                   SMMUEventInfo *event,
>>> @@ -2005,7 +2022,21 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>>>      case A_EVENTQ_IRQ_CFG1:
>>>      case A_EVENTQ_IRQ_CFG2:
>>>          return MEMTX_OK;
>>> +    case A_S_INIT - SMMU_SECURE_REG_START:
>>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
>>> +            goto unhandled;
>>> +        }
>>
>> Do we need these checks? Can't that be handled in smmuv3_reg_is_raz_wi()
> 
> Spec says: "This register is present only when SMMU_S_IDR1.SECURE_IMPL == 1. Otherwise, direct accesses to
> SMMU_S_INIT are RES0."


sorry I meant on the read path. On the write path, some check is needed

Eric

> 
> so I don't think we need it at all
> 
> Besides
> Reviewed-by: Eric Auger <eric.auger@redhat.com>
> 
> Eric
> 
> 
>> instead. Otherwise:
>> Reviewed-by: Mostafa Saleh <smostafa@google.com>
>>
>> Thanks,
>> Mostafa
>>
>>> +        if (data & R_S_INIT_INV_ALL_MASK) {
>>> +            /*
>>> +             * Complete synchronously, including when SMMUEN is set. Root
>>> +             * and GPC are not implemented; GPCEN must gate this operation
>>> +             * when that support is added.
>>> +             */
>>> +            smmuv3_invalidate_all_caches(s);
>>> +        }
>>> +        break;
>>>      default:
>>> +    unhandled:
>>>          qemu_log_mask(LOG_UNIMP,
>>>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
>>>                        __func__, offset);
>>> @@ -2186,6 +2217,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>>>      case A_EVENTQ_IRQ_CFG2:
>>>          *data = 0;
>>>          return MEMTX_OK;
>>> +    case A_S_INIT - SMMU_SECURE_REG_START:
>>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
>>> +            goto unhandled;
>>> +        }
>>> +        *data = 0;
>>> +        return MEMTX_OK;
>>>      default:
>>>      unhandled:
>>>          *data = 0;
>>> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
>>> index 4130d16fad5..143f91a03e2 100644
>>> --- a/hw/arm/trace-events
>>> +++ b/hw/arm/trace-events
>>> @@ -67,6 +67,7 @@ smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
>>>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"
>>>  smmuv3_notify_flag_del(const char *iommu) "DEL SMMUNotifier node for iommu mr=%s"
>>>  smmuv3_inv_notifiers_iova(const char *name, int asid, int vmid, uint64_t iova, uint8_t tg, uint64_t num_pages, int stage) "iommu mr=%s asid=%d vmid=%d iova=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" stage=%d"
>>> +smmuv3_invalidate_all_caches(void) "Invalidate all SMMU caches and TLBs"
>>>  smmu_reset_exit(void) ""
>>>  
>>>  #smmuv3-accel.c
>>> -- 
>>> 2.34.1
>>>
>>
> 


