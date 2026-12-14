Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0128C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IiwIB9CY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTssYpAJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6Fz-0003PM-SR; Mon, 14 Dec 2026 08:38:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd6Fx-0003OY-KV
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 08:38:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd6Ft-0006rb-RR
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 08:38:21 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHGM81587276
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:38:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hOQ0vv/TqAxjJ4PRsaqJYhXoD6E2MbR8W+QHP7eCDbc=; b=IiwIB9CYiMtqWQFt
 o1mH6Z/NqKq+0PNA5VqQ/qzNZKoCDCstS3pCxQDOo2CC8PhCUFKEPHn5cgHWo932
 EZ6T9jHRuUegZH7SF/dkda+iG4gIbh7IIrvPDfI+6ZLziNvB1pPNo0WwmzqYSIkk
 IlFM2Qx/ruStSNqPW6uV+lU8Kw8XW7o4pzq0Y749jTmWFJYKrUcN1zBs15Vkz1Gl
 GfZhQ60DH2dL+4AYEPbfv0D70S/S6F4dIB1k3l4QBTy78C7Ydb7tONZCMaiQ4A/q
 4iSVfIi1C8j2jWYHSImxhyHKl5HytcxsOPEcAX3SnOi2nL2OiA18HfIKvdVcr90e
 oZuB/w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988rke-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:38:15 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d2cba05824so2869272137.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 05:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797255494; x=1797860294; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hOQ0vv/TqAxjJ4PRsaqJYhXoD6E2MbR8W+QHP7eCDbc=;
 b=VTssYpAJICLflxePFmRqjjOmhfEnnEjg3wEir8bLip9XJsd2cweIHgxXEMIyMK0Q7x
 Zrf/nP00Jg924WW/zLKw3a1V3mfta1sdoKe83tToS6MOQwDPtN6sn3uc4yK0WL+LCMM5
 1XByJqs84Y473UgLCLjiQVZoURa80XD6lBFvzo1dvyvW3Q0yjW/g8E8LZO+M9mV+ik2z
 oWPABu19l3RbFch9udxQZ2sEXOIqLiBeI9gsLXwVO/TXuGj/smb9FgVtGMo80Dz1gnHE
 tHCiH+hZsFKo7LEQ3GPiLacsdpbkLOET8N5iHakGiEynllVEKydIvx7Kg22YQDbPVA5Y
 ePgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255494; x=1797860294;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hOQ0vv/TqAxjJ4PRsaqJYhXoD6E2MbR8W+QHP7eCDbc=;
 b=Cg2mbiXKph4LeVRpHnfySUCNT5NMYONSL/10JWh9WSlUDp0VAHwKoVxTQbYaTHw2MQ
 G8bEU84bU4t7liNCh4Gtdfo4Dx8mUHNq5XNI9073r66tQ0T9sZdEn0TK0c73wX16yTkw
 yBWLp2xgjP8U0KV7TYLR+CP3AtMGdqn3MSuCpKwsgvsr4uqbNKffvjFsbuhgbBADx+3p
 lTgk06+WCqByvRJz8KU7f5ltG5tCoXJa3/KesanDmg4laWYD+nLSNAvi5MkQjXyg65Jo
 /PH7Fd/Pn1SDhzGF3ZFXFqpwnSKBtwGYoZPrvxAD6u0UEL7ki3wkJLEvVfSe8SD5omd9
 JdfQ==
X-Gm-Message-State: AB4q+uHri3g266xkhWFZxUl2lO1z6gzeI407IAY7lASXmESAItKg6hQI
 L7YVRA9zijWBVMFt1qNiurhcw9UG1j+ZmYFZpO3OeDAPDLkRWAUVmAp7h/UGUFmMZmDbHgotKME
 8Og00sSJzmOHX27z+Lu9uSIc0rvdVA62Vw/uCz8JrJjdE+/iz5FRyhJYM0A==
X-Gm-Gg: AZFdTZfSsFUWPAuz1tF2NA8On9sYcZ4vZ5CJ5v6gzIpW1F4XcoaTcrR2qDplDMu+itW
 lnRjWiuPd0EVohPjAJb/la+1F0RhOXCMQxovhRWdtQW2uEqQXuItVzAYM8PGBRkH4TTDxQP7vtC
 dSqfiik27DTCMY1apilYP60GOCoFlA47vohcPFc9z1tQdSNuPb8J2yCX3Z2oM4OOAB20N9eqQ0t
 auEcruXumkvA7GBhvi809OHxJDSn0H5YebCEWq+XtYUCTJlXh7IpuYGZamWQbTF6ZFRQdTQ4KuU
 tjhyP+Las5O7PyAdxIiBy6M1eCQXzjCS8h9OJnxx2RTMrOHRMbdLQIwAKfBTAYiQNSeWU3Ady7H
 AXbEotkZCl9bSvHWmhQOdg4dtH1+m8kFW8sJ5ODSPhheaMbfYHh7ZGW5FFwGyeW2+efzWhIAFOD
 eaLMHtB6EUQty/1cPVjA==
X-Received: by 2002:a05:6102:358d:b0:7db:19e5:c9fb with SMTP id
 ada2fe7eead31-7db8e14ac76mr3489451137.17.1797255494294; 
 Mon, 14 Dec 2026 05:38:14 -0800 (PST)
X-Received: by 2002:a05:6102:358d:b0:7db:19e5:c9fb with SMTP id
 ada2fe7eead31-7db8e14ac76mr3489430137.17.1797255493771; 
 Mon, 14 Dec 2026 05:38:13 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c20941asm10283606f8f.12.2026.12.14.05.38.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:38:13 -0800 (PST)
