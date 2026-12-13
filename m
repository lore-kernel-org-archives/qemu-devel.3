Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB04A606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hztdwDQ3;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCapOSlZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcof4-0006F1-AK; Sun, 13 Dec 2026 13:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xcoef-0006Ay-QY
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 13:50:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xcoec-0002ez-8E
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 13:50:41 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BD6jgl93868347
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 18:50:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7BMDTH/89AnplrpgDM5zkTvPiQ/GjKh9Ej90sSBdTS4=; b=hztdwDQ3IUXuYDag
 IwIOjvUNKBU7a3WQF5hXTnifpKP+Sclc63hhYGnj6xiCYqTgRpIeAlATixaBV+R1
 sA6cvSurMfqHhLvXC6x258eQH454pHQA5tb7NOEF86ONiGSrqDewwr/6aHcRSYqu
 9rvjBcjpPqaL1837SkfOjLwTIj+MRkTScjFAS52RtabGp1kKsoeeIcCs0GLeUlpL
 xeMdezWI2J06ROIV+rg4VLmA42//PkW2nogNOAepztvh3iWVfCAa9wxDYuprfMQ+
 l9N/h0EF2JNhFjcB7bvYiSIUrNwFafzfKn8tQSlUNtOMRLvfXopA/H9lZcDDWANg
 Flw3lg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq39ny-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 18:50:33 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92179251e32so43560256d6.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797187832; x=1797792632; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7BMDTH/89AnplrpgDM5zkTvPiQ/GjKh9Ej90sSBdTS4=;
 b=kCapOSlZQqHLCnXy0gvmWSbbrOL7QVlbLDi/AdoO4YVr6n3VsEDd930auLDgDW/hnS
 NXrimLUSM1+B50DLYksJxW5HlzKQSEnz5C/cIDAckFbWtRgdUAjbj0IU3jaQu/OLfwMU
 1eC5p+liePX9ToIjUABzSy/bmjGm9ZD61d6OV0yf45xfYtDjk8qTr/62vbwVvALljpAs
 KAXrTZ0HNYweCfcGVU7fOmX+IL+PFHivGTUD+rYLMNcCJR66jNBEYoD0TD9Z1Vu4/a1+
 Xgrg3CdMJzaiDXeb3AYp65c/R0WSqttd+fxJMm7KnX4jGSiSHfN8uBsQPVJBPFIfyuCv
 hOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797187832; x=1797792632;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7BMDTH/89AnplrpgDM5zkTvPiQ/GjKh9Ej90sSBdTS4=;
 b=niNVDK7cg3w4eIfsxrQVCaBMjjh9L8p6c8Scx3WtyJIKIkuWm4uTtqJdyKn3iJC4Fg
 APqDRwP7zJkecS/5v3qg0Yw1Ej6+SLHoMUR7qzHYRFI5l7MS7FkQVwvkG1Hu91X55ZK1
 iyGP8iNqg1BV1uDWwNuU4Pp4I7GzeFEHvHPL7kS766baI6kez0Tenk/GMAoX9oIuloWt
 bi5qBngnR+mxi2l9LzzB0bh6VpvOWtJV5LjR+eHA+cdgcuJ5RjsDrNe922sosjcdlUk3
 2F+9CBLo/zD5IgCdAWO6nCpuUbKoFKGl17f1X6TQ8u/OA2/l6GjvYmPVj6J5ZOQBFh/R
 W1kw==
X-Forwarded-Encrypted: i=1;
 AL+hErEYSZpo0h22rKzxYBZtysZIPbAqwvHH65UMbi60Pwf4varxJTp5MSdTXr2lz+LeoqpIHldOjleu1A1o@nongnu.org
X-Gm-Message-State: AB4q+uExmiSjDZERbhuXFs1v0OHysc15rZh01kvK47tF7hUQeZDG52JV
 VWh5gvz+fr+mXvq/e07w70bqTP1V16Ym/4gepfysilFI7jBew+BtSWIVns5fD7YLCqSEl9lJfv4
 yFXSnG7MrtwstYWegSQNvuxXhbO8skADohgJxP6CvJPRDyK2wTTazYAulIw==
