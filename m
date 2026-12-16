Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C703B606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zfk1jeB6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e2QbJLnG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdofd-00085k-1H; Wed, 16 Dec 2026 08:03:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdofH-000822-4j
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:03:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdofF-0000oC-9x
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:03:26 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbYKj3507117
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:03:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TAhZKxWwygzpoasdBK+I75Se0iESy/vc0eZsUTcrgPE=; b=Zfk1jeB6MhKF2tDZ
 hbZmt3FhxyiefC//5gBffvXJHk+3/mpnXZa1eDKV6dYksR/haL08hwDjObx2e0OP
 mVACSvgRDBUWaBOjXVGTI++R+LgDjpKM/Sp6EshQvdv5qiSjgVs6PRdUTNcBVruL
 0twK/hp09WQ6t3HUoLXCpmXMcNbCMBOwC+lt5abz5tBD+xpbqQVVaTIfJiUYlSHK
 oU7DmCfeasHSN7ych/cuBa5EKFjyO7rddkLByCiNR0MJcWcs6rKWZDKB5PSDdP0y
 xl059E6DhKEqmQdq/ah5Bm/wZfDxbHZJYGZyBYaMdenc59/+FxLuhWNMmc86jG6W
 /SBzaQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u248-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:03:21 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-9a184677cadso252394241.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426200; x=1798031000; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TAhZKxWwygzpoasdBK+I75Se0iESy/vc0eZsUTcrgPE=;
 b=e2QbJLnGp6SUnFHq7hb/MU5ln8fnzYMsQe0sV0pko0d7Ywp+OjXmfC5qapqw/uSA8i
 rlPAGDjV63F8WNNwIQtBjhjiHL2Nrv7cyKp6x/0NYOZCZsJuPHBWJ8d+9f+EnreIqp6L
 3jvuiDXG13TeNxA1HMDekyc7avZ690/VwkOoXLUgblQsUgvrnHxgpFejbEDB1uwq/zGs
 1xWoKHMLT9M+72Juncpp6YOpI0GiN1/9WBozdUktU18jsISwmmEha9ktANMlGRr1fzf2
 XOSpwcTCoOt5OciEa8WiLycA7UVZUhn9fLN9d/7i17xKhWcodIdMorFFKxXHxe/BA+fL
 L8tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426200; x=1798031000;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TAhZKxWwygzpoasdBK+I75Se0iESy/vc0eZsUTcrgPE=;
 b=YQcJLvooJGJO8H3T6JqpHwnY/IIZf4ViVTEf+ojv+ziWzm+X6OjfgbGduvM81dDM55
 Wi68eFuH48HLjFSPGfEJwglvlYADJpTZZWKc5Y7GfifsYsCxOUcpmWGMDrkKrRvZnSIq
 SnC8s5n9aYBvWLIZbRYbHxAN535JlfCEDQrIFAGCZFmk3a1Kz7aWawioyQy3rRxnjZWR
 eC1NHoZFnAIuCePe0BJZRmGm6qqz+L7h1++aRyN5vYCuibZ/i7HJQVG+tDT1mcbCYGLf
 M9j0/+M5MjfaYauCvQ84Eoh9B7UgHgC0yLWC5M65CRBRNMHmD7daAIR5jMi5HyqoPSU7
 NEcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZZJeirJMcKFvzO/c7eboikBYNN6qLEQT0sn6BNzfT8DE8/P3QoNldhnQnM/GOYxNXytfJNhMpL1n6@nongnu.org
X-Gm-Message-State: AB4q+uG1lt2MaoX8pNHm9kSp2lL5wdEAucKNQjlfcAJyn9QCDixHf7A2
 9O2WIBZRq1leou85ld1E0gmwrhl/JZg2HvOs1LqMRrOljpii26fE89Kw4yPzkwgiCRyQILIWPLJ
 6Qdd95DeBh12fD5GC16RLNxBOI/vSC4Gd0XgNnpwSfoypfoWGU0BxCf9VVQ==
