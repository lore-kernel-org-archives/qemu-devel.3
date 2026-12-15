Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303DD606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fA5luTeQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9t2KiNX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdac0-0000o4-7E; Tue, 15 Dec 2026 17:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdabs-0000n2-PS
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:03:01 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdabq-0003fX-Pe
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:03:00 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH813109419
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5+I7Y1SjQToXt4oqZ8p0OwRC5RaT8BSFmdwzIaEL8WM=; b=fA5luTeQBOf3Bm7h
 7WxAeiSj01vrRHWR74oa1V0FyocWJHezIX18NHhPQT5y++18pPAtL1w49CH9KAlt
 ItSoYGuBt916/7OBMOWmHUE8UmIfv3eWmN/IdlQvm2T6IJNeam94RPPP6iOvfJ70
 6MN5OXsADyg9Vfx6e8aDLbM7s1O8J4vC7a1ekt9wKX2Ueo/Q5wMd605l/kahAWTu
 FdYkrA25z9Xkj12TD5n0J/8Jbq7Hk/8HeCKyS04Y06LPYtuyHCIhru3WBF57Es+b
 f/B0xRhDtmcaQKRgmPiw4/WP1Sf9+ot/wN5ULJiC5z7mRiAPae0lvdpOMnDmFuyG
 Glyikg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3juc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:02:56 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f0185f6df8so976858e0c.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797372175; x=1797976975; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5+I7Y1SjQToXt4oqZ8p0OwRC5RaT8BSFmdwzIaEL8WM=;
 b=C9t2KiNXFpzWEb1L1ab/MKKQqRaCL/q6wzhvvSPgr4nrz9NLw/r/ai5slSY+i5DzG7
 eh4bG7nEGZ/ul2EsSOYTDaaBTjtEDDsDofJojaPaqjMNzaGG7heXTpWItQR1SM+h3i5o
 lt4UtcT4K2esqpPxT+Ebn9zgDYnNi1LzQ1F0P1bIdgUDKYnUKaqGP3ieLnWCD0+L/JjL
 p2LQQD689O1hp4tqz39Sv1XESu6gKMh3VRwWJJHo3JOWbJiigjLCSvEkxuDLiqHG8l0U
 vNMme9Kb+adbYa5yU3fJKhFz6Tg9GDsHFT5TQAzaWbM0MV0hQw0XjhueBfOJXlnLG8pa
 N29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372175; x=1797976975;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5+I7Y1SjQToXt4oqZ8p0OwRC5RaT8BSFmdwzIaEL8WM=;
 b=iX1EMHgwUulIWbsSvFYib/5pyDcaq2shKQq/qkD5R68PPhvye0L8ZeUPDAjp8zHow+
 9S4e/L960lwlQ4NByEa+djTWjDJJYSqa92ZbntAyfp4Ayme6MRaD0UHLVNyE40v8+mhH
 o/DLnl2WDnMbUVlSQQE5UCVTBQAqxvUoI0jN3wpYaH3Yni3hLc4sV+iTI/rURccunn4z
 quMQI925dYqFcakob42ksT7mWdOC1xHRw1kqT6cUGWDHBmODE4yZJ8IBOHLU83sBlPNK
 FoxILZQeaoCJ27N77lywkTS7/UJfGf704JL+Xpg8UiQ/Q/YxJtvNSsUKm/fWdRnuk+pg
 pZOw==
X-Forwarded-Encrypted: i=1;
 AL+hErHv/VMKqmsNpNels1nGbHfKCKjqfipglLo+DP5keyVusf2eHCxhz+A1LFTfNi9zcAtpJ6VlIvlv3uFF@nongnu.org
X-Gm-Message-State: AB4q+uGi8vE0UGzDfHWzdY/ZwWAYsMWZA5YdwA9uFzVy0zX1xSUogzhe
 pRd8SE9c3dnFPFV9gGlIRo7DOqKIs/R0SJNGRPim36sX2p7GnSkclUqjymVhLe2W6iomvrsfldd
 xJedTuASIi/pFwnTx3fzlxkfitZbSxcotCcsjxjWyXWfhpGnZnJYB/DaI4Q==
