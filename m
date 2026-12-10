Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545CB606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bkv7FUXF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0w43xgK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xblnV-0002CO-7c; Thu, 10 Dec 2026 16:35:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xblnP-0002CF-2P
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:35:23 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xblnL-0003hg-Ns
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:35:21 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIBpWu3177849
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 21:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 peQelNT1hYYH0qNpQ4aFdiFGMvujZnAMPGwkAubNyhc=; b=Bkv7FUXFu8kZQSp4
 sAoTTCCtmJZF+sAwyl3i6DD+UhZ9JFrFue6dmWHU+7SQ/sQpH6EjU2MICBTsAHIP
 0Mu/PsG80RxMZPfOsMEaZbcLu/pXFqBLDYl4AXDtffKnkOnrzQrDTm7HGI7fBfmc
 9F1QxPyiEYp4aG93NpUKnA2HKh+ybnMjfy1CtE2eI2rXCUtd9X0s06385C1Lot1X
 MW/+geXG9xP5yQFAq/nLvuZEa19DYI/5sr6GuA8OffN9YnRWIzf3ejFR5Qw8D61E
 IakSJsjFUXyzXUHg8tqGAIA2f8kce+s4UT4luYMf+XtHx4BlglDwemLOSczvJSRv
 1N7Cgw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ksbj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 21:35:17 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5ffcf15feso226990c88.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796938516; x=1797543316; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=peQelNT1hYYH0qNpQ4aFdiFGMvujZnAMPGwkAubNyhc=;
 b=E0w43xgKBbzHySt7tPYfQ2DeSpNj0hb9bbcaEa8zCJIDDLxWes88DfSwHwUw/SyfLn
 ySpbsDcOoPeUiDk+rd9FNA6IvpCozmS/fWb94TR5gmOz+TZVBlc8m/+tmTHIZ5/eCe4w
 kS3P3bCTpsVmpqxMBwJ9MOM8L7waxnc3MRYmEqhv4vBMTC5HChprweuRLtvm9gM0uvOG
 o4nMSLxR9o2CqTWvd0ZBv6NOArh0B6bx685mUF+Rry47DSlZgOfPzvSYDNIvuA93gide
 eKySrz1l72qkfesgfejObxTnhIKQOb+Rj0pWA1HZhRwzxQAVdbJbOrkoyt/ChlINqNcY
 GqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796938516; x=1797543316;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=peQelNT1hYYH0qNpQ4aFdiFGMvujZnAMPGwkAubNyhc=;
 b=XhhGqCflPE0EuvUbBVvgdg7EAxdnnF7qHnSr069HHtoQq7h2JPPMqhLr/e/Tzi1lhN
 4ONNC9T4gQZm3+lozSKrxqqrE0bjJGXaL+EdAvbygP62hAu2bcwa+GcUxdPZeKkNMbBd
 rkgAO6DPWaXCKbT8KBwN/yObmD9esnMUrM39mKZO7sCDfilEoVXx9K4ky9XL/AZmYFfU
 cnMdqSnXrnirZqAjzjiwF9C/OERGuHoPr4CGHsTwcTs/RkOD+ZLrcVb1kXP+OT1vCd+S
 2SAxmF/yAKrkBgvN9g6UqEGPOTLuoLqUXxv4k9mhDY4RK4+P+nE1BKq8Cl7h3Js2MXZ0
 WYCQ==
X-Gm-Message-State: APuU4Z9Q+qeuplCOoti/xIpkkwwAQHtVGlr03WTA7G+N+/bjxvuytaEC
 Xp9oDMBNUXSIvDE1kpzCub5oirhi31Ki+3LJ9bqMrob7HvEpqdzMsVJteVa19AYeMp0j9JXumTv
 oohwwEghDsNQROrvpfUkhc0w/twwSsWa3N7/tbm9H2/sNm49F+iQtFTlicfvdaiobXA==
