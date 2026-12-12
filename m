Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E3C606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxXG0FaV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VpYUmuqP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcJX6-0001lH-Jn; Sat, 12 Dec 2026 04:36:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xcJX5-0001l3-Eb
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 04:36:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xcJX2-0005jN-Dc
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 04:36:47 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58YA13027607
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 09:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 e7EYLUV1uZ6CPQVtLI/3zi1OKGK+fChfL/CT3RdrFYY=; b=dxXG0FaVYQeB7ny+
 5wmiOBOIaOGp4DYabM65MDBRrCB1mYLDkNzFWeqxFt8C3rTHvgZc49cfUoHuvrtW
 7Hc1p8uBGS5avuFF17xBRudRmJFFT2YGOEbwbv/TLX9jM3rRCeVbaj+e/7wq2LnQ
 eEbHwgMV2ZGpDkSfgS+f9pTzwOGRoxGQl/YWVRPiSoycAFX8vAbzAILfhA9yp5ez
 wqY3M7tWnMlRM1VijNcxIVhoOm8Y+YgITZbg1ye8zwqTnjXPeblHdNzp/IE4HfW6
 ZgPhBcnwO5vuEnVAjG4Eth8mw4sh9gm5mBtV0fHuaBQ8kWYTAL/biFDd5oWierKh
 aJI03Q==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv8e7b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 09:36:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921d32919a3so46676486d6.2
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 01:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797068201; x=1797673001; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e7EYLUV1uZ6CPQVtLI/3zi1OKGK+fChfL/CT3RdrFYY=;
 b=VpYUmuqPUp023ATXlE5/2pOWSHrZV77WKv/wvPjCBPGd5crFq4dQr3N7uVCR/VVnCr
 cMdV6M9d0GRD4faDJG8PpfX3h/rjriqhxDfAvOMO1sNDjzgz3Eu+4LeAk1CCiPcjNDVN
 v+ChDhV8rSxxXLB7ONRRBeWRvB/TrjEUv9roV7CV37iFelo/nvn6fJB47UyTDravzczW
 aNS0AlyKsfJQEAvfqAdvj/C8CmfQMcXWiTPqwNN2782SyoEHjvChKdIEpWGzGPHvTfpi
 i775cTA89l2o47qlnVOsFPM5155ZYi9inwjbvvPOyRWY0jwBiyJG6bFMPXuAeVJrmBnw
 4I4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797068201; x=1797673001;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e7EYLUV1uZ6CPQVtLI/3zi1OKGK+fChfL/CT3RdrFYY=;
 b=bO+lLli8GHgg0QLdu7iyj6BQu+XHHYAgQ7Ro8Fi2HiZlUN5/dhFVD5R3j1u6nBfm/1
 wEWafWqKXKH+wdl6wd3mkr9cfhib0t8HFf3e3FqAuPnk758NWl6mATtQp4Mf/8XwHHYr
 w1R7+T59Plak9hsLDzhrSLeo/8K8Hjapn9jNRy4adBhQRQXz6XmUAT+WaoA2qoxWeqjp
 Z90+6MorcXYcfxn8gjd0i8yum2QTMlEs8dadhf6egvU/Kj4oJL+BZAobQGWPY0kHaxW+
 M/hU/hinXLrBADx4cnL1gc/elI7etwYaTvsoPcfsdWIajZWmL+evMILs9C+SAybEV/sy
 /YYw==
X-Forwarded-Encrypted: i=1;
 AL+hErGGcWau7fGHqdzXf+dF0SPVEpaUMEO0kDWn1XE1YmRxf7SeOjo4erPUOAzSEFj7eYHS8Kp6kYbz7iZj@nongnu.org
X-Gm-Message-State: AB4q+uG5go9gIqJpus32623txmvVUnhRktyylf4+PUghG/Lk1tZ1cHIL
 WD9YQjFlc2HIbFPdOKJKaQqaAFI5ndg95ka5vJb9mgDDgbiKY6XBH/ljEMExP5z2+34olL99uyX
 IykeWstaQdhL5rF4syGODvmznoj2GV4jchOHB8AsYpx/9xPxxDa67RFdN5Q==
X-Gm-Gg: AZFdTZf8OB75puaxnBcc+LOhXqYLM0tRsRE5R2/QVoB1Qip40lILO3D+gGd7m9pFu/6
 mEGEUzVcqPIfbt57rMso+jcpBDfcIer1XI0rrl33pafMKTQ214L8MJj0IrclULq+2iA2d6Q57T2
 umVaLai+hq2W2x4ngmcUt5IbGtmJwnuDv5+Vt1dv37zmHEchHAafgxA7U9Bmr9LA0jUFLAlk+/H
 mUHSuGrlxbYdmxCrsfto0s/D99MB4niB+A8RmQpIgt168V3CK5miiqa4DCoNK8RwrFjge4Cksa5
 phCwy9u00HK0YtGS3bnRqmpWuKdBsjBptp7LuMMrvK1+/9RgWQwd/1hmWXzQg+IAyYlS5l+7L1l
 E3PVXX1G5ApTl4yEA6qDDJYnFJW0ToSkxNPs1rDlmlSBtYHulJLLYo72aL9Kk31HYl9EN/UlutM
 tJcdWICyk=
