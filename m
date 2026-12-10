Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB5B606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzEqbrtj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qyu4/9MH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbna5-0000XG-VP; Thu, 10 Dec 2026 18:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbna5-0000X8-6S
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:29:45 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbna3-0001iO-0K
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:29:44 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIMOfo1715443
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 23:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ka+mmrDCInsNPjehTjdgjEMwYIgeiHCbFIoGbdWWWhQ=; b=DzEqbrtjUwqaMtTZ
 VfthlbX2Of1EA77t/3UPB0phzFAI32Y0Xt6gIEXWsZOsxPq/maQYx6v/bB1PT4xB
 Xseo9A/g5+IJoWpshzM1VoY8+lDNSqqerMnFPS+T7s3EFQ9eA8aDvEB7A6rXLCzQ
 Zcp6iR3d6MpN90qqpuBfjqV3MWCC6VLczq+6m1WacJmpDv+L+LEpXn5a3rWVP7UO
 +3LgjX4guAjkNJdfRZ+X+h3tMHzX/XRCHC3wtLScy6L8hXl/xz7qPj2JKFzx1oF3
 fZfFH9ep3fSvwWAyYhT9/gBhmQfGJXafHdpJWN9VXe7JvguYVAWZQbJCZN438y3Z
 OSkAuA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdaqe3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 23:29:41 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso315548eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796945380; x=1797550180; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ka+mmrDCInsNPjehTjdgjEMwYIgeiHCbFIoGbdWWWhQ=;
 b=Qyu4/9MHLnEYuRZiAG+SCxJ8XAQKvzM2FYozZDrjsPYl0Yy2p74TcszBJK1yBWdnp4
 zskYrxY5eY/IJTvQ+XSELZ8AgxUirXPSxRMjbYUo1uigYExJwWtgrnyQ7nlu9wQgT9qM
 KnCLCZZi2u4ErJ5oBD93Yqv/PvGWJkcIi3d+ZA3K/Gxv0oU+nTt08oUWNSNC9TX0Anxa
 Ld67b3OBmWbXGZLR2R0vW6EOHp6u/fV0CupPMgXO9zAYVflue+gi2LAsJZ/RA0UFpCQJ
 Rj7XmnD+BdGayZ2N+23dOVHCWMnM2QKeFDe5lIeh5bKTrWPr9DpBuLrFOz0u9dlA6EnK
 fJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796945380; x=1797550180;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ka+mmrDCInsNPjehTjdgjEMwYIgeiHCbFIoGbdWWWhQ=;
 b=uLFyqMj+qZWGeFE+SIvHqQNi2PqccwfWTXiaGuwYs9sTkmXoWxzRo4AiPuaW/JaCIP
 sLcwS8mYaj+QNkweX9qP8tlDVuP/fsPTn6PcePsqUvDF1HDz313FjSschcsaDMjtDcYo
 zCJWcD90vgbZPhop2kEXEOt3FlMhCPCQrvKgQmbwJmjoNGOwtwRjgPJ/hHrYvaIKUdR5
 waZPHidh4ZAcxYqK1gkWJglVrbWaq1YZ6DyG8HCJ+tacRwQu/bGfRbDcwxjlPD0UdpBS
 VLtfhUOg1+0qPs1oo0D4vQOqeex1qi9dKg297iOs7I/LgXSFLM32IIrJoY72FEj85e4G
 DQhA==
X-Gm-Message-State: AB4q+uHytULpFhGmU0OE0sKdDNJSgGBeMF2pMItEWyVye/sr2kkj9XkX
 Mn+ZzybW9K8CjPnEiG4ylcNpErI47FTN1sfw4L0m3anJ9VuAKW3cWPAyDNcxcOqu6PEelRKm33y
 xMCPCYGdCSccV+CIRUnSYCR/M8l/Vx60ps51CvY+laK5PInhLhFxxUmI0Mg==