X-Gm-Gg: AZFdTZdRSsrYXehmV6X6LbUyWtYcCE6kXDJSq/qIwpiTO26wruzpq8P/6VJqPOjaqtk
 QvHAvUQTAmaMfZs6qLzT6fwUxZpqu1SfRaukA/qk38zj75vZUM7iFKosRMJaQbud21wrBfJQAKm
 TBtNXlc7v6ZfAiGKxHjBNRIKy6eKVBCe3J6nvEg4wxfcM5QaM8A2y8iz7hjZXddgV/elH//4U3a
 Fv+WNAoycSfXSGGfP/nerDEFjLL4zFYH05hJuFm6XDsXTS263BfbXC1/I/CrzLPsplmquF2gtIi
 HBWHqgpXP1uU6PNLxcMz3FXOm0MiSQx1wuy48DTky+eKYQ4PsWCCpedvTn+wGdEol6a5N67NS/z
 S23FiBRNPystkQcIn6FG+UMap2huPQmGLW9HfuHdR0g2NA5N/GaPnZPo5SPNiIkA8vbtjfZBlfj
 hedpU+dBI+k7DYkdA6FQ==
X-Received: by 2002:a05:6122:d28:b0:5f0:1286:a593 with SMTP id
 71dfb90a1353d-5f1ab69904amr756951e0c.16.1797372175317; 
 Tue, 15 Dec 2026 14:02:55 -0800 (PST)
X-Received: by 2002:a05:6122:d28:b0:5f0:1286:a593 with SMTP id
 71dfb90a1353d-5f1ab69904amr756931e0c.16.1797372174893; 
 Tue, 15 Dec 2026 14:02:54 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327a1dsm1181008f8f.34.2026.12.15.14.02.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:02:54 -0800 (PST)
Message-ID: <09bc7f5d-8180-4fef-b468-169c5aa86998@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:02:53 +0100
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
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <9cd28fb2-c627-410f-93a7-ae525ae41186@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfX6Ci9MTOTxBup
 Jd+PWpd98LSOHYtZN28ikW9dPE35rjn9Gg140Fl6hK556/QcghfDO6HSr4V5iY3JwdaAzvMrrLw
 gafsUzQ1meGOYLRTnhH8rT92BYPcI74=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21b910 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XpFv62Y1ytpxUjb2xuAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: 3B7IgesUrE5oaMFBgE0zh3GmJ8mavB_E
