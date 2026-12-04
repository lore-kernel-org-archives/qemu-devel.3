Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A02E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ELcBxZos;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdupwwOg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZS65-0007ac-1s; Fri, 04 Dec 2026 07:09:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZS5r-0007Zn-Uw
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:08:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZS5p-0002jf-LQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:08:51 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIrTm2325427
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 12:08:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 540QZiCwRc/uxFzNm0/lizDB+kHBkqmy0IM1j2iNhcY=; b=ELcBxZos0m/SoMTk
 3UVDQqidnx3hf/qjSXHWKLJmJlhaUH8TTvFAZkOoRd/H23SJd7MmXpWpgRWbx8vx
 6+RnFRkMXno7NipNuBFm8cqYkkRO/lqjWNgcow4zQChBlHJsrdYt1eKjPFMUog6j
 uztYBlJ4QmD8IVv3kT25y0en8gnIXs5zYaImbOsFEYUyhK+JoHFSC5vAQGHNwYyR
 +8yl1GE3YGmjOD2Az2U6A6x8OtAD0ztTyEPQWeV+GlY+wHwZ1Fh2RXmKXu6b/9Id
 Kw/F+WSucBDI6A3KJYIThfGDYKzdfwhQ/6QCUgJpFaF6mG3zetVKjsxfdGKjhkLc
 I+GuCQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh7p2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:08:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7b206156cc6so584288137.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796386127; x=1796990927; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=540QZiCwRc/uxFzNm0/lizDB+kHBkqmy0IM1j2iNhcY=;
 b=gdupwwOgyc1FmYgurk9q39zEuscnBF8aL+2/qIA1AXyew0gwbRub78A0x4nSkJE69A
 QM/X9zfyVnh7FXMCRbG41cnVfuWBkWWzH5cTXPZUNVpI6BtatFQE7nFs4aLkJsZJMmYZ
 JyLBupcdnqbbGHMlbJIIGylu7iIe96siK4e15MjgNt3Qmi6de04teNki7haO7F/XToW7
 fmGtRaq26eh4iqRYUHKHJq7OniaL0VRgHNB3kBP9I0YPTrFhyHKS2iotpyp2pHndj7v8
 WK2yqSPXJ0p/zvHfybxEgNEb9Az+B7MTa9H8jdz0mDLEGgmAC4AmpWCp7NN0ep82PXjk
 4y0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796386127; x=1796990927;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=540QZiCwRc/uxFzNm0/lizDB+kHBkqmy0IM1j2iNhcY=;
 b=0/6FLR88DGXEXDbfMTlMNytokU102qPuUKrPz6YcYZUNuxj5PrGXB/0TueKI7KhVX6
 pslwkApdgZBDz4xlio8yitNoOQG3REc0r6SmpGea7VSq7z7lVB3zYTjiooBi5ZuKiPqA
 JkLtqZ5/k94A1Crj4cpdzBOScUuBAGm3b3E6wj7YYuJ8PUmgpJ35wSqEBGhaKm9KM2MO
 qEfvTahE9iXQHxjIX3A4Wk5rbinJaHWu2MFvlKuzPIVYU11hiEkcNupxQ0lcrU0oo1Hl
 9BqNBLVIcqBVWozO5319zp07qiYRsy4KVQt5kHM7yI3jsz0gH/iv2cQMb0KH8Q+danpK
 Gf0w==
X-Gm-Message-State: APuU4Z9LB9JsBRr/R2E7KO+VyK48MjeG1MkV+t/9aY/In6ntsdv/lMxF
 B1exi0KP5XST1DrgOH/v+UbQS/nQRjNYmp4gCSwto4OWYt0fWfpF0cKV7kAYaKDgSWtyDOif6yc
 x16IGAAcOSlQFCHDchwjH9RalS0BOLO/eVtR9AtZE+M4QJv4TXATEGeEC9Q==