X-Gm-Gg: AZFdTZfBp28mtQorZXYYx8SnAiK14cH7hI+gTgDs+9pLQ31EmXrOkQhxIyX9cwXsr92
 Td+ZnvpoeaAu0xzX9ofZI28yKOjTDGKsVhB6NvGpO1M7q7DqZUPL++H0klUJ+wilJYOvqgjNo8L
 UFF2yVngz3ce/7J201nKOGcuEUkEAN8jBdyx61RREugXDxlKJ7YLY2EPFN1sYHyxbKi7bzQ+5zb
 fOQR0XmYHplBnxiO22I5KcYmA8RDMTXj+ZTR8npmOrsvnm8srwISI+3WKbZkOBjqDBN1w9pyvEv
 ct2+UfLysYj7AoU4gXFlSDzor0JEOI9IzZlXenRFm401fIXma+Sn7a7NvWuS0UZ5glL/hu2Tp4/
 PbTvfP6vVpNF0ZBN9t2YWmVq92a1/4s0yHny+3i0aDk+Fx2OVffQPLfYMD+FJg+YsgR6PlXwZ6Y
 J/Fm5f9kYi+FMHtmZhZQte1ChrHh+7RkZXPD/dxQOgKKY=
X-Received: by 2002:a05:7300:7254:b0:387:235e:da0a with SMTP id
 5a478bee46e88-389e3683f3cmr801994eec.22.1796945379956; 
 Thu, 10 Dec 2026 15:29:39 -0800 (PST)
X-Received: by 2002:a05:7300:7254:b0:387:235e:da0a with SMTP id
 5a478bee46e88-389e3683f3cmr801957eec.22.1796945379305; 
 Thu, 10 Dec 2026 15:29:39 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e463ec3fsm1601366eec.6.2026.12.10.15.29.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:29:38 -0800 (PST)
Message-ID: <1ab6f6aa-51ea-4521-af89-60604b3c4714@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:29:37 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
 <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
 <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
 <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
 <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: A5eYpZjx8G8MWEqIuVa6GJrM0MgjSOFH
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b35e5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=64Cc0HZtAAAA:8 a=FDP2TN8Frh61g3vryYkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5MyBTYWx0ZWRfXwIJcA0Olvd7t
 PYwKJXDNexLVcfQpnyG7+j6Uwmot0ex3OoedeIQWrSG9chsj5Uw3q06y3xHQFA2AuJjU4qw7XfQ
 S2fewNpy9Q4DD1N/3H//skzigylSQwY=
