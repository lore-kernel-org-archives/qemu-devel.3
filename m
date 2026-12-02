Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B25D606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhKCppig;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwaSQqY8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYp14-0007SI-8O; Wed, 02 Dec 2026 13:25:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYp12-0007RC-5F
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:25:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYp0z-0005vj-P3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:25:15 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2I6JZ03725636
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 18:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6HCWc9d3K0W7hvJHrgTPETdI4D0Dgz2kKg2s8k++Oi4=; b=nhKCppigqDwz0yMu
 4ezwXbpN6V4IUx/xSaTEcF0o/pb4zC1RlX/VUMaeH4JZsvpM1YnlwzfPvBiMPrSG
 sTt2wfZQEQXbPCJn7+WQrUH+qwV8BX/pD+xTsR7lK/zwMu0a2NQPk7PSxadpbrvj
 i0EI7yk9hO0icnYGY00qtU9Uww2CDG9dkRwsbPn86SM+EtuakkDYkET4DMBUs3Rw
 E7e3bXCW8HiKkmDNA3TymxXseLSuuRDCulyd/R9i1NNLERPjXzHIMVkAtskixhvq
 moTZTob2iqR8Jdrc5kQI0G7vHf12iNYL/5ihiNDNoYMEwyf3RwHaXDjtvCM4YgyN
 hyp2gg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt877q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 18:25:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso16040426eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796235911; x=1796840711; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6HCWc9d3K0W7hvJHrgTPETdI4D0Dgz2kKg2s8k++Oi4=;
 b=EwaSQqY85UD98dlMC8C+2vVkarQpA4nVOQ6o8jl1kdlS5T8JMxZnj+06sforJijf2b
 M2imf687IIgNCloJeRxRDKbixhIxlkrOIrYoSZw+Cfv/GiW7I1PcmBaTDMvj38yrGpwa
 Z/BSJVKNMI/XwtMJNtwImAof9tD6Ri/HWA6iG9IKmsvz/gVhZvONMyBiiPcp8v6PR9jg
 oCBbQpTUQx0BgtZjobvSmdiszbDOe8dNveB/Wq4hpQNT1yKCjR4qFa1EXOwRHQhhOvp6
 TMS76WllsalBW/srur7/cKMtZsbxhaWT2pOHRarszM03IPBU2ggR89gEu/JL2ZBzPCsd
 DhAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796235911; x=1796840711;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6HCWc9d3K0W7hvJHrgTPETdI4D0Dgz2kKg2s8k++Oi4=;
 b=iAqfu5QcvP36WU3J/AHqM2IYkWIyiYLd4UYDbyJyincpw7UiupBb/br804QToKI0Ut
 6vUcjy9bdvBlR3giTQl+x4qDJVAeEQgnp/nb/lDPxEWhA0D7te8CIK9B9MhyrkrI/2Sv
 HAHhxE5dyjHBfrY+ubv4CZy0NYz7gpFCwTlbh/OaLi8GnaZk6z+DkArEDCmucUv0M0H8
 qH+yRPJ9yFbhRUrTofbFxO4UB8DruEEqWVEQBt1k/0ePfm1KNgbxAFv8H3XY+DL4Q8qo
 B4yYGOj9HwwfLxS69ZKBoW1+vacvxwDrLt87N3tWVmH0xM1uUwdNWty2xhZV4w3LhdvU
 4MQA==
X-Forwarded-Encrypted: i=1;
 AL+hErGjTIAK4jcU7u0hpzH4GhqjwIbyV2RTh8Qf6RoZgb35Xyn6xSweBrGIYbFbxKDVKT3/G93YduQTBtkU@nongnu.org
X-Gm-Message-State: APuU4Z9B+VAkIWrGCBdXpxRF2WRu2UDtU9BqNPETzKxHlbJ9SG88We6Y
 GAyl3cGDo+4at3h+9VEtB1APhcLOCapIBPmcwesgjJkP0INro6+l+8Llrw4zMoydXgGEbiHLcAT
 17G7U4DUZT78vq04ZI5bHgijUEXqrI9NYLthPtQL1vBvHM8PWzPwS9mDGWg==
