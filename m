Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3368606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQwu4RiE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3gmxNZU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZ6h-0002Dg-Eu; Tue, 15 Dec 2026 15:26:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ6V-0002CX-V2
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:26:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ6U-0000lB-6E
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:26:31 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwcbL1006578
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mJtcZ2ovW6TNwga+sW3VGolst0lVUoCLhHh9BwbB97s=; b=HQwu4RiEA8MfeA2b
 vKo0qW4qNLj1Jl9lkTu5ZE31+6TWJvnn3O+7E0LzxMM/804bUPpaaclE9JLAvpu0
 ON0bhGUDajgUs4mTrOqplA+yCUsDNhyfkogts8TlzImVNOUpzSIGRZl4wXkrNuDg
 Tz5CDNMj8bZpAGq8EsiTZi5Ow9O1vviOjcC5WzrCH38x1Y7Lj1fa3fIZ2NDwrCTh
 OcmCcRVBjJrpfvpET/mxU0jE9/pxuw28RtmB21mfLbfQnWUKnHzrz4u5PhUaKoaG
 sWI12PxlHugmttNbDu2kdv1g/SIfHUiqZbE6bq8TBPhd/LuUdSU3S5uJUFzR4DWo
 dFFG5w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bguatq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:26:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-537548d4bc0so24082681cf.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 12:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797366387; x=1797971187; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mJtcZ2ovW6TNwga+sW3VGolst0lVUoCLhHh9BwbB97s=;
 b=K3gmxNZUhkHE0GXoLt7YeI+jtl0xbe+2niLG2KkKyrm3EpKQZsdd8G/InfF0f2XcFU
 j8WFq8kGd5DmG5r34sHijIiPZEBDU+g7fBee4k6nPiBoQYZ4JG0YVKpUotLt3K86kUB5
 LSKbPcSpT3BT2eu4SN0xfZiJJhNqsIJUP7kPX2iW8GYog7hoYw2SGjAmr/8sGGxpseD/
 FY8fQXjLb/FTv1j1HywFeDkNiBhz9Hu85NTrx6kMq0RwaoW4q+EMdN/xIJWn2CqhrBZo
 yKFmMV8fHE3To6/I3SfKTDpEbrglj1TZwG+vbfYjALaOT5kIBQalj+/jORLi7ufGu85u
 4kFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366387; x=1797971187;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mJtcZ2ovW6TNwga+sW3VGolst0lVUoCLhHh9BwbB97s=;
 b=NVEKpMemjnkLBBBquFK96TtW+MqcEMTuBURCx1R/GbFzpukZOPegjwYut1maxBBZZs
 UKmaNg7KvfURkzCwXt/MeFVIbcZiueQ15bWbKSm2gUelhZ1nTdBgL5nsklTTK1hvMZvA
 fFKTXErd2NuyEHzuH9sICC+YSm3m5gh6dVqyWoG46iLXFuVdgsSl2C75XnKAoxEjvlZX
 iQKbIYC8rPRqj/oqjJqt96KjTqkHxLggIyiouEa+MQHnOfebVr3N7nJJsaNeb6fzQ8FN
 TBK26kCqzRdwkvumqcKUPEcEjOYLDxGy4pU4GJv57dDvBcbpWS/2yxJ8o+o4wBfCVfP+
 wQTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGyyqKXy69nL3b685mRxSKkh5I/593a6i6ILZIEP4H1EHUlNoiZY7mlZ0u0U56/DKiZhZ4RqOlSJgLE@nongnu.org
X-Gm-Message-State: AB4q+uHKTodbip31F7uW3/K3mRYSIIkkp1fc+qj/5fIfCmRUQb6pUo3W
 BglU3kOQcykzhgAeVBQZxh8ZYqa2iOYmytMGcpHGI5K2CqGvuqwwx0ndZYzzw7r05Q0+XLUMYZc
 D8fju7ReLuj8LIXmfRRxJDFUg8AublMaw+VDBgxsCad7UbLee99BgHNw1Hg==
X-Gm-Gg: AZFdTZc1SX40cc4KNvkMDw8E16HKZztnZt4g5VS+AHSGHUovgKYyiBdUXwyeZLmQexi
 B5URedXkV/+IIWb0bQRm3V0Mwgnr/aJgo2ArI8zV6s1zbqg5OfwpIQAO2jfrDwNNET2nRoqPdDF
 4Swzfm/jcHY6+990vkirBzqhZl8YN+magmiGvwnl9QAZ0hlPjKLs8r8CJEp8V4aV1GY7D36DptK
 ebf7Ogf22k2WyFBLGxlqTjDVzF3PrXT/XfxXoP60m+cOan/jrs8U5L/6kbT4BSHmVTh7PP/x+i+
 Mj+BgiE8HPLzdQzzHsJLpJgUg40tHLPs0KXc9rA78ERSiPKt0kDEfjiuiEQsPU3l4cc/VTyhLOO
 PcFGZ8QREvw6m++kBHUmakaYbUHhId3AUK0W6MJy7I/205rSG58p10jhiUjbCC1KxcGpa3VVbNH
 cFs/E8xQ==
X-Received: by 2002:a05:622a:a09:b0:560:2999:ed55 with SMTP id
 d75a77b69052e-5603dd6d498mr8660521cf.17.1797366386931; 
 Tue, 15 Dec 2026 12:26:26 -0800 (PST)
