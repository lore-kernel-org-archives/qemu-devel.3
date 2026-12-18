Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8A0606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXcaHXDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SiT6N35W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeT8a-0005lp-Gb; Fri, 18 Dec 2026 03:16:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeT8W-0005jS-G4
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:16:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeT8T-0003wi-Ng
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:16:19 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q0WJ1844612
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 okUFwvlJOhHoQ/c28v8imkSTOcPKP6jy4KC8AWpYwx4=; b=ZXcaHXDGTrYtT9lL
 pdHBrUUjrsAx4cREuoZS3hxc5nWCFaBJdvhrYTTxFhbeWxaDqUgHqTcbCF/IILnv
 xP7ntSWdIRh1JXrmHfHiYZysFa7MD0L14udTGWlADcNPjji+PcaCBXMxchKFMj3C
 REzRXHImEehlH5L9GsYTFu2bncMsdwkfVE3+ql+QHkY/+w0dmdm0Rf3cUjCTnDMq
 wqautOGizmIHVPpx4e4fbTObyEK/65qgsibp5TIWay8u6R1ShCRkK4Q51dsjpdyl
 VKDUqjrXoRDyw6vk+R5VicIKQGdTgsdH1PNsD5HimY4FIDuLFNyo1J99/ChBVcmS
 hhVIjw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0f6v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:16:16 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dd7bfcf3e1so102304137.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 00:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797581775; x=1798186575; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=okUFwvlJOhHoQ/c28v8imkSTOcPKP6jy4KC8AWpYwx4=;
 b=SiT6N35WZEn1/SbHHjzKvF69vuLcBif4zwzRy0UUCsHK5x4kfthsOQ3JbL6I9um2vR
 GCGUJYHDLG8Na8SLbaJxdKX6yew7Z0+GrnIGmYuNIlyu9RbX9xUvs9wuLHe9cDvo/4sR
 rDa2/I2BGt8/FfxfZTvyiE2k1kI92T4/XVtGvZCOzhkdvkjQIUAbp6LOINVZvFJ83Cax
 SFmrzWVGmfsGP+KfX42S6aqD65mK+Xxs0VkSb+IoqD+1PC5Xiel4R6alDaUUYnAGJRCY
 DdMVPWtcvGd2LDt6C9MmiSe2EDTeUzd50rPT2CQIclxVoHNVshsK/HF2T9jDcPVLHVcy
 XAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581775; x=1798186575;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=okUFwvlJOhHoQ/c28v8imkSTOcPKP6jy4KC8AWpYwx4=;
 b=txW45jocZO3YJNVBzmwBTOJj4J9NagFrnk0AUmsJIZ/dmoZizrjDD/CpPnBxGK8qin
 +NSouSe6+PB0S3XnhTkISqJFev1RYQ5BQ7qx8RgifboMHmxZ150ZUp3NxPnrIXlhxm5v
 DGeC69Bph7UeGDklQfRA+qUKcm7nn0XbjVSk8/uG08xt1ECFVvuK3moW7X+xtB/s/lg6
 71hP6sndsEu2/fTwhi54c1XT5eHpddDc6HifIMN0zZj/RiS0WrVqSnfznYnb6jrbYZ6E
 bdpzK77fwsdd+cDdeX8bTVDnBaNIKVCYRJGqLHMhyDRLIBxQQ8aKJejNwMmT+6ZPrP5m
 nc2A==
X-Gm-Message-State: AB4q+uFvFGg4f0NiPKNjuojfSSLCPDq/ioI8lEXhBwN3z+Z+ZXzGUdl9
 FFOjbgg2ALlMXUS5GbRWIs3w81HeYJMVpwh4NqMODvXxgSVziTwc5zPSXqb38vWWmNcwHku88AG
 uB3UpNCPr1uWqXpQmU2qABMbkvNOBkUY4ZTTlqyYnm8pbW97WF+rfgHgTxQ==