X-Gm-Gg: AZFdTZcno0u/7gjF+laEVb9N1NLE3tYyfnKNBh5e1A3+XLmUEdqpV4kb7W6rMCbbRHT
 MF8rlhPxwIQ9DkidvgDO9ZR0v60ecYN3ftfXtVARDwfrc8W+kiZL0wRnA4AqVdeEHbS2UBiIleL
 aNirq+YFziNdLenEe+GiXSs5205p+DcMLQ+n/uZmO8y6ypWBXiyKVLgvZmn4Y+vdnobGttEksxj
 JsDYJRQpp6clNMQ7DYU264RmIJxrcCyBQFDgytDN8EpGpG71yt59kODO5lUphXEymBbbwYNliX/
 refge0ZpDJ0uxoQQc0Vb7YMAUnvN1XanlqmBOd3MkrwfRHCj8kxct4EOtgYYi3iI6OM+PTtgwtP
 wn0oDqleCPcT7NBF7gTLAyh8rXsL17w9GE4iWXB8A08lzpOxxYgNJKMz0LlDHUOL2B1KLhrQuUw
 o0j67WzT57
X-Received: by 2002:a05:7301:db86:b0:384:d59d:199c with SMTP id
 5a478bee46e88-3856c2c3fd0mr36159523eec.1.1796235910859; 
 Wed, 02 Dec 2026 10:25:10 -0800 (PST)
X-Received: by 2002:a05:7301:db86:b0:384:d59d:199c with SMTP id
 5a478bee46e88-3856c2c3fd0mr36159476eec.1.1796235910179; 
 Wed, 02 Dec 2026 10:25:10 -0800 (PST)
Received: from [192.168.68.101] ([187.101.184.216])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aa203267sm81094486eec.0.2026.12.02.10.25.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:25:09 -0800 (PST)
Message-ID: <5113e985-bff9-44a6-bac1-c7ce80f0ce1f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:25:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] exec: Add RISC-V WorldGuard WID field to MemTxAttrs
To: Peter Maydell <peter.maydell@linaro.org>
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Jim Shu <jim.shu@sifive.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Cl=C3=A9ment_Mathieu--Drif?= <clement.mathieu--drif@eviden.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>,
 Frederic Konrad <konrad.frederic@yahoo.fr>, philmd@mailo.com
References: <20260209115846.2276651-1-jim.shu@sifive.com>
 <7be3b4f7-7516-40ab-8a95-b3b4a2aea095@linaro.org>
 <CALw707rbMvg1mf1S_3qiqDWbZ0qjzgx4UJ9pUGmQODKWttKFyQ@mail.gmail.com>
 <08c5f243-5aaa-4fe2-bc71-6a3fd9a1914e@linaro.org>
 <CALw707pP_5a_EeUQLRw51nLCoFo4vKkKPGaVtJJdWEqR8K-u-A@mail.gmail.com>
 <CAFEAcA8V-eNMTF6dmR2AHwSjWj_MWaijgG_inepf62BRLYo8DQ@mail.gmail.com>
 <CALw707pb5iKy-CAnVn-npdP8NRGwaz+yZKGi2ZbjafqNLNJtKw@mail.gmail.com>
 <CALw707ozF4se+s7CUYNHY+f7xHCc5mqMiQQf+GK8eM1WrjN1qg@mail.gmail.com>
 <CAFEAcA-O1OsvisDF9CiFXvKS-2FDG=+mrxU27w+HfyQpRiF1eQ@mail.gmail.com>
 <CALw707rzojpHmatHeP5LJqhEcvd8ZiU=a2+EC23H3nvS=yZf1Q@mail.gmail.com>
 <de3aa31c-ae07-4e6b-adad-630e7e6fd74c@oss.qualcomm.com>
 <87jylr3nv2.fsf@draig.linaro.org>
 <dbfeb597-3959-4d28-a9f8-9f238ee63855@oss.qualcomm.com>
 <CAFEAcA_Kc_Q1F_2TPZqoPs4rT8h8cG024Nrep2FasP6vNqgGzA@mail.gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAFEAcA_Kc_Q1F_2TPZqoPs4rT8h8cG024Nrep2FasP6vNqgGzA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: -LZoYVaLbZQB1LO-tRisbVgYtc3lwOs_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX5Jeir9UW74ke
 XpoMx6MzSJuXAvvjBtMCR8zwH9LKPLuJ2sMa0EmSxdpgax3LPu/7eGWutPUCEWMgBnyNRt4X35F
 30U4LwbmsbS1wz+oW9lpwmXzRPQyyUI=