X-Gm-Gg: AZFdTZeeH7UF3UP9WzsGL8+US3jhHKxtdhq/+h6VrRwvd+zQS4Py2gcQT0Ni078wYyr
 WcR7IEK4u6hrattEt4nPVIX/5PX8XojwJ9qBHUYKjmWWZ3IXbHLyagc0zZlWcYyreY9pRi2YZUD
 UQ0oFg1FdA7oo97N7Z6oHO9yr7kiGmvoHL9qf/yMme2aVLw2MNuXehi9rSeVDe4BdJBJthizOkS
 UmWmfyLxwlN7A6O4RrPQ8XDKr5B3ENywWXIq00rMJ9es/uH36pYKU8UvXs2Cyaz62NJXD1NGm+A
 mOPtcP80yDSKnwpUN5paG1OuALgCLAiuIZoB05mJtMR3yASLWZIDRNvFk5Y+kKXeVkWzH2gtSbw
 mR9T8QePSW7W/xMsyh6qAtUz4TJEj1v9PyzqQX6gFDXQZdJaYEbhxWPoULVI8kN+7aSoTajfhAO
 A+0HV2Yx3UsVOAMjxtLlH46RLvO87NEGyrvENR3eRE
X-Received: by 2002:a05:6214:5a13:b0:923:e3da:e654 with SMTP id
 6a1803df08f44-923f5e772f4mr90688896d6.51.1797187832441; 
 Sun, 13 Dec 2026 10:50:32 -0800 (PST)
X-Received: by 2002:a05:6214:5a13:b0:923:e3da:e654 with SMTP id
 6a1803df08f44-923f5e772f4mr90688496d6.51.1797187831830; 
 Sun, 13 Dec 2026 10:50:31 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407c64a28sm18449576d6.34.2026.12.13.10.50.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 10:50:31 -0800 (PST)
Message-ID: <19a7eafb-5b3b-468d-9c78-abdf88362428@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 15:50:27 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault
 outside of get_physical_address()
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 chao.liu@processmission.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-7-daniel.barboza@oss.qualcomm.com>
 <021be7bc-2856-45b8-8d87-5b345c5f9701@linux.alibaba.com>
 <08c74395-60a9-46bd-b6ec-e511d603102c@linux.alibaba.com>
 <c1135565-73ee-464e-8623-729d86a3562c@oss.qualcomm.com>
 <190e6818-7cc2-41a6-bae8-c0e69fd11c7b@linux.alibaba.com>
 <73b1c6f5-8fb8-4551-8baa-0e23c6e7edb7@oss.qualcomm.com>
 <65c97c9d-5d4d-4208-949c-6cef0fa92b80@linux.alibaba.com>
 <37afee09-6ceb-4c2a-91eb-41e1a8fee627@oss.qualcomm.com>
 <5677c406-b66b-4fac-a77f-1be9acd71d19@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5677c406-b66b-4fac-a77f-1be9acd71d19@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MyBTYWx0ZWRfX1FVmEx/GrzaP
 LJpMtUK7JuuBcFcmrEJ8Gooo0jUJa1Qm0mKmk34x/Bk+YjwLfHrBj4UQP5EJsbuVj44L6FPCpDN
 f87PWO4c+2i+fel3lWWo/eaSai2+qfFwBcK7r2oWnR7g0VMQBdjYMdQl/0U9Fy6pYb0KSUUiP5d
 ZAPQCmK4Jj8y9mVJ3plz6y1YJ5zelphbiVLVIk2cc7lC2YTH5FqOlxBrAqFi7tNOhsuCUCc4BAl
 scqN3HdkO/zpCVVmynGfD9Yp2Qyj8n73Vsmz8iaEO40g45O9E/mcz4hYEU+IsquXDz7F1gR4GPT
 hSMg9jViKD7TRHrbBKW9sCCKgrys6bCaYgP2Q4cGWRNYpe/tb/TtwFd3tWr2K1Lkdk/gxYes1x6
 LIf6sSUc75ZUj7bFT7vJiTWA36r1Yvj2kuOedsuDu18+uK/Ha42BjYBKgGmqQLqY149ywiXlFKF
 +n//ey5RujtYfxYLSgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MyBTYWx0ZWRfX6NYUSiiIXZZs
 ITbTJcVabIXhYa4DGlhZ1f9+ea0Oxd5U1VgiVcpqVFP8PpnnAmtDD7qmej+HSVf1MrQTsoho6wm
 KXFTAJgquO+GIkksUJ/lzEdsFkaSE1I=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1ee8f9 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=mDV3o1hIAAAA:8 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8
 a=mSBPYB3-cvaRU356PfAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: RbVSz591K-wR3_DsVVzR6xjLlfPBmSbc