X-Gm-Gg: AZFdTZfW7HjswEZv+XJ0NgqK//pQSIZphxodfWKeImMIcAUA6MqL8F0xBrbDupueX5l
 HiohGqyTbIqng554Jkj5EBwhLXGSBYmzB1WvJPKjhwlr4OUS5hD+vTEXh0DMU5Pn2CLu6YAT8jR
 XQYZFKUWkpCJrHaA0oZnWZPL7/XHoJjxpj5yz/3qyIKP9HXd71qC5ZauwGnlqdehVOD4uxmgXVn
 qtY1x7UdeXVVQAz+KABHqIo5qG/qFngcWiTfECFjpiA/INIK+EDF5rw/GLWGqztq0qZCTDM0Nja
 uChGVxtAskofI3S6gfKmkBP3rA32JqJIBlMP+tjnB8LfJ7E6+VfaGi3/aj5AuFbzzp5lB6XiAz3
 bS6ukkpCNAXA6MmNztWh8rSTnJFmHz5tukZrbcH70CPmAPVnB/fRNsDcYnU40TYyykOLNy3c5C2
 1tMOvyL7h38iLTKeWfng==
X-Received: by 2002:a05:6102:38ce:b0:7cc:56a:58e5 with SMTP id
 ada2fe7eead31-7daec9554bdmr1362734137.37.1796386126952; 
 Fri, 04 Dec 2026 04:08:46 -0800 (PST)
X-Received: by 2002:a05:6102:38ce:b0:7cc:56a:58e5 with SMTP id
 ada2fe7eead31-7daec9554bdmr1362708137.37.1796386126439; 
 Fri, 04 Dec 2026 04:08:46 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e021sm4731540f8f.50.2026.12.04.04.08.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 04:08:45 -0800 (PST)
Message-ID: <f14814c6-aa9e-46eb-b2a8-4028fa87f16b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 13:08:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
Content-Language: en-US
To: Alejandro Lucero <aleszlucero@gmail.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>,
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
 <axKllCZsUBNNq7Sm@redhat.com>
 <CAHDi9tosT_r8LT9zk6YLtn50-HJ4R_Ji42aQtnyFxkdYccfEGA@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAHDi9tosT_r8LT9zk6YLtn50-HJ4R_Ji42aQtnyFxkdYccfEGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: QziQ1RqLex_7TWjNsjnu7S4tFU0uGGMx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX4taXGgd9SBdc
 fw/gabJctF5jvTSpx2JXwaMUQCCNm3U/SYeLJ2IGvz435uMnyK1r3OkU+npQbplt63vZxFmJWue
 gAAzZzNtSM8HINy+yVu/jYWlstEgdP8=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12ad4f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=E2OFlpCjAAAA:8 a=vqL-DJG3AAAA:8 a=SqMvC5kiAAAA:8 a=J7Vs0gARAAAA:8
 a=iXcLlBOuAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=02SmZG029o64cy9XHl0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
 a=l0t8tTNIJzRGstKQVvrs:22 a=N5whb6oI2XAsh5LpMrx1:22 a=_o8VnCo6Hb5Oqlm6Mk7M:22
 a=GK7RtA2AnwkbbjW1WRsD:22 a=U82d2PgYpd_3u6iqMSvn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXyGzeMh4q6TyT
 eqXcSmSf8lyXVe0BdUqxnJhu365mMBoO4ivun6nRe1SktOunsOg/U5xQp+89XEzfnE4Zqtj2zox
 3yKzPzZmFypTgg11YugB2REPgt1EGS6vcBxELDvqgPexX3hkTWgWNbacxCZ2XOOJEuxdmopmkCr
 qMYDoki9v9osVJ0HWNXN9EaAYB/WP+XdpCZZ0H5G/BsKBeDv2cKDf8gsKmshNo2XuyL65KAKhae
 YFqH6jaMy4HM5C9f7lh7AZmAfZUn/iuGubJCT04gjIdLy8swqRgT02J1xCkMUBa63X7isfMW0+V
 KsPMXxFt8Az8/09RT5LUOeMhJ5tf3BgXmDgxLrOy7WCdemEkiOEKfmB8SfbWbwGI0Lr/6no8R2D
 hbQ57A18/DkzU7VOXdya7L7CHMz7dpIf5VZQhxKyamDApbKsUF7N9KwOcxjyvv7Jij1gpfeeqPh
 8BN0dUz7VHg9ZOebE4g==