X-Proofpoint-ORIG-GUID: -LZoYVaLbZQB1LO-tRisbVgYtc3lwOs_
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b106287 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=oV8YuB1CG/W4MzZqpn4HVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=j1uk8jAEPQh3pg6jAvAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX53kuAsupAeVq
 Xu9R7P3CRgt3njz9/Nk/5EWjO01uJrERDHcFuQOLDnH03X/jGDS8o+jdWIJIMMJYJIP1DmLbCny
 bW+LSX0D231QSPVfrnHFvQoNYXQOKu2sMauJPQjtZyzLqQMF0Lm4gtjL4GC60+583FiVSPkCVLi
 rZjfylC46jjnEpysx4OTbdXaHCKX9YhfqcwiOXytShL/W6HQ5HfleS91o47iGsCcoeAB8OuwNWe
 VNNrAXyX6TjbZUEXRZAekiDHN2osXnH6m+w7XF8PMXME/eGnAA1PYmFfKhVhxUlGMu6RLDnQexY
 VqZhkst5pgxr6RBWz2qYF7MArKMR5Twi5S1/fdb8noLpB4gXRMsCBkY8c2fnbbB8iUBN/I85PHO
 6N+sns/JbKal2r1Ff+vc9Fqh9Qr4ACRGbrP8/sI/C3vmNMUt+gMeilJTxf6XCEcLZ3cWNykggnC
 MVLxsPl4/OJB+1nxgqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020072
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 12:46 PM, Peter Maydell wrote:
> On Wed, 2 Dec 2026 at 14:58, Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com> wrote:
>>
>>
>>
>> On 12/2/2026 8:48 AM, Alex Bennée wrote:
>>> Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> writes:
>>>
>>>> Hi everyone,
>>>>
>>>>
>>>> Sorry for arriving 5 months late.  From what I read from these discussions this
>>>> patch has no blockers and all we need is probably a rebase and a resend as soon
>>>> as the next merge window opens.  Is this a fair understanding?
>>>
>>> I think the general idea is ok, did you get a chance to look at my
>>> previous approach that I mentioned up-thread?
>>
>> I did.  Seems like we can use that MemTxRequesterType approach, or something
>> close to it, to handle this WorldGuard requirement. Jim, care to comment?
> 
> No, that doesn't sound right to me. Alex's MemTxRequesterType is for
> disambiguating different uses of the requester_id field (i.e.
> "who is sending this transaction?". The WorldGuard information is more
> like the existing Arm "space" field, it is "what are the rights
> this transaction has (what can it see)?". If you need to expand the
> use of requester_id then we should work on the general lines
> Alex suggests, but my impression from the thread was that you
> don't need that. If you don't need it then we shouldn't block
> the functionality you do need behind reworking something that's
> not really related/required.

I believe you're correct.  The original commit msg says:

"RISC-V WorldGuard [1] will add 5-bit world_id (WID) to the each memory
transaction on the bus. The wgChecker in front of RAM or peripherals
MMIO could do the access control based on the WID. It is similar to ARM
TrustZone NS bit, but the WID is a 5-bit value."


Thus we don't need to necessarily expand the use of requester_id and adding
world_id in MemTxAttrs is enough.  So I guess what we're missing here is a
rebase/resend.

Jim, you also mentioned in the thread:

"I will try to add a field that combines ARM secure/space and RISC-V
World ID bits in the next series."

I am not sure whether this is something you already sent and I missed or this is
an idea for a future follow-up.  Either way I think we should take care of this
patch first.


Thanks,
Daniel





> 
> thanks
> -- PMM