X-Received: by 2002:a05:6214:5505:b0:921:3766:8315 with SMTP id
 6a1803df08f44-923fc165337mr6753286d6.35.1797068200881; 
 Sat, 12 Dec 2026 01:36:40 -0800 (PST)
X-Received: by 2002:a05:6214:5505:b0:921:3766:8315 with SMTP id
 6a1803df08f44-923fc165337mr6753086d6.35.1797068200355; 
 Sat, 12 Dec 2026 01:36:40 -0800 (PST)
Received: from [192.168.68.102] ([177.112.17.64])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3ecc675sm41471436d6.25.2026.12.12.01.36.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 01:36:39 -0800 (PST)
Message-ID: <73b1c6f5-8fb8-4551-8baa-0e23c6e7edb7@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 06:36:36 -0300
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
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <190e6818-7cc2-41a6-bae8-c0e69fd11c7b@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAzOCBTYWx0ZWRfX/i+24MsFgSTQ
 Mvor5H/oeEwoHxg7/pmNdMEkPIuiGi4f4kXXV+JxzuhiwzcqD6S0jQ2Phd22iwlJj1tbBYSdicE
 OyGaaU263Xia7UQUfoDkVe4d9H4fVF0=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1d15a9 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=o1AJXXQizF135HFn5dIm2w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8 a=Zd2d8wYQnZTUCY6reFEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: gGivIuCuh8cPRftANrSoISRTzdp03xQ7
X-Proofpoint-GUID: gGivIuCuh8cPRftANrSoISRTzdp03xQ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAzOCBTYWx0ZWRfXzvrxdkJgC0LM
 a+pknatl2dkJXH9eHQwyzW43wyhXEFeRrmUaUTja+xjfuBraUTdP2NgThF+YN9FNtyIVZ07EXgA
 ceX8r0OSifhKkHrf1VPElsDe5Aijt8z6C8cTr3T5nGT1pNLafJEIsLH9cYeczAYQNOngHL6GHmJ
 mM5V86KCslt8WKMcLMs9aeMDrrN33+ejM77fhvaBZNZ3BEkxZLoXQ5M7ECQ4IKAgzeAO1T75daP
 DjA8Biq3iawZWsfZbmk2CVP1UkxCOlAcAeuQdFIgx9q2N3CW75tIvDvE6SySbzQdwxc85MZf6cl
 v5D9AtPUhuEif1+GDLAGXKIst8uDiohvFlEK9Cabn7qrM+bI2J2iPQF/tqU775sNz0okkOa/keP
 WQ0j9NpcoGq1m3wMD3ou3+gjQ1c8qk0yVy58KIFPcB+X7BGDu1RCIY0+qDHVjBTTFjZZpJrdwqy
 TbkmPbvX2s4Dz/f+3Iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120038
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