X-Gm-Gg: AZFdTZepStMVtaAatFuBTpijZBYN7FPnYmsh6SFWlPsYE4DldZPke12D06QliaLB4SJ
 2o4FCKDeFrJPwEpwZGmomO5qV+W9ELMtpmg/e/3vpyRsA5mDhKdLoVFsk+0BGGBZbMfe2sLTbq6
 QliXmQwTrPDkLG3BaSebNdXDQny/BeX5nDC0Fjk4ajW6O5qHx1n0tj8gYjhC26brSyaQogIUpdd
 5/jrzRxX7x07Z/p0/aMktdh4vUzULyHZVPUV2Vgr1IZJakMHZ33whd61sNiahG09pyto/3vnL/y
 th+lpk0R6BNhYa4UNMDqZS3U4GMSCUwraNd3PNkeEO+agQr0xccuGy2AWWuvL+6hvxqKhcEDj0T
 ZDee7XFoBXOzBVTf41xBNJgqyFUyQP9Ik0FJoFzEX/WUo8UxudFLanpWZ8m2Ij/stU6lgi5cA9F
 tvDjgrnwpXlA3jcQDHnA==
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dbd035c3dcmr1166712137.22.1797426200288; 
 Wed, 16 Dec 2026 05:03:20 -0800 (PST)
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dbd035c3dcmr1166634137.22.1797426199752; 
 Wed, 16 Dec 2026 05:03:19 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348ec04sm41979615e9.4.2026.12.16.05.03.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:03:19 -0800 (PST)
Message-ID: <162d5983-6990-486b-8a38-90639b1ceacd@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:03:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/15] hw/dma/rc4030: use own AddressSpace as DMA
 translation target
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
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
 <2eef8bea-078c-4eb1-96da-47351f1d60e4@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2eef8bea-078c-4eb1-96da-47351f1d60e4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX0fEKWnlabP1S
 EVjBhzSPe5Qbte6kF1k0yimv+ka5OkZgKjxLYq8lKc9mvA/r2h1tXGfWVLlFGaGtZa0lpovELk2
 QB3kbT0/oTwC1dd6PQPqmYgr0Z34VrVtUjW0QDXCqoy6tC2auKN7lTwsmAXix3y29bhj/Q3JLwR
 hp2fl5JFIlgPMdJiL5Ao+p+mOrK7JxWCtEMxrlaz52fNO1vRgqqV9TA1eOf0l1YHAwSoDVs6dlF
 +nxUYd+4hVFDbbjtuspXwhUdTkojGRB7eJ5rKIl0/fA3G9gV6gaRrgyUNq49mvxAhu7xUDGjZ23
 Dewikr4V5bEwkHkOzzdTzcN2K7KWWWcXKm/raVjvMXuzM3dy7ylL61P9tKF2kkDqJY3lvUjyXhY
 BhA1ukTsA9zJuoFUdJNgoyBLTHawoIbiUFLjsEHoveCop9Z7FiQSSshQ39YrEsuu0+E/U9XcFhT
 EuMKbrXJXs3r8V+C/4Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228c19 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=CUcG7dQqwoTfP8d5ePQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzSyag7dH+Syu
 PnMy7E3xJ1LRVDsHLlNO6qCObzbo3CWqt1Irbs5GmZU3sLNHfujA8Pi236/Yo5VmmH56tHBihLu
 ufwUMhnbldXiBBYpZKAj7eVyYN68kCs=
X-Proofpoint-ORIG-GUID: BgERt3GxUY43Vz4Ljbo06CxWbl_1faFT
X-Proofpoint-GUID: BgERt3GxUY43Vz4Ljbo06CxWbl_1faFT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

