Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B236606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvhZF1jE;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ch9ODLFZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbll8-0001g0-NT; Thu, 10 Dec 2026 16:33:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbll5-0001fm-O0
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:32:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbll0-0000fZ-T6
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:32:56 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAId7hQ3177824
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 21:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RJlqji11EcVth0fnLIFijlHimaiV5NYB4EFHuKjxsUM=; b=OvhZF1jEdaVKaIyr
 iwiSg3gSwYj8mOo1CsR8dUf0x5WQAsnJjLp7gE5zKUbhM6ypn+uP8LbqoCssF1tW
 AIhMXp+MDh0bGKwHZSyLchOs00pILi3uBeinbZRyhDhOFoXmJyP7uubxnwCcQpw7
 dIIcG3INjQes/DIYFzd0uDY7mTb3IVrv0X6sJzs4VvwKJvhOOZ875oUcGTty3ewk
 xvWv+krk+R9To/ZVMuEpXRBxKzPMZS6+svjkugqO7yK9Yssvd9kP7MD7GXK7DhQn
 MiIakgwqNFIiKjWUqV+5YXMsrzRbQj5gbfra9f8LYv+g2E7dEDmg7ldNC1XSMxIr
 4tQmpQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ks3t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 21:32:52 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso340225c88.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 13:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796938372; x=1797543172; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RJlqji11EcVth0fnLIFijlHimaiV5NYB4EFHuKjxsUM=;
 b=ch9ODLFZ/t/sR0EVbU2tO63arbAOExlk2bCCtp8tViFpVCocFe6k/IHuIaqdknu11l
 lZa7fjMNUgu+c42AlmVoCvx1650KLsFxk/L90sAJMfXXXT3+Qvv5DP0KukqCq6g4K5bl
 HQrHYzzaVPN/LuXW0AwoMZtaI6PuNdwxcf08CzLh7l3s5VHYeHz8PcmDfKN4TUnrcnkz
 HKpdztp/hgCbfLBCd8kLHJTj7k/RnYzryHOcOgXPwuFIsA/ZaLvFESLhXWd6cYA0etX8
 unLvcp2VGz36K3Rdl2zGO0cgNp+bJEu7f26+35SlKXmew4DmQ6rNn2zW43aYJac0hR5I
 08Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796938372; x=1797543172;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJlqji11EcVth0fnLIFijlHimaiV5NYB4EFHuKjxsUM=;
 b=jnovB8vI7ZeEt2bJvBTqNYVL71wbd/uRxciFSHV4/XhuA/Q2FO+ImiLX3aOiab1tDc
 DLaiTjDaknAfRyPNMZD89ZR9kjEYQHRvBbHlgmlzJ3S1/NURGksJDog7PWm/3LiprvbW
 fmdjGPQSYU9VgC3pvFKn5InHHarzPFw34tKe96m3Hpt7K13NPVLkHUU4VKl2R3Q+YnRJ
 HLQmQEtNspBuKJWtxi4rpU52gVC6NICrmV/d3+2/j4XcLcLlNpK+0NTSv1O59JXslJ+p
 YITjj1vOuLLv84Y+wUJej5T84a0J4qOOHZHNKhUp4sd56s109REE9ONtjKxOTJ/2Mhu/
 ERmg==
X-Gm-Message-State: APuU4Z9fZU0/MEfKp+Pos04qXAIOfclCaAKbGu/iYHpPpHa2uhf3Nv33
 q39JonS550AiQHnhoSBrR4CaV9Z4V692sdQxAGkCAlKgGttG0z9eDk1uNMiXAWtqLBfKpKX4Kwf
 4NsYPnt1gybiGc6lMvS7uKJ4BFMm1BkV7pTwLhxygV7WyaVlJFmouRCbXmg==
