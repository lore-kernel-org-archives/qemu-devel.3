Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FA2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mackK8+S;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PPGYQD+P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZyG-000258-93; Tue, 15 Dec 2026 16:22:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdZy9-00024M-R7
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:21:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdZy5-0004VK-Oq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:21:55 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGVbF2352538
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 S0CYPsBiUfOPf7A67OAd2id9MiWcRIWbWouQL2QNu14=; b=mackK8+SweU4bBmk
 s9D85gODXaFjuFR9XoIExId6P9NR8ZhrqT062WFDbFA5rwja6c7m6cUufteCF9fP
 4bWx8+kY54gFzYLSXSJ8Pgzk8PdGdxkExqKDs4hCpcypVJaVXj53wjl+H7VBBbzp
 Mspx60SILLWRBQb0ytS6QtPRWzQkwHSRSSCJ0EKOn9ql7x3kpg5c8HGdY4HSoZms
 B1CsifnyIaaP4zgkUn9FhRay4BCm3oj7JzwppGC8KtgnO2DfyEARFpAU3hfynsHb
 1iPknus6gOWzDrajiAw0u4rxIv4lYjy8W9VjV2F4LxhCvVOnrgRPf8wV0R1RDTDg
 PECPsA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbperct8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:21:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso1079071a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797369708; x=1797974508; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S0CYPsBiUfOPf7A67OAd2id9MiWcRIWbWouQL2QNu14=;
 b=PPGYQD+PwHcLpn+U6SGy3ALZmQe2tUaFe7kiJg64k+Ccmj1M6/64Z6XVuFOhlO3xYA
 UueQuKx4ZtwP1UDRHg1UZGEMpgeYC1CiEj87fxckBaV8pGPtq6zmCU/M8Fem287cyMcy
 ZJOXUzgSTTF6ls9twwTJvlT/KnHU9fGud0mWFrJZCS6C6yfZCv2iGwnzIYHuDEo6FxA2
 2he7sOhjVXGKKktcw8Rn8Axcjxz7nf/6mRQDjXY5hUBTv8SzxtXuKchl8u/E9zhyfBtQ
 TvVVwR8MJLhdhNR0n4cojimso1DrWCcWG3ma7y94JJrz4W99hDAqW11fSo6egQzmSPt6
 f29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369708; x=1797974508;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S0CYPsBiUfOPf7A67OAd2id9MiWcRIWbWouQL2QNu14=;
 b=cRxYt7Eit9VLc7HfAfZz4klDc3WaHkjrMgfBfOheN/2DI95hkE3JrW2/zC/B6fkEx8
 DhBgHAOkk/NMZaK6J8TR8RQPb4JE0jJjg/aZtnVLcl653SH86ntUAqkH8wexNhVCim+v
 tN2P7oBVM4Ot184prJCjDPRW96MPHxDY8FMhYqDaTEGJhFTNKzYTdnTDoZ8meknU6k+Z
 JCl8Q90SSlCRz8lIfQcyds508hJpehKeenkuyZB0IFeaGko2RbNuA40whRf7eORQeHIV
 HSAkn/9VUh9ZaHHepPJRBMSeJe80Hr0nN7lq3o8RqU4x3dw1fLvH2O4Fjd773l8z8UVV
 sVIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHMxTIF50K969kOjnMI6VPU1wsceylXGVBWVjaErMtYGLcLJogvJynvlI7sFxY88LrBgM3RFixSvIR9@nongnu.org
X-Gm-Message-State: AB4q+uGAOzuxyAfyX3MPMr2ALFWQeEY729+2RR9GHnzHhgTsuUHHmghn
 QDiGzopUxyAjZUvmE68JbnJZEVfCMLeXQBYWyDD+tiGbEHOpeXj8PxMlXWE2JUNCbONChax+NnM
 6PxUcVCTErCmiCHGO28XH7ipof/buZ9Rh83maAi9eLLaPIZxy6afdR+nWqA==