Message-ID: <6a4fb8a4-3264-45e0-ad46-876b4c94ea1f@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:38:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
Content-Language: en-US
To: BALATON Zoltan <balaton@eik.bme.hu>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
 <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
 <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
 <33afe20f-794c-4d04-98c2-cf28a9808d1f@oss.qualcomm.com>
 <CAFEAcA_OUBx7qQqOm5biBN=KwGzoeiNBO5STLh22ztfdPtb6ZA@mail.gmail.com>
 <9ad71907-7f8e-1696-d9c2-02233b84f463@eik.bme.hu>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <9ad71907-7f8e-1696-d9c2-02233b84f463@eik.bme.hu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ff147 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=EYtjImIfvBSH5mCr-nwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: vz45tI3FLbPbbleVcSLFDpBfn0HxGZYK
X-Proofpoint-ORIG-GUID: vz45tI3FLbPbbleVcSLFDpBfn0HxGZYK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX8gAm1UqYZbfN
 HDnshk7XqpCivrxWeoXAByN+u5TjnIwX730k5BH197J3y2VSQm3zkf8x+ZVvQyKb48Vuh36TmvW
 jBhV8qpu05dFg/xmgu2t/Gtag0j03dr2rg7xWwN5L2ZBTDGizi4onKWkluH3IdQJtLKJjRVitWd
 dAaT55oObTKypLqCT/U3mlH7XtJcIjrUVfYnufQ5fhQ1Q+DboKxMUqqk5ygsaAfJZXt/E/HR1ry
 3OIFvjHOm1K4Cmyr8K59gZW8C9z0z9Of8jOcw7SCyB6YVfJQ68fa+LRsn1TJfLVKqYgTWmG6PBf
 Q98lLv9BWBsd/EFk6ZmH19TfFAqPsl66C5afbqnip9qwUoLKM3VXxh4YTkIlhMFipc1hY+l1AH0
 qCuD4FqnQr4DDKTXsHwkgBRa2GKNgS3Thrb4QHcEZafpuzI7ZOLfPbW8WuOwvn5teYlWmGm1VeO
 58Z5XmHWB6/RRmmruIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXx5cgiHVvHSKV
 8wllivvqaLlP9IuaT9WONj9dzviEzEQO3f0bV29AbQ86UG0mI8i/XcjvEvAfiVk5tFO3e7u5J55
 LfPI6LNs2ErOt9g8BjoHNxvmrTcwxx4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 14/12/26 14:12, BALATON Zoltan wrote:
> On Mon, 14 Dec 2026, Peter Maydell wrote:
>> On Mon, 14 Dec 2026 at 12:00, Philippe Mathieu-Daudé
>> <philmd@oss.qualcomm.com> wrote:
>>>
>>> On 14/12/26 12:49, Philippe Mathieu-DaudÃ© wrote:
>>>> On 14/12/26 12:08, Peter Maydell wrote:
>>>>> On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daudé
>>>>> <philmd@oss.qualcomm.com> wrote:
>>>>>>
>>>>>> The AGP and internal host bridges pass their pci_mmio and pci_io
>>>>>> regions to pci_register_root_bus() without initialising them, so
>>>>>> mapping anything on either bus (PCI bridge, device BAR) crashes.
>>>>>> Initialise them as the main host does.
>>>>>>
>>>>>>    $ qemu-system-ppc -M mac99 \
>>>>>>      -nodefaults -display none -S -monitor none \
>>>>>>      -device pci-bridge,chassis_nr=1,bus=pci.1
>>>>>>    Segmentation fault: 11
>>>>>
>>>>> Does this mean PCI has been completely broken on this machine type
>>>>> for years, or do simple uses of PCI devices work by luck?
>>>>
>>>> Board devices and -devices work when using the main bus (no 'bus='),
>>>> the problem is when specifying AGP or internal bus, IIUC it has always
>>>> be broken (since v3.0.0).
>>>>
>>>> Reading further, my patch only prevents the SEGV but the devices remain
>>>> unusable as the CPU can not reach the BARs.
>>>
>>> OpenBIOS only uses the config registers at 0xf2800000 (the main bus)
>>> and never probes pci.0 / pci.1, so I'd classify this bugfix as a QEMU\
>>> CLI one, not trying to implement something nobody will ever use.
>>>
>>> We could report GUEST_UNIMP in by replacing the I/O config space
>>> handler (pci_host_data_le_ops), checking for AGP/internal bus and
>>> warn otherwise call pci_host_data_le_ops.write.
>>
>> If the buses on the real hardware aren't something you can
>> plug devices into (I guess "internal bus" at least suggests
>> maybe that's true), are they candidates for using qbus_mark_full()
>> to ensure the user doesn't try to plug something into them ?
> 
> On real machine AFAIK the internal PCI bus has the on-board ethernet or 
> some other built-in devices, the AGP bus is the AGP port where usually a 
> display board is connected and the main PCI is the PCI slots on the 
> motherboard (behind a PCI bridge from the internal bus if I remember 
> correctly). QEMU only emulates the main PCI bus without the bridge (it 
> used to have the bridge but the device model was incomplete and 
> dropped). As it is emulated today works with OpenBIOS but not with the 
> original board firmware because of the missing bridge and different 
> numbering of buses. I think people already fixed that using LLMs 
> recently so probably there are working implementations somewhere off- 
> tree in a fork already but I haven't followed those efforts. Marking the 
> not emulated buses full likely would fix the segfault and may be the 
> simplest fix for now.

I assigned GitLab issue 5178 so those more familiar with this device
can work on a fix:
https://gitlab.com/qemu-project/qemu/-/work_items/5178

I'll keep this patch locally until it is fixed because otherwise I'm
getting qtest failure in a distinct branch.

Thanks for the feedbacks,

Phil.