X-Gm-Gg: AZFdTZd2qrEYOkv1eXY8aYG0l1/2ifLVGE0VcNlFC4mY4BCKK9Ln0g7jExy2NOcYOVx
 z6lIk0JvtMwKCYCe7+7ekCPZ7GdS2Mv3oP+EzlBTXCbvdY0rROfmCPFCK1kP14ujbFIHkn76GDU
 EScK/S5Wa1V8c53i1/IVe6aL9x2DLlimoi0KiYDVThbkr6doXQARwGOgtj7qd/j2+1MuL7gv/Fd
 Hjxax13osp5UuGvAwZxIxnpb7VIwSCZoaMnfgY5utej7LW7ijgs5xDEjMJGUWypTwAZVjeOfCqx
 /bPj0Y5A6x7J75biVDxxj9KXSqR5Rgbisd/NIz0TXLURAGwxyhD3W/KsN3LE1aI/NRJ9gAE8J+G
 cFZc/jX4IOz91y5/feW+I3pv2hnniWPR485oiY51u83sMPnP5XxG5RMUtf2ZasWorJP3iyyTNjp
 e5HGqsAimoiuspwGa1Y2m1l3nLAZ+HNbE7TgcJEibR4YI=
X-Received: by 2002:a05:701b:251c:b0:1b5:87a1:b3f with SMTP id
 a92af1059eb24-1b614dde941mr555181c88.30.1796938371374; 
 Thu, 10 Dec 2026 13:32:51 -0800 (PST)
X-Received: by 2002:a05:701b:251c:b0:1b5:87a1:b3f with SMTP id
 a92af1059eb24-1b614dde941mr555156c88.30.1796938370472; 
 Thu, 10 Dec 2026 13:32:50 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6168d16basm298019c88.10.2026.12.10.13.32.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 13:32:49 -0800 (PST)
Message-ID: <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:32:48 -0800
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
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1b1a84 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=64Cc0HZtAAAA:8 a=7Q2tYSlz26OwSNd-Rm8A:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: XMltDsZEc62vuaJml8DugcHe18nw7TQF
X-Proofpoint-ORIG-GUID: XMltDsZEc62vuaJml8DugcHe18nw7TQF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfX4p+pMEUrFFs1
 rb2C1yTYnJ8HpwL8tYTYnR6RIjF21kIMGAw1ynZ3sG3iQHUq5FQcPH5pAwai5GZ6Sft2+Z21nvN
 IxBeN0Rk9gn2j5vGBotzw/53dp/Gom3xynNXhmfvqrJX8n6l5vfKGXry/4ezKaOXylG723c9gpe
 PEAwRVTt7eZSHYnEMPVYMm/n3Pypj1yE70jaHyoqh+ahmfUB5xQgY1+pcFYgQYCzRK79OUfLTQk
 2rTqy0TrNOagwLbv+nPqRUuMTcM0oHQqjY0xF1yYifmWHtPD3TVKwRHfKQZhseMzualxr91GxgX
 EaW5YEL7aiRtg/mmAegZfqMIOo1n2I3b15ZVXMzAU0nIs4Cncs4t/bUHagbpsP1EBKdZEiKFaFy
 pK5OZv9w6s1x0cl22EShuE9X9Zxr7iEYGulP+1rQ060jJKmvGYWgkroNWRvrbKbVEhtsk1B//wH
 rk+BGbXxO0zNXUHbd9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfXxfh/6P8k1/0Q
 WT2CixQlUjef5uDbY7X8ACBdKLKCLpBQWE8oVJ8rQcm/E9bKqJ6dWuXYgZ/d0bEUZg9MC5aHCfc
 9utY24GxaPcDoA6WmCl9wARXAIxdS8A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100085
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 1:00 PM, Mark Cave-Ayland wrote:
> On 10/12/2026 18:25, Peter Maydell wrote:
> 
>> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
>> <mark.caveayland@nutanix.com> wrote:
>>>
>>> On 10/12/2026 10:26, Peter Maydell wrote:
>>>> I think that where the bus we're modelling has a concept of "devices
>>>> on this bus can issue memory transactions", we should typically handle
>>>> that with bus-specific code. We already do that for PCI (usually device
>>>> use pci_dma_write() and friends, which work by getting the AddressSpace
>>>> for the PCI device using pci_get_address_space(); the AS is set up
>>>> appropriately so the devices (ideally at least) see what they ought
>>>> to see.)
>>>
>>> Yes: this was certainly one of the examples I was thinking of.
>>>
>>>> Where the device we're modelling is just something that can issue
>>>> memory transactions and isn't on a particularly well-defined bus,
>>>> the best way to model that is for it to have its own AddressSpace
>>>> (initialized by passing it a MemoryRegion* that defines what it
>>>> can see). This is likely to be the case for anything that today we
>>>> model as a SysBus device. I think of this as the outgoing-transaction
>>>> equivalent to the "expose some MemoryRegions" interface that these
>>>> devices use for their incoming transactions. (The way an SoC or
>>>> board model can wire the MRs up is very roughly modelling an
>>>> "interconnect".)
>>>
>>> I'm just about in agreement here, although I'm wondering why does each
>>> individual device require its own address space? In the PCI example you
>>> mention above, there is a single AddressSpace which is stored in PCIBus
>>> which is passed to all the devices.
>>
>> If every device on a bus has the same view of the world, sure,
>> we can do that. But where they don't, we can't. And "sysbus"
>> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
>> every sysbus device has the same view of the world, so they
>> can't share an AddressSpace.
>>
>>> Can we not use a similar approach and pass the AddressSpace into the
>>> device? For a set of SysBus devices they should also effectively share
>>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>>> QOM-ify AddressSpace" series?).
>>
>> This isn't how the design is intended to work. You pass in
>> MemoryRegions, not AddressSpaces. This is because you don't
>> know if the object you're passing the MR to is going to directly
>> use it as its target for doing DMA, or if it's just using the MR
>> and assembling more things into it and passing it on (like what an
>> SoC does). It's only within a device which is an initiator of memory
>> transactions that you create an AddressSpace. The AS is effectively
>> the API for "I can do outbound memory transactions".
> 
> Thanks for explanation. I feel I must be missing something here as to
> how the SoCs are dispatching DMA memory accesses for MMIO devices, and
> how this is different to buses such as PCI and ISA. Can you point me
> towards an example device?
>