X-Gm-Gg: AZFdTZclXlh8L/ojVFZoiMBAaR9gmvuHwBbpMXk8HDJ19AsMxxIifk9VMZlyHQY1uFP
 amPviQ6UPWMPb5lo9Kpwj9FQ1vhOtwEirBHcYrNWrodCF12P91ezP/OYg68lLJGO4LScmJVfX/B
 FWnlHDJJ9l1t/oTD3APW2mq3J3pgoi5/bkI3SRZim8/G2iQ1mNYEBWSLrLvFZ7XyFhiPkIZVKHD
 tHT5PESwVrH1TYeIVhcRx6gFa1Abao25q3+OgVbQoa0TOoEW/qYEMROngwUAen7AxVs/4oAtV88
 P7X8cND78MwHT7aOquhU0DdreF9ljAWQGqVc8BCeT7PtmulefN5We/RDvKupU/3zYiXCb17y3Nz
 qy/fLogACzW67gYXDAgEJuSg0KV3qZ6mIohRZwEdU0XYX1oW2x9kpF0L3QqOMJNWbPAjd1gejRD
 hO9u7PDJDUBL5owwoEahszJnkhUcaTxoxtiCX0RYFI4NE=
X-Received: by 2002:a17:90b:2e42:b0:3b4:fd89:5f97 with SMTP id
 98e67ed59e1d1-3b9460499femr558824a91.33.1797369707561; 
 Tue, 15 Dec 2026 13:21:47 -0800 (PST)
X-Received: by 2002:a17:90b:2e42:b0:3b4:fd89:5f97 with SMTP id
 98e67ed59e1d1-3b9460499femr558801a91.33.1797369707036; 
 Tue, 15 Dec 2026 13:21:47 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934e35153sm6105434a91.1.2026.12.15.13.21.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 13:21:46 -0800 (PST)
Message-ID: <9cd28fb2-c627-410f-93a7-ae525ae41186@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:21:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/15] hw/dma/rc4030: use own AddressSpace as DMA
 translation target
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-13-pierrick.bouvier@oss.qualcomm.com>
 <56845e65-10fb-4fc1-b11a-6e716c5fdc45@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <56845e65-10fb-4fc1-b11a-6e716c5fdc45@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21af6c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=mSVPupopcpaG2qDP-YIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX08lsDVKA/deP
 Gfa6HfIUtxyQME/mSk3wRigEgsmKa7YglT7HFahvOgVl/2URpj0bIprL7fMHehhEamzB6tafm5c
 3wfSZywsOcDbyafXtNiL8o5zMq36o68YuUcN/HjQ07RcTJI8WNpq0R2npBXVVFt9wbX8DRuY1nD
 DHaCYbBx4lUC77zlunOoDsnOY7KzOutu3DEppfMMiUIqVuMWmIpTbPmK2K/QnynO+oD3wuN1QHb
 UKtPnc+4XYVQvDyhktsKBPLykxUFm1Hr4kmn9VcuHVoCxRINNnvAiEdPoSDxFmMsjQRYNArzM8a
 hwDoIH7jY1d07iJlr3jfc4kWyoJR7s7wqxi7vG4p34nA7AguHe75sS+rTxndzKOgVJgEe00Wl5w
 1QMLz4DPgedZL6tBhY2glZShYnVZmuTyWD3zaMtlecg6G3vj/7oopLjPxaZWgpx3cRfHMLjjAay
 QcYeb9iHc72UkpthJFA==
X-Proofpoint-ORIG-GUID: P7GUg7hhXjuz99SNQSq8CI86qrkl2nC6
X-Proofpoint-GUID: P7GUg7hhXjuz99SNQSq8CI86qrkl2nC6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX/on3SOsd47l5
 vcPzypCw0okG+Eo91O1i71G71+H6mW870yOwnH+cX2L2G2bE2ARelm5efO5UkGKGtKhSVbuB7F5
 HyZMeTBfrAD412+PIh1hbcmDhOhZuuY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150085
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