X-Proofpoint-GUID: RbVSz591K-wR3_DsVVzR6xjLlfPBmSbc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/2026 1:40 PM, LIU Zhiwei wrote:
> 
> On 12/12/26 11:45 PM, Daniel Henrique Barboza wrote:
>>
>>
>> On 12/12/2026 12:02 PM, LIU Zhiwei wrote:
>>>
>>> On 12/12/26 5:36 PM, Daniel Henrique Barboza wrote:
>>>>
>>>>
>>>> On 12/11/2026 9:51 PM, LIU Zhiwei wrote:
>>>>>
>>>>> On 12/12/26 4:56 AM, Daniel Henrique Barboza wrote:
>>>>>>
>>>>>>
>>>>>> On 12/10/2026 11:15 PM, LIU Zhiwei wrote:
>>>>>>>
>>>>>>> On 12/11/26 9:56 AM, LIU Zhiwei wrote:
>>>>>>>>
>>>>>>>> On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
>>>>>>>>> riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the second
>>>>>>>>> stage error path.  The issue is that the function does not have enough
>>>>>>>>> info to do so.  get_physical_address() sets guest_phys_addr_fault only
>>>>>>>>> when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all other
>>>>>>>>> cases.
>>>>>>>>>
>>>>>>>>> What we're doing in riscv_cpu_tlb_fill() is setting it again for almost
>>>>>>>>> all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
>>>>>>>>> set mtval2 for non guest-page faults") attempted to fix it but it fixed
>>>>>>>>> only for PMP errors.  All other errors being thrown by
>>>>>>>>> get_physical_address() are being interpreted as G_STAGE_FAIL errors that
>>>>>>>>> would set mtval2/htval.
>>>>>>>>>
>>>>>>>>> Even if we change the existing PMP check for a G_STAGE_FAIL check the
>>>>>>>>> code is still moot: guest_phys_addr_fault is already being set by
>>>>>>>>> get_physical_address() for G_STAGE_FAIL errors, meaning we're just doing
>>>>>>>>> the same thing twice.
>>>>>>>>>
>>>>>>>>> Let get_physical_address() be the only place where guest_phys_addr_fault
>>>>>>>>> is set.
>>>>>>>>>
>>>>>>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
>>>>>>>>> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
>>>>>>>>> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>>>>>>>> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>>>>>>>
>>>>>>>> Zhiwei
>>>>>>>>
>>>>>>>>> ---
>>>>>>>>>   target/riscv/tcg/cpu_helper.c        |   5 --
>>>>>>>>>   tests/tcg/riscv64/system/meson.build |   5 ++
>>>>>>>>>   tests/tcg/riscv64/test-htval-zero.S  | 114 +++++++++++++++++++++++++++
>>>>>>>>>   3 files changed, 119 insertions(+), 5 deletions(-)
>>>>>>>>>   create mode 100644 tests/tcg/riscv64/test-htval-zero.S
>>>>>>>>>
>>>>>>>>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>>>>>>>>> index 0689bb731e..7676132ddc 100644
>>>>>>>>> --- a/target/riscv/tcg/cpu_helper.c
>>>>>>>>> +++ b/target/riscv/tcg/cpu_helper.c
>>>>>>>>> @@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>>>>>>>>>                    * level exception
>>>>>>>>>                    */
>>>>>>>>>                   first_stage_error = false;
>>>>>>>>> -                if (ret != TRANSLATE_PMP_FAIL) {
>>>>>>>
>>>>>>> Hmm, what about TRANSLTE_FAIL here? Invalid G-Stage PTE.
>>>>>>
>>>>>> TRANSLATE_FAIL won't set env->guest_phys_fault_addr. get_physical_address() will
>>>>>> set env->guest_phys_fault_addr only in two places, both returning a
>>>>>> TRANSLATE_G_STAGE_FAIL error.
>>>>>
>>>>> If I am wrong, please correct me. I think TRANSLATE_FAIL for G-Stage translation in get_physical_address
>>>>> should set env->guest_phys_fault_addr. That's the reason we should not remove this else branch.
>>>>
>>>> Is that the case? There's a lot of TRANSLATE_FAIL errors in get_physical_address() that
>>>> I'm not sure we should set guest_phys_fault_addr.  E.g.:
>>>>
>>>>     if (first_stage == true) {
>>>>         target_ulong mask, masked_msbs;
>>>>
>>>>         if (sxlen > (va_bits - 1)) {
>>>>             mask = (1L << (sxlen - (va_bits - 1))) - 1;
>>>>         } else {
>>>>             mask = 0;
>>>>         }
>>>>         masked_msbs = (addr >> (va_bits - 1)) & mask;
>>>>
>>>>         if (masked_msbs != 0 && masked_msbs != mask) {
>>>>             return TRANSLATE_FAIL;
>>>>         }
>>>>     } else {
>>>>         if (vm != VM_1_10_SV32 && addr >> va_bits != 0) {
>>>>             return TRANSLATE_FAIL;  <=========
>>>>         }
>>>>     }
>>>>
>>>> This happens way early in the process and I'm not sure if we have a valid guest address
>>>> at this point, i.e. the TRANSLATE_FAIL happens before the address is fully resolved.
>>>
>>> No, this 'else' branch is in a context where GVA has been translated to GPA and GPA failed translate to SPA because
>>> get_physical_address return TRANSLATE_FAIL. In this context, htval could be set to GPA >> 2.
>>> If we remove the 'else' branch, htval will be 0 with a correct guest page fault exception.
>>>
>>> If we process this TRANSLATE_FAIL in get_physical_address, we can use the first_stage and two_stage
>>> parameters information in a call from riscv_cpu_tlb_fill to record the GPA into env->guest_phys_fault_addr.
>>> But as you point out, there's a lot of TRANSLATE_FAIL errors in get_physical_address() . We must
>>> process the TRANSLATE_FAIL again and again.
>>>
>>> If we process it in riscv_cpu_tlb_fill, it has already known the context. It can set env->guest_page_fault_addr correctly.
>>> The 'else' branch never set env->guest_page_fault_addr twice because get_physical_address does't set
>>> env->guest_page_fault_addr in this context.
>>
>>
>> So I was just testing this patch:
>>
>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>> index 0689bb731e..e8d647cb6b 100644
>> --- a/target/riscv/tcg/cpu_helper.c
>> +++ b/target/riscv/tcg/cpu_helper.c
>> @@ -1832,10 +1832,19 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>>              } else {
>>                  /*
>>                   * Guest physical address translation failed, this is a HS
>> -                 * level exception
>> +                 * level exception.
>> +                 *
>> +                 * get_physical_address() already set guest_phys_fault_addr
>> +                 * for TRANSLATE_G_STAGE_FAIL.  We don't want to set it for
>> +                 * any PMP/PMA related errors.
>> +                 *
>> +                 * In theory not all TRANSLATE_FAIL errors should set it
>> +                 * either, but it's simpler to gate guest_phys_fault_addr
>> +                 * before writing htval/mtval2 than to dwell on all eligible
>> +                 * get_physical_address() code paths that should.
>>                   */
>>                  first_stage_error = false;
>> -                if (ret != TRANSLATE_PMP_FAIL) {
>> +                if (ret == TRANSLATE_FAIL) {
> 
> I prefer to explicitly exclude the physical acess fault by !is_physical_access_fault(), as did in https://lists.gnu.org/archive/html/qemu-riscv/2026-12/msg00342.html. TRANSLATE_FAIL is not a  return value with mono mean. We may
> return it in other cases in future, where we should also think about it here.

Makes sense.

I'll drop this 'else' change from this patch and keep the rest since it's enough
for the Gitlab bug I'm fixing.  We will then apply your patches on of the 'else'
clause here, introducing is_physical_access_fault() and change the check at this
point.


Thanks,
Daniel

> 
>>
>>                      env->guest_phys_fault_addr = (im_address |
>>                                                    (address &
>> (TARGET_PAGE_SIZE - 1))) >> 2;
>> @@ -2146,6 +2155,24 @@ static void riscv_do_nmi(CPURISCVState *env, target_ulong cause, bool virt)
>>      riscv_cpu_set_mode(env, PRV_M, false);
>>  }
>>
>> +static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
>> +                                          bool async,
>> +                                          uint32_t excp_cause)
>> +{
>> +    if (async) {
>> +        return 0;
>> +    }
>> +
>> +    switch (excp_cause) {
>> +    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
>> +    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
>> +    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
>> +        return env->guest_phys_fault_addr;
>> +    default:
>> +        return 0;
>> +    }
>> +}
>> +
>> @@ -2347,13 +2374,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>>                                           env->priv);
>>                  env->hstatus = set_field(env->hstatus, HSTATUS_SPV, true);
>>
>> -                htval = env->guest_phys_fault_addr;
>> +                htval = get_guest_phys_fault_addr(env, async, cause);
>>
>>                  virt = false;
>>              } else {
>>                  /* Trap into HS mode */
>>                  env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
>> -                htval = env->guest_phys_fault_addr;
>> +                htval = get_guest_phys_fault_addr(env, async, cause);
>>              }
>>              env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
>>          }
>> @@ -2393,7 +2420,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>>                  env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
>>              }
>>
>> -            mtval2 = env->guest_phys_fault_addr;
>> +            mtval2 = get_guest_phys_fault_addr(env, async, cause);
>>
>>              /* Trapping to M mode, virt is disabled */
>>              virt = false;
>>
>>
>> I thought I was over complicating things in that approach I sent earlier and decided
>> to simplify.  What I want is to set htinval/mtinval2 in the right conditions: eligible
>> guest page faults.
>>
>> I can do that in riscv_cpu_do_interrupt(), where I know the excp_cause, returning
>> either env->guest_phys_fault_addr or 0 if excp_cause does not match what we want. We are
>> (hopefully) setting excp_cause accordingly, and in that case we're guaranteeing that
>> what's in env->guest_phys_fault_addr is sane.
>>
>> I think this is more robust than what I said earlier.  And IIUC your reply I think you're
>> leaning in this direction too.  What do you think?
> 
> Agree with others.
> 
> Zhiwei
> 
>>
>> Cheers,
>> Daniel
>>
>>
>>>
>>> Zhiwei
>>>
>>>>
>>>> What if we introduce a way of differentiate between the error stages? Maybe a new error
>>>> code, let's say TRANSLATE_EARLY_ERROR, indicating that "an error happened early in the
>>>> process, do not bother setting guest_phys_fault_addr".
>>>>
>>>> If we do that then we could keep the 'else' as:
>>>>
>>>>  // no address to set, failed too early
>>>>  if (ret != TRANSLATE_EARLY_ERROR
>>>>
>>>>      // pmp errors don't set guest_phys_fault_addr
>>>>      && ret != TRANSLATE_PMP_ERROR
>>>>
>>>>      // guest_phys_fault_addr already set
>>>>      && ret != TRANSLATE_G_STAGE_FAIL) {
>>>>      (...)
>>>>   }
>>>>
>>>>
>>>>
>>>> Let me know what do you think.  I'll experiment with this a little bit, using the
>>>> gitlab bug I'm trying to fix as a benchmark.
>>>>
>>>>
>>>> Cheers,
>>>> Daniel
>>>>
>>>>
>>>>
>>>>>
>>>>>>
>>>>>> In theory this patch could be changed to 'set env->guest_phys_fault_addr only for
>>>>>> TRANSLATE_G_STAGE_FAIL'.  But, as I said in the commit message, env->guest_phys_fault_addr
>>>>>> is already being set by get_physical_address() for this error code. We would just
>>>>>> set it again, which is unneeded.
>>>>>>
>>>>>> And, in case get_physical_address() changes in the future and env->guest_phys_fault_addr
>>>>>> starts to be set by other error codes, this 'else' path will be outdated.
>>>>>>
>>>>>> I believe env->guest_phys_fault_addr should be handled solely by get_physical_address(),
>>>>> Agree. Will you correct this(Don't return TRANSLATE_FAIL for G-Stage translation page fault) in get_physical_address in your next patch set?
>>>>>
>>>>> Zhiwei
>>>>>> and anything related to it should be dealt with inside the function.
>>>>>>
>>>>>>
>>>>>> Thanks,
>>>>>> Daniel
>>>>>>
>>>>>>>
>>>>>>> Zhiwei
>>>>>>>
>>>>>>>>>
>>>>>>>>> -                    env->guest_phys_fault_addr = (im_address |
>>>>>>>>> - (address &
>>>>>>>>> - (TARGET_PAGE_SIZE - 1))) >> 2;
>>>>>>>>> -                }
>>>>>>>>>               }
>>>>>>>>>           }
>>>>>>>>>       } else {
>>>>>>>>> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
>>>>>>>>> index 3eec2cc6d0..8f6fcb3fb8 100644
>>>>>>>>> --- a/tests/tcg/riscv64/system/meson.build
>>>>>>>>> +++ b/tests/tcg/riscv64/system/meson.build
>>>>>>>>> @@ -191,6 +191,11 @@ tests += {
>>>>>>>>>       'cflags': cflags,
>>>>>>>>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>>>>>>>>     },
>>>>>>>>> +
>>>>>>>>> +  'test-htval-zero.S': {
>>>>>>>>> +    'cflags': cflags + ['-march=rv64gcvh'],
>>>>>>>>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>>>>>>>>> +  },
>>>>>>>>>   }
>>>>>>>>>     if 'qemu-system-riscv64' in emulators
>>>>>>>>> diff --git a/tests/tcg/riscv64/test-htval-zero.S b/tests/tcg/riscv64/test-htval-zero.S
>>>>>>>>> new file mode 100644
>>>>>>>>> index 0000000000..fd1f71e87d
>>>>>>>>> --- /dev/null
>>>>>>>>> +++ b/tests/tcg/riscv64/test-htval-zero.S
>>>>>>>>> @@ -0,0 +1,114 @@
>>>>>>>>> +/*
>>>>>>>>> + * Test that we're *not* setting htval/mtval2 on G-stage
>>>>>>>>> + * guest page faults.
>>>>>>>>> + *
>>>>>>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>>>>>>> + * SPDX-License-Identifier: GPL-2.0-or-later
>>>>>>>>> + */
>>>>>>>>> +
>>>>>>>>> +#define INST_GUEST_PAGE_FAULT    20
>>>>>>>>> +
>>>>>>>>> +#define hstatus_SPV    (1 << 7)
>>>>>>>>> +#define hstatus_SPP    (1 << 8)
>>>>>>>>> +
>>>>>>>>> +.option norvc
>>>>>>>>> +    .text
>>>>>>>>> +    .global _start
>>>>>>>>> +
>>>>>>>>> +_start:
>>>>>>>>> +    lla    t0, hs_trap
>>>>>>>>> +    csrw    stvec, t0
>>>>>>>>> +
>>>>>>>>> +    /* Allow S-mode access through PMP.  */
>>>>>>>>> +    li    t0, -1
>>>>>>>>> +    csrw    pmpaddr0, t0
>>>>>>>>> +    /* NAPOT, RWX.  */
>>>>>>>>> +    li    t0, 0x1f
>>>>>>>>> +    csrw    pmpcfg0, t0
>>>>>>>>> +
>>>>>>>>> +    /* Delegate faults to medeleg.  */
>>>>>>>>> +    li      t0, (1 << INST_GUEST_PAGE_FAULT)
>>>>>>>>> +    csrs    medeleg, t0
>>>>>>>>> +
>>>>>>>>> +    /*
>>>>>>>>> +     * Set a mock G-stage translation to an empty root page
>>>>>>>>> +     * table.  We want it to fault.
>>>>>>>>> +     */
>>>>>>>>> +    la    t0, gstage_root_pt
>>>>>>>>> +    /* PPN */
>>>>>>>>> +    srli    t0, t0, 12
>>>>>>>>> +    /* Sv39x4 (8) */
>>>>>>>>> +    li    t1, (8 << 60)
>>>>>>>>> +    or    t0, t0, t1
>>>>>>>>> +    csrw    hgatp, t0
>>>>>>>>> +    hfence.gvma
>>>>>>>>> +
>>>>>>>>> +    /* GVA == GPA.  */
>>>>>>>>> +    csrw    vsatp, zero
>>>>>>>>> +
>>>>>>>>> +    /*
>>>>>>>>> +     * hstatus_SPV so sret enters virt mode V=1
>>>>>>>>> +     * hstatus_SPP so sret enters VS-mode
>>>>>>>>> +     */
>>>>>>>>> +    li      t0, hstatus_SPV | hstatus_SPP
>>>>>>>>> +    csrs    hstatus, t0
>>>>>>>>> +
>>>>>>>>> +    lla      t0, vs_payload
>>>>>>>>> +    csrw    sepc, t0
>>>>>>>>> +
>>>>>>>>> +    sret
>>>>>>>>> +
>>>>>>>>> +vs_payload:
>>>>>>>>> +    /* This should trigger a guest-page fault.  */
>>>>>>>>> +    li      t0, 0x0
>>>>>>>>> +    ld      t1, 0(t0)
>>>>>>>>> +
>>>>>>>>> +hs_trap:
>>>>>>>>> +    csrr    s2, htval
>>>>>>>>> +    bnez    s2, _fail
>>>>>>>>> +
>>>>>>>>> +    li    a0, 0
>>>>>>>>> +    j    _exit
>>>>>>>>> +
>>>>>>>>> +_fail:
>>>>>>>>> +    li    a0, 1
>>>>>>>>> +    j    _exit
>>>>>>>>> +
>>>>>>>>> +trap:
>>>>>>>>> +    # Any trap is a fail code 1
>>>>>>>>> +    li    a0, 1
>>>>>>>>> +
>>>>>>>>> +# Exit code in a0
>>>>>>>>> +_exit:
>>>>>>>>> +    lla    a1, semiargs
>>>>>>>>> +    li    t0, 0x20026    # ADP_Stopped_ApplicationExit
>>>>>>>>> +    sd    t0, 0(a1)
>>>>>>>>> +    sd    a0, 8(a1)
>>>>>>>>> +    li    a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
>>>>>>>>> +
>>>>>>>>> +    # Semihosting call sequence
>>>>>>>>> +    .balign    16
>>>>>>>>> +    slli    zero, zero, 0x1f
>>>>>>>>> +    ebreak
>>>>>>>>> +    srai    zero, zero, 0x7
>>>>>>>>> +    j    .
>>>>>>>>> +
>>>>>>>>> +    .data
>>>>>>>>> +
>>>>>>>>> +    .balign    64
>>>>>>>>> +cbo_step:
>>>>>>>>> +    .word 0
>>>>>>>>> +buffer:
>>>>>>>>> +    .fill 64, 1, 0xa5
>>>>>>>>> +
>>>>>>>>> +    .balign    16
>>>>>>>>> +semiargs:
>>>>>>>>> +    .space    16
>>>>>>>>> +
>>>>>>>>> +
>>>>>>>>> +# Root G-stage page table (16 KiB aligned for Sv39x4, zero-initialized)
>>>>>>>>> +.section .bss
>>>>>>>>> +    .align 14
>>>>>>>>> +gstage_root_pt:
>>>>>>>>> +    .space 16384
>>>>>>>>> +
>>>>>>
>>>>
>>