All the devices that currently use address_space_memory or
physical_memory_{read,write}.

For instance, the dma controllers:

k230_gsdma, pl330, xlnx_dpdma, xlnx-zynq-devcfg, i8257, sifive_pdma,
rc4030, omap soc_dma, next-cube, ppc440_uc.

In addition, some other devices do direct access too:
- network: ftgmac100, npcm7xx_emc, npcm_gmac, imx_fec, ...
- usb: ehci-sysbus, ohci-sysbus, xhci-sysbus, ...
- storage;: ahci-sysbus, macio IDE, mac_dbdma/macio, sdhci, ...

and many others I didn't list here.

As Peter said, some devices have a direct access without going through a
bus, and the existing API is basically a mix of:
- physical_memory_read/write
- address_space_*
- dma_memory_*

The two last are good and can stay as they are, we just need to get rid
of the global address_space_memory. Also, we need to replace
physical_memory_read/write, with address_space_*.
From what I understand dma_memory_read/write simply add a memory barrier
over address_space_read/write.
 >> (I vaguely thought we had some provision for "if two ASes are
>> both working with the same root MemoryRegion then share some
>> of the internals", but can't find it. Maybe it was just a proposal.)
>>
>>> Another approach I've seen in the i8257 ISA DMA controller
>>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses:
>>> maybe this would be a better for more dynamic scenarios such as hotplug
>>> and IOMMU?
>>
>> i8257.c seems to do DMA by direct calls to physical_memory_read()
>> and physical_memory_write(). This is the kind of "assume every
>> device has the same view of the world" that we want to remove.
> Oh I definitely wasn't suggesting we want to use this approach
> everywhere - the question was whether it makes sense to design a more
> formal QOM DMA interface for this purpose.
>

It could maybe help to follow the code, but I don't see how we could
ensure the right thing is used in the right place. All the API we have
that are supposed to be "clearer" without cleaning the old ones end up
being used wrongly.

I didn't audit all the uses of dma_memory_read/write, but I'm pretty
sure at least one of them does not really require the barrier it's
supposed to add.

Also, the logic that a device owns its personal link to physical memory
(address space) is a good design IMHO. Moving that out makes things
harder to follow.

> 
> ATB,
> 
> Mark.
> 

Regards,
Pierrick

