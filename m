Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C71606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EY1jbcM5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4n0Dz6I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaeG-0001UU-0C; Tue, 15 Dec 2026 17:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdadx-0001Ri-80
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:05:13 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdads-00068i-7U
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:05:07 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGRNx1178770
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ESLr8JUlc5uYgd2zozOp5AAFWQfdJEIAuPNPOJuHaQg=; b=EY1jbcM5WTV3kZ2z
 sQXJgZ1XBRQJQybazQe+fwenfg37MgAbt+S4clRXkW3YlIhPmPeREdmmjMh4HTdR
 RzKWsRRWC3aFDLFZxOjUgQVssc3FdZRYMLyeUjjRRWPy3zibHlK1BFTEK7vsvQpJ
 cPt9qNHP9hoWfcUCwJKY54ETRhqd65GtDBLA0f1s2innxaaMJynRgC8UU337BcW4
 BbDjs9DU8ND6x79P8dHeFvuU8uBJVK90Ai3fzjAanY2pWg69xFrAj3GASoJMhSiA
 5IndfE3IRscYTzftqcCOcmPSBTp9b/q6QIXUIAJ/ldKGKqHnql4nFZZSFODriK5B
 +jQSbg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfrk8b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:05:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e2baaf7599so1512422b3a.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797372301; x=1797977101; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ESLr8JUlc5uYgd2zozOp5AAFWQfdJEIAuPNPOJuHaQg=;
 b=j4n0Dz6IXOSmJcVBIeXvl5IWgwpYurP2TjrJ97O7LpfZYFBMeqBNyMd0yBsIIT3Mus
 HFu9vkzQAU+Fs3+nIfEJF4Xu2n+9L1WKD9BSMtxJpsK84jpxpjqyVQfOcywDSfAPWHzc
 WQbpqHHFxeWfOTquKByRqDxTyM2J4zRd8PaWLhMw0yfMPAwRUHQiOKaIom6Mc4GdcJJo
 hzZwT63u2o+SIkKeqIOoqUR5qF2EofTmu6aIvtD7JlM0ev+NIOJ8jnIYAe5TIfEQdm99
 JQPG/9Fch+BPqgCRfjI4BJe8LHr71hclFGp/RAsFN0NMRGxnKyJDS4EZtnDIGNSXMK0z
 kWmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372301; x=1797977101;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ESLr8JUlc5uYgd2zozOp5AAFWQfdJEIAuPNPOJuHaQg=;
 b=Hem32l9/JekDeQD4i1XSyweSKS6BVVMUpLearfokEf2yIhJJy4jL4vVtocWu8nUaCO
 JhgYzKmUjLQZ88S9IG3hhQ+JeFIWofFcPJYU/rh5w7+VWnhdNfVjH5QwVqxGe9dQVLsr
 obudiY9a0FLRQlTUmZzqZeihF6pQFkYcOg3DU0UtZh2+F/xJ9+KxvKV7CsJGSifizrNm
 KyQn09pu9PMSw7cztYmfpEPGLVJYwLOCB3cpBCtxiazbHcq+ryaelNr1l3VP8H1pma1E
 BYw2EouwQRnQeJTlw4jp2FctjzolDMXs16WbLTPInLr2niioOOE2TCpyFsjE1WKjALb7
 I5EA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7aONl5YAVIzvJyhWSAwqOk6rneEus7h8y8lsGvncc8/E6d+/lNJJpkLLFbll7mwh8ipkhTPvQi6HG@nongnu.org
X-Gm-Message-State: AB4q+uF4R3ZuIifNnj3mrXUJ5t3qW/ITs6X6Nhuq49lFjE492yM1rm27
 /tg/0B2b0iHkKmlPtkyutfYLCHdPoVkrj3yJvmyfswewtflVAQn3gu/VraZDa8X+0HVKjwtb5Qd
 mUFUMoESnr/VTTiym3BGm2cnnjGfYkMuAwxa1R6su8yrab91QApYeZXST7A==
