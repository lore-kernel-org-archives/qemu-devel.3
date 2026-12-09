Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AFA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu4wSg2Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TuPV8eC+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLa4-0008Ua-SW; Wed, 09 Dec 2026 12:35:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLa0-0008U0-Jg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:35:49 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLZx-0005D4-Gb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:35:47 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9FgOie2096319
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 17:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MpQ8O3E99NllaiAIl9WtaQUhdoAIPDm4w0VE5C1hyo0=; b=iu4wSg2Z2qmdYHrc
 MF34TqAryKmZlnzeKcK2S5QfdhZOE9aZYa5XksBtwzPaqahHTN9tfaKvfpT3Ng/Q
 F4G5UQTtC85MrTxCJPSq7qvdBD0iCHvL1YvhUxQAPl9rOxBxocpdusO8AhMl/jnx
 k8v7a7Ao7PCh+Otf4FtFHrJNPHQCV8dK6fRynCTT3UfBuFHC3np1hTOxPbvMoA3Y
 yyt03saOv0/SjUvbM9rPbBavcGv8xFbMr9FT5HAtYlG8rHYYcpdEiub+VPBSaLAN
 4lpblXpL21dVsSweSgeOQSuMRkkIjjWbuAp5RgFzeXr1QU+keqQz6RimhZzCaL7B
 TMsV3w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mugt0f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 17:35:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386c3309469so2092604eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796837740; x=1797442540; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MpQ8O3E99NllaiAIl9WtaQUhdoAIPDm4w0VE5C1hyo0=;
 b=TuPV8eC+7ATNv/kzNYEEUkhYX+kvic+DkbgaIJ0Z3+rQD2pq76Js4vHXtUb0UQ54hH
 w9GXwcwbcbfuC/2PcSm2w6uEJIJfzhud4HAlyFjZ6bWa/nzBAxE5ACGzO62hba7zqwgT
 dv6vgMuKT2OtdOLJSd9XVtOsbZFM4IzAeUtruBS2BRoSoB1UaFiflZLG+orvuM1hNcOb
 WN2BQiDPRZKRSMjREnZPUNQlFACc2PGyaBmhIQEoSIdjuTp95XMLC2XrziFBuVH0/jGE
 2aPS1IqOSoUPDTE9016I15ZD3lSNo5A3TuG1RA2Mhr0iVgT0vuHN2RDrN+ZoaA2/UTB2
 h78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837740; x=1797442540;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MpQ8O3E99NllaiAIl9WtaQUhdoAIPDm4w0VE5C1hyo0=;
 b=1k83GsDw2wGggqxut8nHgNicdFjCr03E0DuwQln3BtP/9tsTXLZQiZePgSIJyrv9Ov
 m1ppyJdmeSHA/cbEP6k2EnsocGy4UtwYS639kfutTsvyIDtikitvi8htZVoIByMlZgPH
 mmkN0AYdNWZtVx3uhUczXbT9KK8X8//oWltOOoUYHZeu6WVih/p9epJQ89wJ3EV44Uka
 1MYvPrPQ7u9y/NEJISycfp4SJ51xZcTDxrUej8Op87FlgdDbqYCryM9Fqm22XDrELt+J
 69agaYI8l5/GslVRAbUCukm8r/G8SQ3BmMyzRaItgFJBvKBw1SE8L8/eBlSuZ5eCOL++
 ce4w==
X-Forwarded-Encrypted: i=1;
 AL+hErHwIqsbkBbvFLGw5cQuxJAK+crkMZ2AvUOdlF6OH6hjL09KaTV/f+qLi8/ohsVwyBiuYHbA82JtBugc@nongnu.org
X-Gm-Message-State: AB4q+uFG2YrIzDsq9vnD4fgwkAOkOYScGxtBrKTR6mI7btNUQeCPG/Zo
 F4A2RXB7LvpP7Zel3SjybB27V0syzrHpGuTKHUQKF7PC4LKPWGb2SlnxkM6BgpAYyuEbqc1F32J
 JMA/JXdruvvnyWuTbzh34HoMzmiIOKWbZvrN83YgudyPTR+MLqz2KBsTBFQ==