X-Gm-Gg: AZFdTZeS4k7uiY9f2pKdF5M/h8tDJqqMCydnjlBN4+curbIZJhfIaMXd5wzOil67IQ2
 0vYQBwkxndzOrtM7xDjXrSCoYCk/8nb3NFlK1+WWPqiYu3eX9wupkzmnWUXgED64m8ecSZ3bnTe
 VkEp55IjOfkLIePQ8Y6cxG3MNZ46QCKVKpCYdhXbxam0ibufK45lRRb2Nam++CqV+rEvsgYxQ4e
 Gv72vuBszRwvXDEx1YZkIHjnNIC8a7QuBn0opAlnm4rMDWLwcpqluOCBkgDU4f4fRzH7peZo9Ve
 nof8g0VXVkadvRgLlNINbUJhBQUCfLnvwXldysK7RSMisufrE3MFGJUItAsJSWCJgbgKwFZxb0C
 5hF/n9f6ksWQozob4tuR7WoS8LU+qwcTDTu7/vLKqc0X2gfv5q3lH3Eh9/Ul0xMPq5/yMh8prVo
 mv1o56qb7uUoiwB2sF7p7KCn3/MSLVLK1al3wV5gORItA=
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr754701c88.17.1796938516286; 
 Thu, 10 Dec 2026 13:35:16 -0800 (PST)
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr754674c88.17.1796938515665; 
 Thu, 10 Dec 2026 13:35:15 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6169e723fsm300281c88.15.2026.12.10.13.35.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 13:35:15 -0800 (PST)