X-Gm-Gg: AZFdTZfemCQXpP0e6fTbOXTu8mgjwSmOKFWCI/LZEP/+kCiLfS3P2SjHXKCrcdsaUHT
 8LL4ophHzmBGUvXRpqcbkzm33QRnYpl8b0IxXE91f4eYjgwkTNymFedm6khIugkQLmBw78pzC0j
 3RdLk6O4OhZzQtdqNa4poEsPDVuIoW/6H6UlgLEqNQ2f1jXJ00qTAKIOoJE1oklFermBKGwERnv
 wuh8hoCNW92SBxJkq11QxhDkFpEnUouWRh4lHo0sXaBEGFCPJ2bJkPy5jOo8iCIjoBWV+ipj3er
 QFHZ64HVzOHt4PE7H/rg3ecL2k/U+mPBU72VUUfWjFgiPMV/3o3ZgMIIKvksaObqIPClcqRUYT2
 Yy3gqjRVxGUKKUl97rncR884i9Syknb6a0NR6RXMZdJKK1qj2hW/hCeGBMu3amcJH5tZhUBmfyI
 xsJD+p6D9gZsJ0S/d9lQV6SKIxQYG0yxA0peBr0L3q21s=
X-Received: by 2002:a05:6a00:1806:b0:8e2:1e8e:26de with SMTP id
 d2e1a72fcca58-8f08a433100mr341347b3a.6.1797372301122; 
 Tue, 15 Dec 2026 14:05:01 -0800 (PST)
X-Received: by 2002:a05:6a00:1806:b0:8e2:1e8e:26de with SMTP id
 d2e1a72fcca58-8f08a433100mr341328b3a.6.1797372300597; 
 Tue, 15 Dec 2026 14:05:00 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef8876654asm3088529b3a.36.2026.12.15.14.04.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:05:00 -0800 (PST)
Message-ID: <2eef8bea-078c-4eb1-96da-47351f1d60e4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:04:59 -0800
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
 <9cd28fb2-c627-410f-93a7-ae525ae41186@oss.qualcomm.com>
 <09bc7f5d-8180-4fef-b468-169c5aa86998@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <09bc7f5d-8180-4fef-b468-169c5aa86998@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21b98e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=WdSau_Xx116VnZG3R1sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: D76awVXFHFbmFXsal1XMNVgKYPvU4E-B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfX2qNmYuJWzIYY
 deNo/5WfZZWDn4pv5Tm6pWBwtrz/MajzT5e4EiipMJ7808EoMWcMB2lgmFxEbA3X972+RJ2E8hA
 31j9ujUzPh39Q+87GFOsK3H8Xe4aaIJR9txwR3bqFJV524UNssl7X4wvgMTu+zZzKzmgI7L+TX3
 G7MrfKmJSFeQUN41MqjNUGsCfjceQeMFg4FbrkFrh4NjQkyrtrzOM2wa339ObmxfpiWucITI4r0
 v+//kFefEnx/EYCeHqCkE7BjanZAuEvXTEqrbTEjXIaUT1/0hwhIjII1wSwI8Dj9BspA/Ht5cKG
 bDgJOZVHSdKY2MY6VZBKJRqaV3fCjnxOOSYvacefqfZ3N03SdTe5X9ZwMmg9rwn41jPshTeH1cV
 tg/fo6qrV90FH9KBq4tBQEQQQkl6pEKtoFCmOSYL7bLf7CwROjorSZIM22GmvkwbrQzFpu6OFKB
 /QBzHnKKcdwggZ/Yoog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfXwHPL4Ezbysh+
 riVttCyMXRPoiVWPgbnBH6sXkD7MGCnT7zIVDihofERQL/SkWcukY6iZRL1ZJ0Ft0pLlzDUreEb
 48r4UNpzEFIvDmZAn29k8lU2SCPRvpg=
X-Proofpoint-ORIG-GUID: D76awVXFHFbmFXsal1XMNVgKYPvU4E-B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150087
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