X-Gm-Gg: AZFdTZekKTwr2LxJKTqJDvvt8zIdGk8FcL30FQI50QDf/6yHy82vR+Gp2qbTdA0IriR
 jchiTBlhZx2k8KG4fp1bfso5kWlNiCuo9t2hoFL6SozbV08JT95dNitaJ5fgk43nGkyA/UXgkzr
 vbYrEJbnOA6l+FxOgFBQKPtnM6ML97hNIheVRedOoXe+c/Ja6hIW9/B/znRXfT9bWW1a7M4qIGX
 xuKAS4ivmj8mZKdFtyeScmELt/JdRPkey4QPJDdIgqS2hKA3pgFHKhzODr9qb8/Sf2A+S4/4CoJ
 qEDdtjRPI8TQAup2rXG7KNqdamLvUc2D4JZJ1MbE868zGjEynk9fOqIopd2cte5hf1SBuYLIK/q
 f7dF/cPnQSK/xQsiDP+kemMYW/3oKVzZIa2yLIVP87IO8Z5BcWYFXsnFrOwapgfAogrHrGo4uyQ
 gfKzFY9joebqHZha3E9xgzV+Z/54K9GJCYTOelF9m+0A==
X-Received: by 2002:a05:693c:860a:20b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-389bc354803mr3344728eec.15.1796837739662; 
 Wed, 09 Dec 2026 09:35:39 -0800 (PST)
X-Received: by 2002:a05:693c:860a:20b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-389bc354803mr3344699eec.15.1796837739055; 
 Wed, 09 Dec 2026 09:35:39 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befe690csm9530585eec.28.2026.12.09.09.35.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:35:38 -0800 (PST)
Message-ID: <13f773a5-60c3-464f-b2da-719cbba7cf05@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:35:37 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19916c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=RpNjiQI2AAAA:8 a=rh4QiylKg7jT__c8ck8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 4zEhkVWJt1au4T1_qgeFUNA5o0I_ZnYN
X-Proofpoint-ORIG-GUID: 4zEhkVWJt1au4T1_qgeFUNA5o0I_ZnYN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NiBTYWx0ZWRfX2Yfgp9D7PVQ3
 Qx/5vXX4oud5EqFWjqaPzAMEP1gqdAaDL32nz7YacFdjtxK3R7LEoO+iZixqQVt85q2RFUSQGyS
 +NGubLNNUfHDDzfzP7TM6yJbioJEm8Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NiBTYWx0ZWRfX5EChKQOWjvok
 dp791RIVzApFSCHNCb2ciO9DAWftfB01H8szJOcUz4G49CouvymA2MP5bdgh9yRhHH2rUfIfu21
 wVPxWa3UHsgRc72l60lkjJ7w0VIMjF8bAHe04ziFP/OcVGVwr7aCc7EmwvnKnJpyKvqtBcCShwK
 VhMaOQw8/vADQwBn0912gy4x8gWYpPiK1kT1DIw8hLyacvx3HxmjFLLYjT6EVd40hRTseyUxv2w
 oo68OTALyEv0ntc5kuzWcwrFbLc5oKoH3oYmnt32xIzkykSioXBVDNES6Wxn3bggDPy6bOYZiD7
 rSsMVZPNadtXjKsF74RU1YOpp60jhdjx6GY9vg1CSOZEV70D1e772NCNZPiN+zh2sbaOJNDFwGt
 2q6D+ueR4SAy4ibhUoQ3VLr17ASFqzPLfQZOvrwswqLs5WRq3iDOy8BU8sj3bkcte0BqMdq/DYs
 WtkV+zl0G+srgUJVLEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090066
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On 12/9/2026 4:25 AM, Mark Cave-Ayland wrote:
> On 08/12/2026 22:57, Pierrick Bouvier wrote:
> 
>> This series is the first step to remove address_space_memory and
>> physical_memory_{read,write} from the codebase. Indeed, with
>> heterogeneous,
>> there is no notion of global memory anymore.
>> The long term goal is to get rid of get_system_memory also.
>>
>> The plan will be the following:
>> - create a private address space for each device access global memory.
>> - When device is non user creatable, pass global memory region as a
>> mandatory
>>    property. When device is user creatable, keep a fallback to create
>> the address
>>    space from get_system_memory().
>> - Once all the devices converted, we can add a safeguard in
>> get_system_memory()
>>    as g_assert(!target_heterogeneous). At the moment, it's a "silent"
>> fail, if
>>    global memory is not set, you just get an empty address space.
> 
> FWIW I think that this is moving in the right direction, although I'm
> interested to debate whether each individual device needs its own
> AddressSpace.
>

Thanks for your feedback.

> During some of my previous modelling work, I've been thinking about
> whether a BusState should always have its own AddressSpace which should
> be inherited by each device (DeviceState) that is connected to it. This
> was in the context of PCI and ISA buses on x86 but the same principle
> should apply everywhere.
>

This design can be considered if and only if the device itself has a
pointer on its bus. Anything like "give me the global bus" will bring us
back to the same design issue of having implicit global state.
I'm not sure we have such link existing today.