On 12/15/2026 12:26 PM, Philippe Mathieu-Daudé wrote:
> On 2026-12-08 23:57, Pierrick Bouvier wrote:
>> rc4030 translates DMA into the global address_space_memory, and writes to
>> memory through physical_memory_write. Create a private AddressSpace for
>> that, from system memory.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   hw/dma/rc4030.c | 9 ++++++---
>>   1 file changed, 6 insertions(+), 3 deletions(-)
>>
>> diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
>> index 546ff67908a..f535bb6c2c8 100644
>> --- a/hw/dma/rc4030.c
>> +++ b/hw/dma/rc4030.c
>> @@ -34,7 +34,6 @@
>>   #include "qemu/log.h"
>>   #include "qemu/module.h"
>>   #include "system/address-spaces.h"
>> -#include "system/physmem.h"
>>   #include "trace.h"
>>   #include "qom/object.h"
>>   @@ -100,6 +99,7 @@ struct rc4030State {
>>       /* whole DMA memory region, root of DMA address space */
>>       IOMMUMemoryRegion dma_mr;
>>       AddressSpace dma_as;
> 
> (Actually there are 2 DMA AS, this one for SCSI &co and a specific
> one for SONIC Ethernet, they use the same mapping so this is OK).
> 
>> +    AddressSpace sysmem_as;
> 
> This is the direct access to physical memory bus (where translation
> tables are stored).
> 
>>         MemoryRegion iomem_chipset;
>>       MemoryRegion iomem_jazzio;
> 
> (These are physical mapping for CPU I/O access)
> 
>> @@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr
>> addr, uint64_t data,
>>           if (s->cache_ltag == 0x80000001 && s->cache_bmask ==
>> 0xf0f0f0f) {
>>               hwaddr dest = s->cache_ptag & ~0x1;
>>               dest += (s->cache_maint & 0x3) << 3;
>> -            physical_memory_write(dest, &val, 4);
>> +            address_space_write(&s->sysmem_as, dest,
>> MEMTXATTRS_UNSPECIFIED,
> 
> Being pedantic we could set MemTxAttrs::memory (it can not be access to
> devices, while the other port dma_as can). Just mentioning, out of scope
> of this refactor. Also some stl_*phys() should be more appropriate.
> 
>> +                                &val, 4);
>>           }
>>           break;
>>       /* Remote Speed Registers */
>> @@ -503,7 +504,7 @@ static IOMMUTLBEntry
>> rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
>>   {
>>       rc4030State *s = container_of(iommu, rc4030State, dma_mr);
>>       IOMMUTLBEntry ret = {
>> -        .target_as = &address_space_memory,
>> +        .target_as = &s->sysmem_as,
>>           .iova = addr & ~(DMA_PAGESIZE - 1),
>>           .translated_addr = 0,
>>           .addr_mask = DMA_PAGESIZE - 1,
>> @@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error
>> **errp)
>>                                TYPE_RC4030_IOMMU_MEMORY_REGION,
>>                                o, "rc4030.dma", 4 * GiB);
>>       address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr),
>> "rc4030-dma");
>> +    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-
>> sysmem");
>>   }
>>     static void rc4030_unrealize(DeviceState *dev)
>> @@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
>>       timer_free(s->periodic_timer);
>>         address_space_destroy(&s->dma_as);
>> +    address_space_destroy(&s->sysmem_as);
>

For me, sysmem is implicitly physical memory.
In case it's clearer as physmem, I'll update this patch and follow this
pattern for the rest of the devices.

> With the review I'm tempted to rename as physmem_as. Anyhow,
> faithful conversion, so:
> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
>>       object_unparent(OBJECT(&s->dma_mr));
>>   }
>>   
> 

Regards,
Pierrick