X-Proofpoint-GUID: QziQ1RqLex_7TWjNsjnu7S4tFU0uGGMx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alejandro,

On 4/12/26 12:59, Alejandro Lucero wrote:
> Hi Daniel,
> 
> Thank you for the review and feedback.
> 
> I apologize for sending such a large volume of patches in a short window
> without coordinating on the list before. I will hold off on sending the
> remaining tail of dependent patches until the current patches are
> processed. I understand if maintainers need time or prefer to leave
> these for later. Whenever reviews come in, I will be around and happy to
> follow up, address feedback, or resend as needed.
> 
> About how the patches were created: I did not use an unsupervised LLM
> agent to generate or push commits. I used Python scripts and LLM
> assistance to help analyze the tree and draft the boilerplate changes,
> while inspecting each file individually to verify its QOM hierarchy,
> parent reset behavior, internal reset call sites, and the phase
> semantics (such as IOMMU exit phases, parent phase chaining, and soft
> reset paths). Every patch was also built locally and verified with
> scripts/checkpatch.pl before sending.

Can you share the work on a single git branch? That would be simpler
for maintainers than applying all the distinct (well separated) series.

> 
> Thank you again for your time. Going forward, I will pace submissions
> more slowly and discuss any cleanups on the list first.
> 
> Best regards,
> Alejandro
> 
> El vie, 4 dic 2026 a la(s) 5:35 a.m., Daniel P. Berrangé
> (berrange@redhat.com) escribió:
>>
>> I now count on the order of 460 patches sent in the space of a week,
>> which of course matches the number of deviecs not using Resettable
>> yet. None the less this is a huge volume to drop on the QEMU in such
>> a timeframe.
>>
>> Please be aware that the most limited resource we have in the QEMU
>> project is maintainer review time, and this cleanup is going to
>> have a notable impact on that.
>>
>> If you're going to do such *giant* cleanups in a project, please
>> communicate the intent before sending patches, to understand if
>> the benefits of a cleanup are going to outweigh the review costs
>> from the POV of maintainers.
>>
>> Finally, can you confirm *how* you have created these patches ?
>>
>> Did you do the conversions manually yourself, or use an automated
>> tool like coccocinelle to do an automated deterministic conversion,
>> or use an LLM agent to do a automated non-deterministic conversion ?
>> Knowing the approach taken influences the level of attention that
>> reviewers will need to put into the patches.
>>
>> On Fri, Dec 04, 2026 at 05:43:23AM +0000, Oscar Alejandro Sánchez Lucero wrote:
>>> Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices in
>>> hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
>>> three-phase Resettable interface by implementing the hold phase.
>>>
>>> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>>> ---
>>> Oscar Alejandro Sánchez Lucero (6):
>>>        hw/misc/xlnx-versal-cfu: Convert to Resettable interface
>>>        hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
>>>        hw/misc/iommu-testdev: Convert to Resettable interface
>>>        hw/misc/ivshmem-pci: Convert to Resettable interface
>>>        hw/misc/led: Convert to Resettable interface
>>>        hw/misc/pci-testdev: Convert to Resettable interface
>>>
>>>   hw/misc/iommu-testdev.c   | 7 ++++---
>>>   hw/misc/ivshmem-pci.c     | 7 ++++---
>>>   hw/misc/led.c             | 7 ++++---
>>>   hw/misc/pci-testdev.c     | 7 ++++---
>>>   hw/misc/xlnx-versal-cfu.c | 7 ++++---
>>>   hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
>>>   6 files changed, 24 insertions(+), 18 deletions(-)
>>> ---
>>> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
>>> change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208
>>>
>>> Best regards,
>>> --
>>> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>>>
>>>
>>>
>>
>> With regards,
>> Daniel
>> --
>> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
>> |: https://libvirt.org          ~~          https://entangle-photo.org :|
>> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|
>>
> 