On 12/15/2026 2:02 PM, Philippe Mathieu-Daudé wrote:
> On 15/12/26 22:21, Pierrick Bouvier wrote:
>> On 12/15/2026 12:26 PM, Philippe Mathieu-Daudé wrote:
>>> On 2026-12-08 23:57, Pierrick Bouvier wrote:
>>>> rc4030 translates DMA into the global address_space_memory, and
>>>> writes to
>>>> memory through physical_memory_write. Create a private AddressSpace for
>>>> that, from system memory.
>>>>
>>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>>> ---
>>>>    hw/dma/rc4030.c | 9 ++++++---
>>>>    1 file changed, 6 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
>>>> index 546ff67908a..f535bb6c2c8 100644
>>>> --- a/hw/dma/rc4030.c
>>>> +++ b/hw/dma/rc4030.c
>>>> @@ -34,7 +34,6 @@
>>>>    #include "qemu/log.h"
>>>>    #include "qemu/module.h"
>>>>    #include "system/address-spaces.h"
>>>> -#include "system/physmem.h"
>>>>    #include "trace.h"
>>>>    #include "qom/object.h"
>>>>    @@ -100,6 +99,7 @@ struct rc4030State {
>>>>        /* whole DMA memory region, root of DMA address space */
>>>>        IOMMUMemoryRegion dma_mr;
>>>>        AddressSpace dma_as;
>>>
>>> (Actually there are 2 DMA AS, this one for SCSI &co and a specific
>>> one for SONIC Ethernet, they use the same mapping so this is OK).
>>>
>>>> +    AddressSpace sysmem_as;
>>>
>>> This is the direct access to physical memory bus (where translation
>>> tables are stored).
>>>
>>>>          MemoryRegion iomem_chipset;
>>>>        MemoryRegion iomem_jazzio;
>>>
>>> (These are physical mapping for CPU I/O access)
>>>
>>>> @@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr
>>>> addr, uint64_t data,
>>>>            if (s->cache_ltag == 0x80000001 && s->cache_bmask ==
>>>> 0xf0f0f0f) {
>>>>                hwaddr dest = s->cache_ptag & ~0x1;
>>>>                dest += (s->cache_maint & 0x3) << 3;
>>>> -            physical_memory_write(dest, &val, 4);
>>>> +            address_space_write(&s->sysmem_as, dest,
>>>> MEMTXATTRS_UNSPECIFIED,
>>>
>>> Being pedantic we could set MemTxAttrs::memory (it can not be access to
>>> devices, while the other port dma_as can). Just mentioning, out of scope
>>> of this refactor. Also some stl_*phys() should be more appropriate.
>>>
>>>> +                                &val, 4);
>>>>            }
>>>>            break;
>>>>        /* Remote Speed Registers */
>>>> @@ -503,7 +504,7 @@ static IOMMUTLBEntry
>>>> rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
>>>>    {
>>>>        rc4030State *s = container_of(iommu, rc4030State, dma_mr);
>>>>        IOMMUTLBEntry ret = {
>>>> -        .target_as = &address_space_memory,
>>>> +        .target_as = &s->sysmem_as,
>>>>            .iova = addr & ~(DMA_PAGESIZE - 1),
>>>>            .translated_addr = 0,
>>>>            .addr_mask = DMA_PAGESIZE - 1,
>>>> @@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error
>>>> **errp)
>>>>                                 TYPE_RC4030_IOMMU_MEMORY_REGION,
>>>>                                 o, "rc4030.dma", 4 * GiB);
>>>>        address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr),
>>>> "rc4030-dma");
>>>> +    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-
>>>> sysmem");
>>>>    }
>>>>      static void rc4030_unrealize(DeviceState *dev)
>>>> @@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
>>>>        timer_free(s->periodic_timer);
>>>>          address_space_destroy(&s->dma_as);
>>>> +    address_space_destroy(&s->sysmem_as);
>>>
>>
>> For me, sysmem is implicitly physical memory.
>> In case it's clearer as physmem, I'll update this patch and follow this
>> pattern for the rest of the devices.
> 
> No need to bikeshed on that, I was just corroborating with the
> RC4030 notes I took over the years.
>

That's done, should I revert the change?

>>
>>> With the review I'm tempted to rename as physmem_as. Anyhow,
>>> faithful conversion, so:
>>> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>
>>>>        object_unparent(OBJECT(&s->dma_mr));
>>>>    }
>>>>    
>>>
>>
>> Regards,
>> Pierrick
>>
> 