X-Gm-Gg: AZFdTZfz1u9CykPALJHpWH9+5vMrK8LAqlLh4ekp0h455qHuGW5ql7Sdk01EIfJadOf
 BgfuC4U+oqDE02a46vtVC7U8g9mKNIqHIbVcELHgFBQS1A9g+MR1KKklQgEfZBLhepsZPrgeUaF
 vs9PQoBS+ufYXEyI92zwqMR+EAWOcVxfa8KcQhLKcVT0kIL/Zs6xjNADr1FLaS5TYEJzPx0Ztlu
 05pEbMd0iKVBUt4QBBWeI1pAXrZWouz+qZqVOOrvfkfpjG3yJlNitRWI50mAs277CcOpB4iUKZj
 aD4JnFuGlFIb87+3tIZJSfmo/gTjbiypMfx9/zgSino69EYtsahMGrz36Cvxcu462lr3rF/h5Ds
 ebhBoZpoh/POTkOHf0ro/RTLOCWiBA5k7W8ErIoORnz+KWbXXVrrUWi2WxAIuS4KC2jUUt2U2Tx
 eQpFEprvKYGIQGdQde3w==
X-Received: by 2002:a05:6102:508a:b0:7dd:8599:9415 with SMTP id
 ada2fe7eead31-7dd8599bc06mr29869137.15.1797581775353; 
 Fri, 18 Dec 2026 00:16:15 -0800 (PST)
X-Received: by 2002:a05:6102:508a:b0:7dd:8599:9415 with SMTP id
 ada2fe7eead31-7dd8599bc06mr29856137.15.1797581774838; 
 Fri, 18 Dec 2026 00:16:14 -0800 (PST)
Received: from [192.168.69.209] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ebb679bb54sm11583787f8f.49.2026.12.18.00.16.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 00:16:14 -0800 (PST)
Message-ID: <b40eaa4a-3dd2-4ef1-821e-f9b266952afe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:16:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] hw/dma/i8257: Use own AddressSpace for DMA
Content-Language: en-US
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
 <20261216153336.84683-5-philmd@oss.qualcomm.com>
 <d8640602-cbb0-c51e-f950-eacf20545eb8@eik.bme.hu>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <d8640602-cbb0-c51e-f950-eacf20545eb8@eik.bme.hu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: XzKZo6M9_1QxKhN-K8hQ_5a9M9iwGOt4
X-Proofpoint-ORIG-GUID: XzKZo6M9_1QxKhN-K8hQ_5a9M9iwGOt4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX6YOXXanU4m39
 6XT6Zn6O5Q3NqWJapH9xdXXlUJTPDsc31ZtcavPLE5ETcFggrqgRdIKLQPtK3EeNHZBVwj1hBeQ
 8TNkFTpAK3geXIb+Rsq2RS0J3tOHfe8AaKQQFFp/LkG89D/mVbbqttMCk2iCzJXeTINhRL90xMy
 bK5z8mE3XckPpBFj36aGbE21L/GQ6/hxY3N970QZh+3YGOHBkpb8fdS4K4PwXF623iVfp+RzOHc
 57fMjfhW1tauayDKw8BNaWau3GYnbW3SHexteuDZdFjfn6aaoU4IzdloJ+57p2hug4J7pmztKHq
 TEQ8EpYiA3X/ShCgJ6rQpgmUzlPx9IQpVUqegaIzQjU9af4jkvGlX8kUwSESBGGYctkOgJfBLoy
 oR53T0puDGjmVqdA+yZJRez1kHiAlrSHqCDwSPAf3F02hLlRs3AYSRYEKIAiT8+0r16s8/OYhMu
 z9yxRA76luveAA8SquQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX9DyKemSXr5pg
 inpLKBYLm2zYDgM7MLlg1wGx+SLsCOEu+IqBirWoM1N5FcXpMdTcvs1do3mRwKQh/kscsAJr6ii
 L1GK4TTX0dILjp+1ktQd9fpNcsyxN1A=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24ebd0 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=84mYeRCiArWio8semIYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180032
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