X-Proofpoint-ORIG-GUID: A5eYpZjx8G8MWEqIuVa6GJrM0MgjSOFH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5MyBTYWx0ZWRfX3sjy/XGpNWME
 TXiAp0MSGCDocvMB5OCi9v5lvwYVYQgMEzOCE0Q9NJ5uzPQ4bi/XLdMXNdUa7WLMj+lh+jVcfGq
 gz6N0cMHfRF55Nn1/nz//Cm66eSgJ9sovCH5dqTHpgQ8ft1wuoeE+RJpapg2hy/XENmWxcQzHZK
 ZYooDilube4Z0Sk1dLfOTIa6NTaBoE+ucXLi7gMBmTXySYzvDoWT8rpZvVRYleiHBDsZFaU1ACv
 2V9gTOqd8IhUSQK/Hze+BglIMXMk6i8lmG/tAFmL5PdW3KV6LZjiB+WzOLVbjZGxOwQVKB4mRiA
 pJ6bGwOx+fuLQ5EETZWOSbFUqIKOkp06AijAftHwbUse6kS0sKX5IlqUDvQT/5Oa9zLfeTfKzAY
 ptjNNz8653F26rD+H5LHELA660HDPqsOrmV8fBQY+xSG3kkwQGvx5wE3lLKH8juyo7ohSKVZ/PS
 60EB29ik6Yw+UwhgJUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100093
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 1:59 PM, Mark Cave-Ayland wrote:
> On 10/12/2026 21:32, Pierrick Bouvier wrote:
> 
> Hi Pierrick,
> 
>> On 12/10/2026 1:00 PM, Mark Cave-Ayland wrote:
>>> On 10/12/2026 18:25, Peter Maydell wrote:
>>>
>>>> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
>>>> <mark.caveayland@nutanix.com> wrote:
>>>>>
>>>>> On 10/12/2026 10:26, Peter Maydell wrote:
>>>>>> I think that where the bus we're modelling has a concept of "devices
>>>>>> on this bus can issue memory transactions", we should typically
>>>>>> handle
>>>>>> that with bus-specific code. We already do that for PCI (usually
>>>>>> device
>>>>>> use pci_dma_write() and friends, which work by getting the
>>>>>> AddressSpace
>>>>>> for the PCI device using pci_get_address_space(); the AS is set up
>>>>>> appropriately so the devices (ideally at least) see what they ought
>>>>>> to see.)
>>>>>
>>>>> Yes: this was certainly one of the examples I was thinking of.
>>>>>
>>>>>> Where the device we're modelling is just something that can issue
>>>>>> memory transactions and isn't on a particularly well-defined bus,
>>>>>> the best way to model that is for it to have its own AddressSpace
>>>>>> (initialized by passing it a MemoryRegion* that defines what it
>>>>>> can see). This is likely to be the case for anything that today we
>>>>>> model as a SysBus device. I think of this as the outgoing-transaction
>>>>>> equivalent to the "expose some MemoryRegions" interface that these
>>>>>> devices use for their incoming transactions. (The way an SoC or
>>>>>> board model can wire the MRs up is very roughly modelling an
>>>>>> "interconnect".)
>>>>>
>>>>> I'm just about in agreement here, although I'm wondering why does each
>>>>> individual device require its own address space? In the PCI example
>>>>> you
>>>>> mention above, there is a single AddressSpace which is stored in
>>>>> PCIBus
>>>>> which is passed to all the devices.
>>>>
>>>> If every device on a bus has the same view of the world, sure,
>>>> we can do that. But where they don't, we can't. And "sysbus"
>>>> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
>>>> every sysbus device has the same view of the world, so they
>>>> can't share an AddressSpace.
>>>>
>>>>> Can we not use a similar approach and pass the AddressSpace into the
>>>>> device? For a set of SysBus devices they should also effectively share
>>>>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>>>>> QOM-ify AddressSpace" series?).
>>>>
>>>> This isn't how the design is intended to work. You pass in
>>>> MemoryRegions, not AddressSpaces. This is because you don't
>>>> know if the object you're passing the MR to is going to directly
>>>> use it as its target for doing DMA, or if it's just using the MR
>>>> and assembling more things into it and passing it on (like what an
>>>> SoC does). It's only within a device which is an initiator of memory
>>>> transactions that you create an AddressSpace. The AS is effectively
>>>> the API for "I can do outbound memory transactions".
>>>
>>> Thanks for explanation. I feel I must be missing something here as to
>>> how the SoCs are dispatching DMA memory accesses for MMIO devices, and
>>> how this is different to buses such as PCI and ISA. Can you point me
>>> towards an example device?
>>>
>>
>> All the devices that currently use address_space_memory or
>> physical_memory_{read,write}.
>>
>> For instance, the dma controllers:
>>
>> k230_gsdma, pl330, xlnx_dpdma, xlnx-zynq-devcfg, i8257, sifive_pdma,
>> rc4030, omap soc_dma, next-cube, ppc440_uc.
>>
>> In addition, some other devices do direct access too:
>> - network: ftgmac100, npcm7xx_emc, npcm_gmac, imx_fec, ...
>> - usb: ehci-sysbus, ohci-sysbus, xhci-sysbus, ...
>> - storage;: ahci-sysbus, macio IDE, mac_dbdma/macio, sdhci, ...
>>
>> and many others I didn't list here.
>>
>> As Peter said, some devices have a direct access without going through a
>> bus, and the existing API is basically a mix of:
>> - physical_memory_read/write
>> - address_space_*
>> - dma_memory_*
>>
>> The two last are good and can stay as they are, we just need to get rid
>> of the global address_space_memory. Also, we need to replace
>> physical_memory_read/write, with address_space_*.
>>  From what I understand dma_memory_read/write simply add a memory barrier
>> over address_space_read/write.
> 
> I do understand the aim of this series is to completely remove
> address_space_memory and physical_memory_{read,write}, and I also agree
> this is a good thing. The part I was querying above was this part in
> Peter's reply:
> 
>>>> This is because you don't
>>>> know if the object you're passing the MR to is going to directly
>>>> use it as its target for doing DMA, or if it's just using the MR
>>>> and assembling more things into it and passing it on (like what an
>>>> SoC does).
> 
> Specifically the question is what are these SoCs doing which means it
> isn't possible to pass in a (mostly shared) AddressSpace and simply
> dispatch the access via address_space_write() and address_space_read()?
> 
> The suggestion above is that each MMIO-mapped device requires a unique
> AddressSpace due to some dynamic memory region mappings that are being
> implemented somewhere in a SoC. A device on a PCI bus can already manage
> this using various QEMU IOMMU APIs on the shared PCI AddressSpace, so
> I'm curious to understand why the SoC world is different here.
>

