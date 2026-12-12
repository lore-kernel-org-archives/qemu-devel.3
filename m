Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B69606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R/g5nUyo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCpBUKQ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcQrQ-0007ir-Tu; Sat, 12 Dec 2026 12:26:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQrP-0007ii-97
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:26:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQrN-0007YV-8M
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:26:15 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC596S72109946
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hC+Mbyr9FNlb6ZgErUxag/rccAVvzbsoR/RQ6vIpd6c=; b=R/g5nUyodk1MdK7U
 GCWBrv3Qwygd0ZTcYK5hDvYfpj3Q9AAz5TusK46h8ofF2qPuvhYrRFrMgjoxnJQf
 Jg1kKmqlAIlJp3TnNlMWbd4R44NDZWZw49/Pm+1g0f4aeic7om68eIvTBzLuELX3
 vgVULSGgU2jH/YW3yJL9YFwV/PLPpU5WPQPWJD2XgqeXIY+LZqzEAbcPWyKkdP1K
 UZijlDbt6U2+1Hpt4RCmk3RBqiiWVKsQGKnzGvYf33sapfC4CQTzFCnaRFh3UICU
 PbA+kLE34xnjImiI4yuA662cY+NFA7f8oZS/3mp17xZXsM6VMsc0Be4nT2cj7Ifg
 alLK1w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj314sk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:26:09 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d65ae19133so1364731137.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 09:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096368; x=1797701168; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hC+Mbyr9FNlb6ZgErUxag/rccAVvzbsoR/RQ6vIpd6c=;
 b=CCpBUKQ/JDODvrsMZhlicpAbkuGC59W+N3BRPbhLzXvhZD3/1lVzRQULNOLpLd1l4B
 0JdTfyfdlZCsRIdJdMglVMC5oMI2Cy8zuJyrl9EYpdtAjUpacaZ94tzrgi6BPE/pulND
 2IG39hKssVMsYSrwTR7V1YlOfldzenFNsvFOQdF+CovtV3weHhMCo9RBUSQwAOehlGaf
 NdSqN4+/so4hRH+UAlAz5+py1xtwqEb8vmzdV+nKPIc2zAzPTIV/ioktVBjo0JwJNpQ3
 LquL1ymBZO1FfZ14NsNsZu4IjxEyfMzfGAY0gtxR73sfhuDa/SOgLAp1lYjBkH0B6FL/
 r9pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096368; x=1797701168;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hC+Mbyr9FNlb6ZgErUxag/rccAVvzbsoR/RQ6vIpd6c=;
 b=nQ/SQku94FbwXJh1bp6pqNicpPeIpXQ6Q6EJ6A3kG3jng83eud0r7HJQUKPSdhz7h1
 +XTjBddUiEeeED5sFLbkC2VfDTOzn0sPFziP1/zj1ify5/o/3wFzo/NpHOe/wib3akwa
 hZkXqxGU2H5X5LcTftCBoK8oVuRVlDteGwVcstGLADRO135avAJe3ZtS/uppi6TL6ql3
 2J6MxWiON7X80rEPXXVhgx/+eNIuWbZJ9WyWb0G2G9+O5toN/J9PA+8uU1Dk+iMtXu1H
 KrmPLiFarYLjcx27jdI0ATe830pGkWD/BZZoJJ71GqKmwoSjeaZL/3mvMsPolXkmiFd/
 3/7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFxVKhu9oWYVxjBlxVSDTB9P82Ggzk4xeCKFXddIuX2QM4C6iS3wU5dOl1eHnUgk5XpsB51pU4wGv+x@nongnu.org
X-Gm-Message-State: AB4q+uEXbIqkExWn0SMkA+Knm5diONnxuJeTZJW938jdHkhp8vUaC1G1
 61mZtYeErcusozUjtJS9jq3WZh4Du7/a60snRKDytvNh13t62n2MRDOtInZgfg639iLL8iBbATP
 /aa5Igi6/OQxyePV7ovj22fHmwlblah3UUApj7OyzL8ngHlSUxUna14WkVQ==
X-Gm-Gg: AZFdTZd4SUIroZRCgmRV/+EDMh2ORxVx/9Z3zRypy8F/NcqaMWUX1N1TnuddH2Un4li
 uMWBmY8f5WyhX7odjNybaDGLpJ+AZZaVcsKNk4FK7cRvF8QdOI/q+MvbGjTVNO3C4uCj5lYUnBy
 hUK/TVYPRsycwn7lKfeAIrfrxT5g407tlZY357R2VXthVXUqN6njAP1i20LZurVi29zadYtEhlE
 01p7wjcMk2N/lRhKUkS7iUbByV2mjD82YhMDEUM6YRnf0H9wPvv4uLUMI4GF2/jf//BrxkwC2hB
 PY6mNK4nTvTzyi6D60JztokcQ/3oDGleLpf1IulTCSPbjMPR8Tqt4s8I/fDzGuCDSoAwSzXKpO+
 Z78HwQW9Xo9XnG/rDhWS5J+xM38WbnTnBmGSnvI6T4hMFGBTo/AA9GQyvT6nagmMNIOaNm5rLUm
 5L2s/8LTjxZOUlTAZ10g==