X-Proofpoint-GUID: 3B7IgesUrE5oaMFBgE0zh3GmJ8mavB_E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfX4+XGkFdCknf7
 sj0eoKu3Rvgpsro7BBXRIriE2vHoRTILB4p1Ek8PfSBQ/d4IgcGvXnEWfYEqVXEwy4DBLEi44ip
 3omxJ1QYimCJsNXVewV7H3d24hLBZP+Jx5bPpnriqpkm1bhdAVW0YqNxoy+RTBTjSqV9MIoWJeI
 Gx+GPF74i3vIunPyq+SGCgv9MuhWMiO8uTMLaIKkmGS+sCR2zvFIrQV+ok1K5LF/U70ciXckUOF
 Wvq/MV/BmI1dDBshISlL3WVR4HxeZJnnOtsIX52Uc5ua8DYWzdXI86NWKOl4AkdreCO4iYzWP92
 zQmQcFxu9UV3EsPUYDkSBo0k5NJW1mLJrq0v/EezDRmvpXAvgS1UtigOG91R6tnC6gIzF9sTsIu
 IwmSYdD0Zpn6yXARj2wfc49m+Wmxq1VNIHbYxcHxgY54Jvjm8aL/KBHipJXbvVsA8Ltj7zeY0Iw
 aVMkYEt58n3yGQUOXPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150087
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 15/12/26 22:21, Pierrick Bouvier wrote:
> On 12/15/2026 12:26 PM, Philippe Mathieu-Daudé wrote:
>> On 2026-12-08 23:57, Pierrick Bouvier wrote:
>>> rc4030 translates DMA into the global address_space_memory, and writes to
>>> memory through physical_memory_write. Create a private AddressSpace for
>>> that, from system memory.
>>>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>> ---
>>>    hw/dma/rc4030.c | 9 ++++++---
>>>    1 file changed, 6 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
>>> index 546ff67908a..f535bb6c2c8 100644
>>> --- a/hw/dma/rc4030.c
>>> +++ b/hw/dma/rc4030.c
>>> @@ -34,7 +34,6 @@
>>>    #include "qemu/log.h"
>>>    #include "qemu/module.h"
>>>    #include "system/address-spaces.h"
>>> -#include "system/physmem.h"
>>>    #include "trace.h"
>>>    #include "qom/object.h"
>>>    @@ -100,6 +99,7 @@ struct rc4030State {
>>>        /* whole DMA memory region, root of DMA address space */
>>>        IOMMUMemoryRegion dma_mr;
>>>        AddressSpace dma_as;
>>
>> (Actually there are 2 DMA AS, this one for SCSI &co and a specific
>> one for SONIC Ethernet, they use the same mapping so this is OK).
>>
>>> +    AddressSpace sysmem_as;
>>
>> This is the direct access to physical memory bus (where translation
>> tables are stored).
>>
>>>          MemoryRegion iomem_chipset;
>>>        MemoryRegion iomem_jazzio;
>>
>> (These are physical mapping for CPU I/O access)
>>
>>> @@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr
>>> addr, uint64_t data,
>>>            if (s->cache_ltag == 0x80000001 && s->cache_bmask ==
>>> 0xf0f0f0f) {
>>>                hwaddr dest = s->cache_ptag & ~0x1;
>>>                dest += (s->cache_maint & 0x3) << 3;
>>> -            physical_memory_write(dest, &val, 4);
>>> +            address_space_write(&s->sysmem_as, dest,
>>> MEMTXATTRS_UNSPECIFIED,
>>
>> Being pedantic we could set MemTxAttrs::memory (it can not be access to
>> devices, while the other port dma_as can). Just mentioning, out of scope
>> of this refactor. Also some stl_*phys() should be more appropriate.
>>
>>> +                                &val, 4);
>>>            }
>>>            break;
>>>        /* Remote Speed Registers */
>>> @@ -503,7 +504,7 @@ static IOMMUTLBEntry
>>> rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
>>>    {
>>>        rc4030State *s = container_of(iommu, rc4030State, dma_mr);
>>>        IOMMUTLBEntry ret = {
>>> -        .target_as = &address_space_memory,
>>> +        .target_as = &s->sysmem_as,
>>>            .iova = addr & ~(DMA_PAGESIZE - 1),
>>>            .translated_addr = 0,
>>>            .addr_mask = DMA_PAGESIZE - 1,
>>> @@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error
>>> **errp)
>>>                                 TYPE_RC4030_IOMMU_MEMORY_REGION,
>>>                                 o, "rc4030.dma", 4 * GiB);
>>>        address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr),
>>> "rc4030-dma");
>>> +    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-
>>> sysmem");
>>>    }
>>>      static void rc4030_unrealize(DeviceState *dev)
>>> @@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
>>>        timer_free(s->periodic_timer);
>>>          address_space_destroy(&s->dma_as);
>>> +    address_space_destroy(&s->sysmem_as);
>>
> 
> For me, sysmem is implicitly physical memory.
> In case it's clearer as physmem, I'll update this patch and follow this
> pattern for the rest of the devices.

No need to bikeshed on that, I was just corroborating with the
RC4030 notes I took over the years.

> 
>> With the review I'm tempted to rename as physmem_as. Anyhow,
>> faithful conversion, so:
>> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>
>>>        object_unparent(OBJECT(&s->dma_mr));
>>>    }
>>>    
>>
> 
> Regards,
> Pierrick
> 