On 12/11/2026 9:51 PM, LIU Zhiwei wrote:
> 
> On 12/12/26 4:56 AM, Daniel Henrique Barboza wrote:
>>
>>
>> On 12/10/2026 11:15 PM, LIU Zhiwei wrote:
>>>
>>> On 12/11/26 9:56 AM, LIU Zhiwei wrote:
>>>>
>>>> On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
>>>>> riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the second
>>>>> stage error path.  The issue is that the function does not have enough
>>>>> info to do so.  get_physical_address() sets guest_phys_addr_fault only
>>>>> when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all other
>>>>> cases.
>>>>>
>>>>> What we're doing in riscv_cpu_tlb_fill() is setting it again for almost
>>>>> all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
>>>>> set mtval2 for non guest-page faults") attempted to fix it but it fixed
>>>>> only for PMP errors.  All other errors being thrown by
>>>>> get_physical_address() are being interpreted as G_STAGE_FAIL errors that
>>>>> would set mtval2/htval.
>>>>>
>>>>> Even if we change the existing PMP check for a G_STAGE_FAIL check the
>>>>> code is still moot: guest_phys_addr_fault is already being set by
>>>>> get_physical_address() for G_STAGE_FAIL errors, meaning we're just doing
>>>>> the same thing twice.
>>>>>
>>>>> Let get_physical_address() be the only place where guest_phys_addr_fault
>>>>> is set.
>>>>>
>>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
>>>>> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
>>>>> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>>>> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>>>
>>>> Zhiwei
>>>>
>>>>> ---
>>>>>   target/riscv/tcg/cpu_helper.c        |   5 --
>>>>>   tests/tcg/riscv64/system/meson.build |   5 ++
>>>>>   tests/tcg/riscv64/test-htval-zero.S  | 114 +++++++++++++++++++++++++++
>>>>>   3 files changed, 119 insertions(+), 5 deletions(-)
>>>>>   create mode 100644 tests/tcg/riscv64/test-htval-zero.S
>>>>>
>>>>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>>>>> index 0689bb731e..7676132ddc 100644
>>>>> --- a/target/riscv/tcg/cpu_helper.c
>>>>> +++ b/target/riscv/tcg/cpu_helper.c
>>>>> @@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>>>>>                    * level exception
>>>>>                    */
>>>>>                   first_stage_error = false;
>>>>> -                if (ret != TRANSLATE_PMP_FAIL) {
>>>
>>> Hmm, what about TRANSLTE_FAIL here? Invalid G-Stage PTE.
>>
>> TRANSLATE_FAIL won't set env->guest_phys_fault_addr. get_physical_address() will
>> set env->guest_phys_fault_addr only in two places, both returning a
>> TRANSLATE_G_STAGE_FAIL error.
> 
> If I am wrong, please correct me. I think TRANSLATE_FAIL for G-Stage translation in get_physical_address
> should set env->guest_phys_fault_addr. That's the reason we should not remove this else branch.

Is that the case? There's a lot of TRANSLATE_FAIL errors in get_physical_address() that
I'm not sure we should set guest_phys_fault_addr.  E.g.:

     if (first_stage == true) {
         target_ulong mask, masked_msbs;

         if (sxlen > (va_bits - 1)) {
             mask = (1L << (sxlen - (va_bits - 1))) - 1;
         } else {
             mask = 0;
         }
         masked_msbs = (addr >> (va_bits - 1)) & mask;

         if (masked_msbs != 0 && masked_msbs != mask) {
             return TRANSLATE_FAIL;
         }
     } else {
         if (vm != VM_1_10_SV32 && addr >> va_bits != 0) {
             return TRANSLATE_FAIL;  <=========
         }
     }

This happens way early in the process and I'm not sure if we have a valid guest address
at this point, i.e. the TRANSLATE_FAIL happens before the address is fully resolved.

What if we introduce a way of differentiate between the error stages?  Maybe a new error
code, let's say TRANSLATE_EARLY_ERROR, indicating that "an error happened early in the
process, do not bother setting guest_phys_fault_addr".

If we do that then we could keep the 'else' as:

  // no address to set, failed too early
  if (ret != TRANSLATE_EARLY_ERROR

      // pmp errors don't set guest_phys_fault_addr
      && ret != TRANSLATE_PMP_ERROR

      // guest_phys_fault_addr already set
      && ret != TRANSLATE_G_STAGE_FAIL) {
      (...)
   }



Let me know what do you think.  I'll experiment with this a little bit, using the
gitlab bug I'm trying to fix as a benchmark.


Cheers,
Daniel



> 
>>
>> In theory this patch could be changed to 'set env->guest_phys_fault_addr only for
>> TRANSLATE_G_STAGE_FAIL'.  But, as I said in the commit message, env->guest_phys_fault_addr
>> is already being set by get_physical_address() for this error code. We would just
>> set it again, which is unneeded.
>>
>> And, in case get_physical_address() changes in the future and env->guest_phys_fault_addr
>> starts to be set by other error codes, this 'else' path will be outdated.
>>
>> I believe env->guest_phys_fault_addr should be handled solely by get_physical_address(),
> Agree. Will you correct this(Don't return TRANSLATE_FAIL for G-Stage translation page fault) in get_physical_address in your next patch set?
> 
> Zhiwei
>> and anything related to it should be dealt with inside the function.
>>
>>
>> Thanks,
>> Daniel
>>
>>>
>>> Zhiwei
>>>
>>>>>
>>>>> -                    env->guest_phys_fault_addr = (im_address |
>>>>> -                                                  (address &
>>>>> - (TARGET_PAGE_SIZE - 1))) >> 2;
>>>>> -                }
>>>>>               }
>>>>>           }
>>>>>       } else {
>>>>> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
>>>>> index 3eec2cc6d0..8f6fcb3fb8 100644
>>>>> --- a/tests/tcg/riscv64/system/meson.build
>>>>> +++ b/tests/tcg/riscv64/system/meson.build
>>>>> @@ -191,6 +191,11 @@ tests += {
>>>>>       'cflags': cflags,
>>>>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>>>>     },
>>>>> +
>>>>> +  'test-htval-zero.S': {
>>>>> +    'cflags': cflags + ['-march=rv64gcvh'],
>>>>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>>>>> +  },
>>>>>   }
>>>>>     if 'qemu-system-riscv64' in emulators
>>>>> diff --git a/tests/tcg/riscv64/test-htval-zero.S b/tests/tcg/riscv64/test-htval-zero.S
>>>>> new file mode 100644
>>>>> index 0000000000..fd1f71e87d
>>>>> --- /dev/null
>>>>> +++ b/tests/tcg/riscv64/test-htval-zero.S
>>>>> @@ -0,0 +1,114 @@
>>>>> +/*
>>>>> + * Test that we're *not* setting htval/mtval2 on G-stage
>>>>> + * guest page faults.
>>>>> + *
>>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>>> + * SPDX-License-Identifier: GPL-2.0-or-later
>>>>> + */
>>>>> +
>>>>> +#define INST_GUEST_PAGE_FAULT    20
>>>>> +
>>>>> +#define hstatus_SPV    (1 << 7)
>>>>> +#define hstatus_SPP    (1 << 8)
>>>>> +
>>>>> +.option norvc
>>>>> +    .text
>>>>> +    .global _start
>>>>> +
>>>>> +_start:
>>>>> +    lla    t0, hs_trap
>>>>> +    csrw    stvec, t0
>>>>> +
>>>>> +    /* Allow S-mode access through PMP.  */
>>>>> +    li    t0, -1
>>>>> +    csrw    pmpaddr0, t0
>>>>> +    /* NAPOT, RWX.  */
>>>>> +    li    t0, 0x1f
>>>>> +    csrw    pmpcfg0, t0
>>>>> +
>>>>> +    /* Delegate faults to medeleg.  */
>>>>> +    li      t0, (1 << INST_GUEST_PAGE_FAULT)
>>>>> +    csrs    medeleg, t0
>>>>> +
>>>>> +    /*
>>>>> +     * Set a mock G-stage translation to an empty root page
>>>>> +     * table.  We want it to fault.
>>>>> +     */
>>>>> +    la    t0, gstage_root_pt
>>>>> +    /* PPN */
>>>>> +    srli    t0, t0, 12
>>>>> +    /* Sv39x4 (8) */
>>>>> +    li    t1, (8 << 60)
>>>>> +    or    t0, t0, t1
>>>>> +    csrw    hgatp, t0
>>>>> +    hfence.gvma
>>>>> +
>>>>> +    /* GVA == GPA.  */
>>>>> +    csrw    vsatp, zero
>>>>> +
>>>>> +    /*
>>>>> +     * hstatus_SPV so sret enters virt mode V=1
>>>>> +     * hstatus_SPP so sret enters VS-mode
>>>>> +     */
>>>>> +    li      t0, hstatus_SPV | hstatus_SPP
>>>>> +    csrs    hstatus, t0
>>>>> +
>>>>> +    lla      t0, vs_payload
>>>>> +    csrw    sepc, t0
>>>>> +
>>>>> +    sret
>>>>> +
>>>>> +vs_payload:
>>>>> +    /* This should trigger a guest-page fault.  */
>>>>> +    li      t0, 0x0
>>>>> +    ld      t1, 0(t0)
>>>>> +
>>>>> +hs_trap:
>>>>> +    csrr    s2, htval
>>>>> +    bnez    s2, _fail
>>>>> +
>>>>> +    li    a0, 0
>>>>> +    j    _exit
>>>>> +
>>>>> +_fail:
>>>>> +    li    a0, 1
>>>>> +    j    _exit
>>>>> +
>>>>> +trap:
>>>>> +    # Any trap is a fail code 1
>>>>> +    li    a0, 1
>>>>> +
>>>>> +# Exit code in a0
>>>>> +_exit:
>>>>> +    lla    a1, semiargs
>>>>> +    li    t0, 0x20026    # ADP_Stopped_ApplicationExit
>>>>> +    sd    t0, 0(a1)
>>>>> +    sd    a0, 8(a1)
>>>>> +    li    a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
>>>>> +
>>>>> +    # Semihosting call sequence
>>>>> +    .balign    16
>>>>> +    slli    zero, zero, 0x1f
>>>>> +    ebreak
>>>>> +    srai    zero, zero, 0x7
>>>>> +    j    .
>>>>> +
>>>>> +    .data
>>>>> +
>>>>> +    .balign    64
>>>>> +cbo_step:
>>>>> +    .word 0
>>>>> +buffer:
>>>>> +    .fill 64, 1, 0xa5
>>>>> +
>>>>> +    .balign    16
>>>>> +semiargs:
>>>>> +    .space    16
>>>>> +
>>>>> +
>>>>> +# Root G-stage page table (16 KiB aligned for Sv39x4, zero-initialized)
>>>>> +.section .bss
>>>>> +    .align 14
>>>>> +gstage_root_pt:
>>>>> +    .space 16384
>>>>> +
>>