X-Received: by 2002:a05:622a:a09:b0:560:2999:ed55 with SMTP id
 d75a77b69052e-5603dd6d498mr8660161cf.17.1797366386467; 
 Tue, 15 Dec 2026 12:26:26 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d7f8bsm1022717a12.31.2026.12.15.12.26.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 12:26:25 -0800 (PST)
Message-ID: <56845e65-10fb-4fc1-b11a-6e716c5fdc45@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:26:21 +0100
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
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-13-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: t9Nn6dAPahnzDfq9ZwHFOx8Y1abKdSZO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfX6leTmY65mdIy
 SX3jKiUMwrzJxqlO7d32JLO7pz3pu8E7toGGUJHOTrxff+Y6wuYewDgigXwEGgmwAtnLR0YGCR+
 gXgHyRbK7rJhBlTJIQnAM5CPc7qyL2M=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21a273 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-Nv7A91z81XBUc2zpzQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfX1PyEQZMH8Dbu
 GLRuGyV3Wh2s74YlI7x7sTAv9PXqKQ8Jxy4qtaUfYnh1cADA/O8fN/j6hU3qUadutA6ilNN+4xn
 7MbiENwr+gayeFzfazpQqa287hI7R8agMHP9cTCN/w6H2j2e4p1DCLCyVMTuWkyJbJ0mhQsuIrQ
 1JRxjRj1UWuBTIDdupuJC55j1T9CgyyZbqY6MH+WheXSAgvaxztQJ6AePwuHzdy6nI1cWUy/J8U
 wnr8eiWrYhCShHA07pqZ9F93DEdmU1EZobrSy1mivdhr+f8k6eZJhT66Hpb4zyLtEzrXw2F2I8h
 p3F6KjoYKdg8dvpw5eD+GUCrfV7AzFbO5Rfk9WSf2zEf8FFz871E9iuCWsm8mVC6E3OFpriIzxA
 4BDJTwqUi1kAyLiY5Jwp4C/+eG7VoOScDRLBU0VPKrfe+tF0nouynv6/+cJphq64TnSXkOIRR8k
 2LAWwd4VSTccUYiLAfw==
X-Proofpoint-ORIG-GUID: t9Nn6dAPahnzDfq9ZwHFOx8Y1abKdSZO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150081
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> rc4030 translates DMA into the global address_space_memory, and writes to
> memory through physical_memory_write. Create a private AddressSpace for
> that, from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/rc4030.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
> index 546ff67908a..f535bb6c2c8 100644
> --- a/hw/dma/rc4030.c
> +++ b/hw/dma/rc4030.c
> @@ -34,7 +34,6 @@
>   #include "qemu/log.h"
>   #include "qemu/module.h"
>   #include "system/address-spaces.h"
> -#include "system/physmem.h"
>   #include "trace.h"
>   #include "qom/object.h"
>   
> @@ -100,6 +99,7 @@ struct rc4030State {
>       /* whole DMA memory region, root of DMA address space */
>       IOMMUMemoryRegion dma_mr;
>       AddressSpace dma_as;

(Actually there are 2 DMA AS, this one for SCSI &co and a specific
one for SONIC Ethernet, they use the same mapping so this is OK).

> +    AddressSpace sysmem_as;

This is the direct access to physical memory bus (where translation
tables are stored).

>   
>       MemoryRegion iomem_chipset;
>       MemoryRegion iomem_jazzio;

(These are physical mapping for CPU I/O access)

> @@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr addr, uint64_t data,
>           if (s->cache_ltag == 0x80000001 && s->cache_bmask == 0xf0f0f0f) {
>               hwaddr dest = s->cache_ptag & ~0x1;
>               dest += (s->cache_maint & 0x3) << 3;
> -            physical_memory_write(dest, &val, 4);
> +            address_space_write(&s->sysmem_as, dest, MEMTXATTRS_UNSPECIFIED,

Being pedantic we could set MemTxAttrs::memory (it can not be access to
devices, while the other port dma_as can). Just mentioning, out of scope
of this refactor. Also some stl_*phys() should be more appropriate.

> +                                &val, 4);
>           }
>           break;
>       /* Remote Speed Registers */
> @@ -503,7 +504,7 @@ static IOMMUTLBEntry rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
>   {
>       rc4030State *s = container_of(iommu, rc4030State, dma_mr);
>       IOMMUTLBEntry ret = {
> -        .target_as = &address_space_memory,
> +        .target_as = &s->sysmem_as,
>           .iova = addr & ~(DMA_PAGESIZE - 1),
>           .translated_addr = 0,
>           .addr_mask = DMA_PAGESIZE - 1,
> @@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
>                                TYPE_RC4030_IOMMU_MEMORY_REGION,
>                                o, "rc4030.dma", 4 * GiB);
>       address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr), "rc4030-dma");
> +    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-sysmem");
>   }
>   
>   static void rc4030_unrealize(DeviceState *dev)
> @@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
>       timer_free(s->periodic_timer);
>   
>       address_space_destroy(&s->dma_as);
> +    address_space_destroy(&s->sysmem_as);

With the review I'm tempted to rename as physmem_as. Anyhow,
faithful conversion, so:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>       object_unparent(OBJECT(&s->dma_mr));
>   }
>   