On 15/12/26 23:04, Pierrick Bouvier wrote:
> On 12/15/2026 2:02 PM, Philippe Mathieu-Daudé wrote:
>> On 15/12/26 22:21, Pierrick Bouvier wrote:
>>> On 12/15/2026 12:26 PM, Philippe Mathieu-Daudé wrote:
>>>> On 2026-12-08 23:57, Pierrick Bouvier wrote:
>>>>> rc4030 translates DMA into the global address_space_memory, and
>>>>> writes to
>>>>> memory through physical_memory_write. Create a private AddressSpace for
>>>>> that, from system memory.
>>>>>
>>>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>>>> ---
>>>>>     hw/dma/rc4030.c | 9 ++++++---
>>>>>     1 file changed, 6 insertions(+), 3 deletions(-)
>>>>>
>>>>> diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
>>>>> index 546ff67908a..f535bb6c2c8 100644
>>>>> --- a/hw/dma/rc4030.c
>>>>> +++ b/hw/dma/rc4030.c
>>>>> @@ -34,7 +34,6 @@
>>>>>     #include "qemu/log.h"
>>>>>     #include "qemu/module.h"
>>>>>     #include "system/address-spaces.h"
>>>>> -#include "system/physmem.h"
>>>>>     #include "trace.h"
>>>>>     #include "qom/object.h"
>>>>>     @@ -100,6 +99,7 @@ struct rc4030State {
>>>>>         /* whole DMA memory region, root of DMA address space */
>>>>>         IOMMUMemoryRegion dma_mr;
>>>>>         AddressSpace dma_as;
>>>>
>>>> (Actually there are 2 DMA AS, this one for SCSI &co and a specific
>>>> one for SONIC Ethernet, they use the same mapping so this is OK).
>>>>
>>>>> +    AddressSpace sysmem_as;
>>>>
>>>> This is the direct access to physical memory bus (where translation
>>>> tables are stored).
>>>>
>>>>>           MemoryRegion iomem_chipset;
>>>>>         MemoryRegion iomem_jazzio;
>>>>
>>>> (These are physical mapping for CPU I/O access)
>>>>
>>>>> @@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr
>>>>> addr, uint64_t data,
>>>>>             if (s->cache_ltag == 0x80000001 && s->cache_bmask ==
>>>>> 0xf0f0f0f) {
>>>>>                 hwaddr dest = s->cache_ptag & ~0x1;
>>>>>                 dest += (s->cache_maint & 0x3) << 3;
>>>>> -            physical_memory_write(dest, &val, 4);
>>>>> +            address_space_write(&s->sysmem_as, dest,
>>>>> MEMTXATTRS_UNSPECIFIED,
>>>>
>>>> Being pedantic we could set MemTxAttrs::memory (it can not be access to
>>>> devices, while the other port dma_as can). Just mentioning, out of scope
>>>> of this refactor. Also some stl_*phys() should be more appropriate.
>>>>
>>>>> +                                &val, 4);
>>>>>             }
>>>>>             break;
>>>>>         /* Remote Speed Registers */
>>>>> @@ -503,7 +504,7 @@ static IOMMUTLBEntry
>>>>> rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
>>>>>     {
>>>>>         rc4030State *s = container_of(iommu, rc4030State, dma_mr);
>>>>>         IOMMUTLBEntry ret = {
>>>>> -        .target_as = &address_space_memory,
>>>>> +        .target_as = &s->sysmem_as,
>>>>>             .iova = addr & ~(DMA_PAGESIZE - 1),
>>>>>             .translated_addr = 0,
>>>>>             .addr_mask = DMA_PAGESIZE - 1,
>>>>> @@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error
>>>>> **errp)
>>>>>                                  TYPE_RC4030_IOMMU_MEMORY_REGION,
>>>>>                                  o, "rc4030.dma", 4 * GiB);
>>>>>         address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr),
>>>>> "rc4030-dma");
>>>>> +    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-
>>>>> sysmem");
>>>>>     }
>>>>>       static void rc4030_unrealize(DeviceState *dev)
>>>>> @@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
>>>>>         timer_free(s->periodic_timer);
>>>>>           address_space_destroy(&s->dma_as);
>>>>> +    address_space_destroy(&s->sysmem_as);
>>>>
>>>
>>> For me, sysmem is implicitly physical memory.
>>> In case it's clearer as physmem, I'll update this patch and follow this
>>> pattern for the rest of the devices.
>>
>> No need to bikeshed on that, I was just corroborating with the
>> RC4030 notes I took over the years.
>>
> 
> That's done, should I revert the change?

No, I'm good.

> 
>>>
>>>> With the review I'm tempted to rename as physmem_as. Anyhow,
>>>> faithful conversion, so:
>>>> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>>
>>>>>         object_unparent(OBJECT(&s->dma_mr));
>>>>>     }
>>>>>     
>>>>
>>>
>>> Regards,
>>> Pierrick
>>>
>>
> 
> 