1. Address space is not a QOM model, so it can't be passed as a
  property. You have to inherit from a class providing it or get it via
  a function.
2. It holds very specific state:
   - bounce buffer state: for writing to non ram region
     I don't know this very well at the moment.
   - client_list: who to notify once this write is done
3. creating the as is cheap. Underlying flatview is shared between
   address spaces, so you don't gain anything by sharing as.

MemoryRegion represent the mapping, AddressSpace the access, and that's
why the first is shared, but the second should not.

Looking more closely (thanks for pushing me to do it), PCI do *not*
share their address space. You'll find that each pci device has a
distinct bus_master_as (shared in class code, but not for instances).
It's initialized from bus_master_container_region, which is the shared
region. This region is an alias from dma_as->root, which comes from
  AddressSpace *dma_as = pci_device_iommu_address_space(pci_dev);
This returns the memory region given by each iommu through
.get_address_space callback.
I agree that's a bit confusing that we get the shared region through an
address space, but in the end, no address space is shared among PCI devices.

So in the end, each PCI device has its own address space, with
underlying region matching what their iommu wants them to see.

From this, this comforts me that sharing address space is not the right
pattern, no matter which bus you're sitting on. Thus, passing memory
regions as properties and creating private as seems like the way to go.

>>   >> (I vaguely thought we had some provision for "if two ASes are
>>>> both working with the same root MemoryRegion then share some
>>>> of the internals", but can't find it. Maybe it was just a proposal.)
>>>>
>>>>> Another approach I've seen in the i8257 ISA DMA controller
>>>>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA
>>>>> accesses:
>>>>> maybe this would be a better for more dynamic scenarios such as
>>>>> hotplug
>>>>> and IOMMU?
>>>>
>>>> i8257.c seems to do DMA by direct calls to physical_memory_read()
>>>> and physical_memory_write(). This is the kind of "assume every
>>>> device has the same view of the world" that we want to remove.
>>> Oh I definitely wasn't suggesting we want to use this approach
>>> everywhere - the question was whether it makes sense to design a more
>>> formal QOM DMA interface for this purpose.
>>>
>>
>> It could maybe help to follow the code, but I don't see how we could
>> ensure the right thing is used in the right place. All the API we have
>> that are supposed to be "clearer" without cleaning the old ones end up
>> being used wrongly.
>>
>> I didn't audit all the uses of dma_memory_read/write, but I'm pretty
>> sure at least one of them does not really require the barrier it's
>> supposed to add.
>>
>> Also, the logic that a device owns its personal link to physical memory
>> (address space) is a good design IMHO. Moving that out makes things
>> harder to follow.
> 
> ATB,
> 
> Mark.