On 17/12/26 02:53, BALATON Zoltan wrote:
> On Wed, 16 Dec 2026, Philippe Mathieu-Daudé wrote:
>> From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>
>> physical_memory_read() and physical_memory_write() access the
>> global address_space_memory. Use a private address space rooted
>> at system memory instead, to later make that root configurable.
>> No functional change.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> [PMD: Rebased, reworded, use address_space_rw() in i8257_dma_rw()]
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>> include/hw/dma/i8257.h |  1 +
>> hw/dma/i8257.c         | 18 ++++++++++++------
>> 2 files changed, 13 insertions(+), 6 deletions(-)
>>
>> diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
>> index 33b6286d5a4d..325aea3d0d90 100644
>> --- a/include/hw/dma/i8257.h
>> +++ b/include/hw/dma/i8257.h
>> @@ -36,6 +36,7 @@ struct I8257State {
>>     uint8_t flip_flop;
>>     I8257Regs regs[4];
>>     MemoryRegion channel_io;
>> +    AddressSpace dma_as;
>>     MemoryRegion cont_io;
>>
>>     QEMUBH *dma_bh;
>> diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
>> index 29e7e93c4e77..43a11fdd4f22 100644
>> --- a/hw/dma/i8257.c
>> +++ b/hw/dma/i8257.c
>> @@ -28,7 +28,7 @@
>> #include "migration/vmstate.h"
>> #include "hw/dma/i8257.h"
>> #include "exec/cpu-common.h"
>> -#include "system/physmem.h"
>> +#include "system/address-spaces.h"
>> #include "qapi/error.h"
>> #include "qemu/main-loop.h"
>> #include "qemu/module.h"
>> @@ -425,6 +425,7 @@ static hwaddr i8257_dma_addr(I8257State *d, 
>> I8257Regs *r, int pos)
>> static void i8257_dma_rw(I8257State *d, I8257Regs *r,
>>                          uint8_t *buf, int pos, int len, bool is_write)
>> {
>> +    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
>>     int unit = 1 << d->dshift;
>>
>>     while (len > 0) {
>> @@ -435,11 +436,7 @@ static void i8257_dma_rw(I8257State *d, I8257Regs 
>> *r,
>>             n = MIN(n, unit - (pos & (unit - 1)));
>>         }
>>
>> -        if (is_write) {
>> -            physical_memory_write(addr, buf, n);
>> -        } else {
>> -            physical_memory_read(addr, buf, n);
>> -        }
>> +        address_space_rw(&d->dma_as, addr, &attrs, buf, n, is_write);
>>
>>         buf += n;
>>         pos += n;
>> @@ -619,6 +616,14 @@ static void i8257_realize(DeviceState *dev, Error 
>> **errp)
>>     }
>>
>>     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
>> +    address_space_init(&d->dma_as, get_system_memory(), "i8257");
>> +}
>> +
>> +static void i8257_unrealize(DeviceState *dev)
>> +{
>> +    I8257State *d = I8257(dev);
>> +
>> +    address_space_destroy(&d->dma_as);
> 
> Is it OK to do this on system memory? If the device did not create the 
> as does it need to destroy it or can it assume it's managed 
> independently of it and it just gets a link but does not take over 
> ownership by that?

get_system_memory is a MemoryRegion, its lifecycle is external to this
device and is not affected.

dma_as is a device internal AddressSpace used to access it.

> (Also if all callers just set this to system memory 
> then what is the dma_as link for? Are there patches coming up which will 
> set it to something else?)

As mentioned in cover it comes from Pierrick series (now at v2
https://lore.kernel.org/qemu-devel/20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com/).
This is a necessary step to support devices accesses to particular
address spaces in heterogeneous systems.

We are taking great care to not break current device models, while
keeping the API changes minimal.

> 
> Regards,
> BALATON Zoltan
> 
>> }