I didn't tackle yet the PCI thing, but I can already say default SysBus
is exactly the kind of thing we want to remove also for heterogeneous
emulation.

> Where this gets interesting is when IOMMUs get involved: should this be
> handled dynamically via a routing function during DMA memory accesses,
> or should configuring the IOMMU update the corresponding per-device
> AddressSpace directly in DeviceState?
>

This seems subtle and more complex than needed. Anything that mutates
states locally for a specific access seems like a good way to introduce
subtle bugs.
Also, what is the benefit vs letting the device have its own address
space? Are we trying to optimize something specific with this "common
address space" approach?

> I appreciate that this isn't directly relevant to your series, but I
> think you've planted the seed of an idea for improving what we already
> have.
>

I would be happy that we discuss on a case by case how to solve it.
For current series and covered devices, I still think having private
address space (+ memory region properties) is the way to go.

Regards,
Pierrick

>> For inspiration:
>> - https://urldefense.proofpoint.com/v2/url?
>> u=https-3A__lore.kernel.org_qemu-2Ddevel_CAFEAcA8LnnAnTqSw5Mm-5F01KAORn9qVnNsWbouXpJ6X-5FB-3DsZ0hw-40mail.gmail.com_&d=DwIDaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=zol7nrwEVrmjbKJCo1dbFpg-z8rCie2XI0FG_SOAzatjDI0Pjg7U8pFPMgAxjMlf&s=VKfV8r6MZPyT8jdft6NClBtQr_nN0DTl1h_N8PcS0_Y&e=
>>    From Peter Maydell:
>>    ```
>>    If you find the SoC device models you're using hardcode use of
>>    system_memory or address_space_memory you should treat those as
>>    bugs to be fixed.
>>    ```
>> - hw/sd/sdhci.c is an example of a device which already adopted this
>> pattern.
>>
>> Let's start small and cover hw/dma folder as an introduction.
>>
>> Pierrick Bouvier (15):
>>    hw/dma/k230_gsdma: use own AddressSpace for DMA
>>    hw/dma/k230_gsdma: add a mandatory dma link property
>>    hw/dma/pl330: always create an AddressSpace for DMA
>>    hw/dma/xlnx_dpdma: use own AddressSpace for DMA
>>    hw/dma/xlnx_dpdma: add a mandatory dma link property
>>    hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
>>    hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
>>    hw/dma/i8257: use own AddressSpace for DMA
>>    hw/dma/i8257: add a mandatory dma link property
>>    hw/dma/sifive_pdma: use own AddressSpace for DMA
>>    hw/dma/sifive_pdma: add a mandatory dma link property
>>    hw/dma/rc4030: use own AddressSpace as DMA translation target
>>    hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030DMA
>>    hw/dma/rc4030: add a mandatory memory link property
>>    hw/dma/soc_dma: use own AddressSpace for DMA
>>
>>   hw/arm/xilinx_zynq.c              |  2 ++
>>   hw/arm/xlnx-zynqmp.c              |  2 ++
>>   hw/dma/i82374.c                   |  3 ++-
>>   hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
>>   hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
>>   hw/dma/omap_dma.c                 |  9 ++++---
>>   hw/dma/pl330.c                    | 26 ++++++++++---------
>>   hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
>>   hw/dma/sifive_pdma.c              | 34 ++++++++++++++++++++----
>>   hw/dma/soc_dma.c                  | 14 +++++-----
>>   hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
>>   hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
>>   hw/i386/isapc.c                   |  2 +-
>>   hw/isa/lpc_ich9.c                 |  2 +-
>>   hw/isa/piix.c                     |  3 ++-
>>   hw/isa/vt82c686.c                 |  3 ++-
>>   hw/mips/jazz.c                    |  6 ++---
>>   hw/riscv/k230.c                   |  2 ++
>>   hw/riscv/microchip_pfsoc.c        |  2 ++
>>   hw/riscv/sifive_u.c               |  2 ++
>>   include/hw/dma/i8257.h            |  5 +++-
>>   include/hw/dma/k230_gsdma.h       |  2 ++
>>   include/hw/dma/sifive_pdma.h      |  2 ++
>>   include/hw/dma/soc_dma.h          |  4 ++-
>>   include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
>>   include/hw/dma/xlnx_dpdma.h       |  2 ++
>>   include/hw/mips/mips.h            |  5 ++--
>>   27 files changed, 251 insertions(+), 73 deletions(-)
> 
> 
> ATB,
> 
> Mark.
> 