X-Received: by 2002:a05:6102:3711:b0:7cb:bda3:27ab with SMTP id
 ada2fe7eead31-7db88c81c2fmr1899303137.13.1797096368073; 
 Sat, 12 Dec 2026 09:26:08 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7cb:bda3:27ab with SMTP id
 ada2fe7eead31-7db88c81c2fmr1899261137.13.1797096367212; 
 Sat, 12 Dec 2026 09:26:07 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7a242sm13711257f8f.25.2026.12.12.09.26.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 09:26:06 -0800 (PST)
Message-ID: <15e14b68-3484-4721-aada-9703f3e9161f@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 18:26:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/tcg: Swap victim TLB full entries under the TLB lock
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
Cc: Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-stable@nongnu.org
References: <20261211182028.80979-1-philmd@oss.qualcomm.com>
 <422b0319-fd4a-481e-9416-0508230c6b51@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <422b0319-fd4a-481e-9416-0508230c6b51@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: UF8xQdK0MTozrFqv4xmIRQz_MXmjkcT2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX+ZC0lTIoBWhz
 Y7s4QLm0E8a3OpvdA1T2kh06NZgK0F8vXjMHF0h4yOdFAZtVJX5IVLrjL39c4bCv1B7y4D8y7LQ
 ZvIKZiNKxxQ1wRtlDkztBprr5XthFleuucmMrq5eNnkKJmOx5yLQLx+EayZWBAL0t0V/O35F5rZ
 D5YpRKhJUzJCoT1hTqClyfIJARgNDl7+tESm7keYj2NxX5tD6RsfhH86yYeyPUhqiUepH4c+R0b
 +665MVrqQWfgI9HBYxiq4oDBhlJbP7qdHJcuRTwln9ZlvMISmAuLtUpEKk34u8cZtTnskvNDmYM
 RauUXoUSzSKKhyPFaqCfLRmIH7qbpa3IJaoFTcFgCje3XuLpDVdd39pHh+hWVKDP4cW1K3qj136
 9sf7CPdy2jdrX72akYTKCy0GpJpZYja1tBeqPQXCVZ+sbUZAJgTB9tynWSttCD9VbOEeMpQ5cDD
 dwmKosPI0Dr1sO2DTrA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1d83b1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=_r_1jpFvOlNKZ9nwLmkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX2+0wT46ioBlG
 4xXLquu6+RkltQX9mZY1OpMbzoJhYj99c+rHybkPUmKzgPlhOxrHuNQe4IjQZVGAq5X4uYWefKE
 cdMVD9LwclOm2/C7NlWvTGzy9NDF5vk=
X-Proofpoint-ORIG-GUID: UF8xQdK0MTozrFqv4xmIRQz_MXmjkcT2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120069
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

On 12/12/26 00:52, Richard Henderson wrote:
> On 12/12/26 05:20, Philippe Mathieu-Daudé wrote:
>> victim_tlb_hit() swaps the CPUTLBEntry pair under tlb_c.lock,
>> but swaps the matching CPUTLBEntryFull pair after dropping it.
>>
>> tlb_reset_dirty() reads full->slow_flags under that lock,
>> so it can see a mismatched or half-copied entry and miss
>> TLB_NOTDIRTY, letting writes escape dirty tracking.
>>
>> Swap both pairs inside the critical section.
>>
>> Found with ThreadSanitizer.
>>
>> Cc: qemu-stable@nongnu.org
>> AI-used-for: code (race analysis)
>> Fixes: f05d251906a3 ("accel/tcg: Rebuild full flags in 
>> tlb_reset_dirty_range_locked")
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   accel/tcg/cputlb.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
>> index d79eae58df8e..8f5f834a87d8 100644
>> --- a/accel/tcg/cputlb.c
>> +++ b/accel/tcg/cputlb.c
>> @@ -1283,12 +1283,13 @@ static bool victim_tlb_hit(CPUState *cpu, 
>> size_t mmu_idx, size_t index,
>>               copy_tlb_helper_locked(&tmptlb, tlb);
>>               copy_tlb_helper_locked(tlb, vtlb);
>>               copy_tlb_helper_locked(vtlb, &tmptlb);
>> -            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
>>               CPUTLBEntryFull *f1 = &cpu- 
>> >neg.tlb.d[mmu_idx].fulltlb[index];
>>               CPUTLBEntryFull *f2 = &cpu- 
>> >neg.tlb.d[mmu_idx].vfulltlb[vidx];
>>               CPUTLBEntryFull tmpf;
>>               tmpf = *f1; *f1 = *f2; *f2 = tmpf;
>> +            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
>> +
>>               return true;
>>           }
>>       }
> 
> For stable,
> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
> 
> For 12.0, I hope to remove the victim tlb entirely:
> https://lore.kernel.org/qemu-devel/20261211234202.2345016-18- 
> richard.henderson@linaro.org/

Nice. For stable it is simpler if this get merged first, then
your series on top.