Message-ID: <c0be9b11-cd4c-4a2e-81a5-9529d8c8324f@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:35:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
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
Content-Language: en-US
In-Reply-To: <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1b1b15 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=64Cc0HZtAAAA:8 a=S-kcdZjzsCqEso9pddoA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: 17Ld1GuLT-UgjPqlluQLhX4mPuljHRlt
X-Proofpoint-ORIG-GUID: 17Ld1GuLT-UgjPqlluQLhX4mPuljHRlt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfX1DkEnGaL4trh
 sm0Xr8/boiP5SXwmlLsJjzf2PsQhmSnq6/vGelex2S/lrMP9gUawF3C+eXZfB1pIOUH+4IINt7d
 QA1x2TSH+KzeXJGoEmhsryI+DOJqNsE5JENmXBZnzTvw4kO0u6F79zKX8r09HCNCYduYbMwu1G3
 Ls95K75HF1hmyaKtdtxMGxSrn05mYX9tFPdKaBVyd5dwYjuCW1HsO8aLBhNL2bOhysBdmQ7iyHu
 57hfwIncysEY4OCGwbW9Pvm9Ay+GUOO6mD38a5R9Dxanx3jwqLsEiT7hSeOYx6Woh9GwdL1Q0iD
 82yixL+foxrBF29bM56GtgE1EaJFd/mCbw0nixWMYUesA+KNJYoTLidaMw4LevL5+dCdLI+vIO2
 8uMQF8VNWSvCsOmHoRwtmmNz5ZjFmcOCOdk8UYEOrnWqORcHfm3HAmpQYFIcrFmbn5HfFHNZgnN
 qSv6VC0k3Hy+aJv9ZGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfXxpyj+tn7DhZv
 /nKFnR1Mx2Xx/tb3kQ/Ewa6pBBOlxbmNnzgmihBxV/lKTjwE+SXynsE/xgHY3aKe8E4fQp3XMDq
 YhcseAKPL+BQYLlJVnXJe0Ml3MVkK7A=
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 1:32 PM, Pierrick Bouvier wrote:
> On 12/10/2026 1:00 PM, Mark Cave-Ayland wrote:
>> On 10/12/2026 18:25, Peter Maydell wrote:
>>
>>> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
>>> <mark.caveayland@nutanix.com> wrote:
>>>>
>>>> On 10/12/2026 10:26, Peter Maydell wrote:
>>>>> I think that where the bus we're modelling has a concept of "devices
>>>>> on this bus can issue memory transactions", we should typically handle
>>>>> that with bus-specific code. We already do that for PCI (usually device
>>>>> use pci_dma_write() and friends, which work by getting the AddressSpace
>>>>> for the PCI device using pci_get_address_space(); the AS is set up
>>>>> appropriately so the devices (ideally at least) see what they ought
>>>>> to see.)
>>>>
>>>> Yes: this was certainly one of the examples I was thinking of.
>>>>
>>>>> Where the device we're modelling is just something that can issue
>>>>> memory transactions and isn't on a particularly well-defined bus,
>>>>> the best way to model that is for it to have its own AddressSpace
>>>>> (initialized by passing it a MemoryRegion* that defines what it
>>>>> can see). This is likely to be the case for anything that today we
>>>>> model as a SysBus device. I think of this as the outgoing-transaction
>>>>> equivalent to the "expose some MemoryRegions" interface that these
>>>>> devices use for their incoming transactions. (The way an SoC or
>>>>> board model can wire the MRs up is very roughly modelling an
>>>>> "interconnect".)
>>>>
>>>> I'm just about in agreement here, although I'm wondering why does each
>>>> individual device require its own address space? In the PCI example you
>>>> mention above, there is a single AddressSpace which is stored in PCIBus
>>>> which is passed to all the devices.
>>>
>>> If every device on a bus has the same view of the world, sure,
>>> we can do that. But where they don't, we can't. And "sysbus"
>>> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
>>> every sysbus device has the same view of the world, so they
>>> can't share an AddressSpace.
>>>
>>>> Can we not use a similar approach and pass the AddressSpace into the
>>>> device? For a set of SysBus devices they should also effectively share
>>>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>>>> QOM-ify AddressSpace" series?).
>>>
>>> This isn't how the design is intended to work. You pass in
>>> MemoryRegions, not AddressSpaces. This is because you don't
>>> know if the object you're passing the MR to is going to directly
>>> use it as its target for doing DMA, or if it's just using the MR
>>> and assembling more things into it and passing it on (like what an
>>> SoC does). It's only within a device which is an initiator of memory
>>> transactions that you create an AddressSpace. The AS is effectively
>>> the API for "I can do outbound memory transactions".
>>
>> Thanks for explanation. I feel I must be missing something here as to
>> how the SoCs are dispatching DMA memory accesses for MMIO devices, and
>> how this is different to buses such as PCI and ISA. Can you point me
>> towards an example device?
>>
> 
> All the devices that currently use address_space_memory or
> physical_memory_{read,write}.
> 
> For instance, the dma controllers:
> 
> k230_gsdma, pl330, xlnx_dpdma, xlnx-zynq-devcfg, i8257, sifive_pdma,
> rc4030, omap soc_dma, next-cube, ppc440_uc.
> 
> In addition, some other devices do direct access too:
> - network: ftgmac100, npcm7xx_emc, npcm_gmac, imx_fec, ...
> - usb: ehci-sysbus, ohci-sysbus, xhci-sysbus, ...
> - storage;: ahci-sysbus, macio IDE, mac_dbdma/macio, sdhci, ...
> 
> and many others I didn't list here.
> 
> As Peter said, some devices have a direct access without going through a
> bus, and the existing API is basically a mix of:
> - physical_memory_read/write
> - address_space_*
> - dma_memory_*
> 
> The two last are good and can stay as they are, we just need to get rid
> of the global address_space_memory. Also, we need to replace
> physical_memory_read/write, with address_space_*.
> From what I understand dma_memory_read/write simply add a memory barrier
> over address_space_read/write.
>  >> (I vaguely thought we had some provision for "if two ASes are
>>> both working with the same root MemoryRegion then share some
>>> of the internals", but can't find it. Maybe it was just a proposal.)
>>>
>>>> Another approach I've seen in the i8257 ISA DMA controller
>>>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses:
>>>> maybe this would be a better for more dynamic scenarios such as hotplug
>>>> and IOMMU?
>>>
>>> i8257.c seems to do DMA by direct calls to physical_memory_read()
>>> and physical_memory_write(). This is the kind of "assume every
>>> device has the same view of the world" that we want to remove.
>> Oh I definitely wasn't suggesting we want to use this approach
>> everywhere - the question was whether it makes sense to design a more
>> formal QOM DMA interface for this purpose.
>>
> 
> It could maybe help to follow the code, but I don't see how we could
> ensure the right thing is used in the right place. All the API we have
> that are supposed to be "clearer" without cleaning the old ones end up
> being used wrongly.
> 
> I didn't audit all the uses of dma_memory_read/write, but I'm pretty
> sure at least one of them does not really require the barrier it's
> supposed to add.
>

That's a concrete example of dma_memory_read/write not being used for a
DMA transfer.

https://gitlab.com/qemu-project/qemu/-/blob/master/hw/core/generic-loader.c?ref_type=heads#L74

> Also, the logic that a device owns its personal link to physical memory
> (address space) is a good design IMHO. Moving that out makes things
> harder to follow.
> 
>>
>> ATB,
>>
>> Mark.
>>
> 
> Regards,
> Pierrick


