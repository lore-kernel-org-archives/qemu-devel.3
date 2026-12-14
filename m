Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67290606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WN+IgvAN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXqx2LNd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6ho-0001Ov-58; Mon, 14 Dec 2026 09:07:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd6hi-0001OB-AW
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:07:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd6hg-00045D-0C
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:07:02 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDk4lF2297944
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 14:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RRSAWVGVviexeBVLWAxX4BmVRGvVISThBnF/deBR2js=; b=WN+IgvANO4o/KWoj
 ac5ZGrQjkYsL9w92R6fbiM2/jepKqAul8Cn4Ihn13/Hz9fVDbh8gU0c3rdFON9ZC
 a9o3lGbsEl8rwhnD5F7FrzlVKgOkEZ2tO518msYvdXyoq58k7xT1x1b2WKpkuUr4
 nSQzR4dusew93BLDOkcRSpU4MP1hUwJ0wAhxCL2AflThzsc7waB5AGnm3GRAcq+X
 4CexccQ4eSFQ8RJzEDnUqaQPQrGECS+BvVCOfvdXroLdHeTP7okVH8TejbMWbvQh
 SPXu9d8LaNeQqmCidEeZ8ldOWIiHHTHL0DoAR9Y1xxKQdGHfUNHe6FHnG1my6Jfl
 05BLAg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu91g4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 14:06:57 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99077a0be0bso612121241.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 06:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797257217; x=1797862017; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RRSAWVGVviexeBVLWAxX4BmVRGvVISThBnF/deBR2js=;
 b=VXqx2LNdQr0KtPTiWDXy0Py1GL81dTl0lu5LCRrDN5wUZa4prFhquV+WaoE3IqXctP
 J5Wse2x0GxX+ORKu1K+55tnt1YN+aXudKMU2syRgP2wI3k0ma3yTfudXlR8w3Hwv+9Fv
 MAkQQOIvNNxc+rgViONSdAZDYqp4fusnPcKVvvQnNnAAWu2rJv57EJlZheFO0+fjew5M
 7a2lv4m+u4C/cKbGzdyvyiWi78KOkcKqGlz+2OM3TY3UHuXnQpgXq7sI39xU0Ihdfy4Q
 Gie9rjB+XcZDCjZL5wbP4+gzmzWUDnwcDtzNuwlUuEh+yoSopDhEzaVIWKLdpYwNlL5v
 Qnsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797257217; x=1797862017;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RRSAWVGVviexeBVLWAxX4BmVRGvVISThBnF/deBR2js=;
 b=gn8+EGw418z9Vo+EXOthpJtdfZ3L5zjE867dffcswJwgQlHj16scjMdVAPWIgaYd8z
 nRNcuLSbV8lML5XsBM+jRq6R9aolePhEUkz2boaxlwhIcd0kIX5IL5NcdCPcn1XclpQi
 sha9k2D8MNz1OZEnB1SBT8rpdEXRZ9Ts1V/+UWSBSWhTZl8DhhjJF4Y7+UAxTGF4vzvW
 pghHgbZ9xgEJ3o7MXgYRChBaeSp7Bm0enYWOcXlzPS1N2ePgn1wyEzsXBrlnERgKwqGN
 9En10FotzBisDgpPdQaQrQdYFDyZAFdyH/kDwqYIZlw2Tfs/KL+HzlElHaRGpAfK6YMp
 h4+w==
X-Forwarded-Encrypted: i=1;
 AL+hErH/D2JmVMsKa+ByWbdQD8Qj5tFdZ1NLHslo12jc/Z40wTvDNgPABrUAx6H8EelAzpCgDqcOF7tnlQYH@nongnu.org
X-Gm-Message-State: AB4q+uGwMFXXILoP+JY2iQ2RIMQyfTfbvGvEa7XmOSsc+8xfYHz4AZA2
 T9lHbSl5etMozfS9OVZ80PuAKnRw9r1LOE2lBY9bUzIlBegReVAr+kgtwdTOqA8L0KCHOgl26mf
 v3M9d6uPB5rT/3k1X8Fqqvd/mCWo5v1AqJTmwykO3FvXYhqS2kZQEoF6gfw==
X-Gm-Gg: AZFdTZfY27mEGwN5Uki2rfq3wJYAEaanoEipc3QVQS4noQH79IuizgXX1w2JHdVoQ5G
 tS9eZxPwVn94y4MudX4s+V39klfpMeZeQkWVX5P3GswWpDhkrpd9Zfuaom/XD/Tn4ZEGWmilWvA
 VvH0otEjKQZkCTN51Sz+Cr6KPUg/aK2RqVHrND5UfZEF74kvP/pg7UUdrnMgt9bWcOv9W9uVEIS
 5g8r9R7BFSdhAKAZul4wjhnc/QbvsEwvSdAkO3uioITZ60+p4EArWMyxEtQdSaSb227rqhq/2lt
 OQj+iKFoGy77KMcvEB6AVWg7cFfl9Rjcmz7b3JaB5J+fNZfOyfq6UKsXuN3cxH2MXZgvednAoF+
 gHSWSdbuFe1Rzh65OR90LJlOMLUBtxVO4spZr6mM5EVoMhWGaXrYOImmWU/P3WGKap7BW27ODIk
 DFa3lZR2yeJplQCoVm4DsbPhLR119RAJBWC9Fb4r5x
X-Received: by 2002:a05:6102:5090:b0:7d0:3ed0:c61d with SMTP id
 ada2fe7eead31-7db8dc6f5cdmr2687723137.2.1797257217229; 
 Mon, 14 Dec 2026 06:06:57 -0800 (PST)
X-Received: by 2002:a05:6102:5090:b0:7d0:3ed0:c61d with SMTP id
 ada2fe7eead31-7db8dc6f5cdmr2687643137.2.1797257216587; 
 Mon, 14 Dec 2026 06:06:56 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407c6e648sm36282276d6.38.2026.12.14.06.06.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 06:06:56 -0800 (PST)
Message-ID: <aa7b80f0-b55f-480a-ae8a-d97d0b4cec79@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:06:52 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/12] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
To: Alistair <alistair@alistair23.me>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
 <ce5f333a4ce6ffef08e68ab212dd5ddbed04cd49.camel@alistair23.me>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ce5f333a4ce6ffef08e68ab212dd5ddbed04cd49.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NiBTYWx0ZWRfX8tLFr7gkBckS
 hJtmhftt2UYm8nxJru8OlT/eFjvHBXIbSLSXjIXAfOeUD0fZocFwBkhdKnA5lyp5pdK/N9T9x3d
 vE5OHRVRzUiCe2e3YxH5Gqn7Ui9OPwWHwqiudPUXjA60+fFScToqljbqJPtF0suoEU4d6cg+zXV
 djpD3i6egCJigao+ygA8S8YSUibXiYZiwFkgipyQIj8Ff+NLXOGs86s2sse9zOMBKy256pusS00
 zL/pL2YV+6OLDLN/zdF9I9CfguQktVSCFXUAXmYu1BU7Mk1bFNy7JqozoppucFWoL8JzKamZfpW
 jrjIlxVjjbIVdiQnouXyGFOl1SkvUxKFgGNfBFUaQFST7LSdjQfgIagnlQto5bN/uHjC0PySIUT
 HoqJAYWByfHpC33UJW3ViDavhPgYIWBDUxv21VY90gWlYgbsnHbZMCmDsioFXqmCgdjp4lpHLQ0
 6dUqDibfdNvT4WzM+/A==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1ff802 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=PGuG28YGNuxEFHM5MagA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: J4GooVqaiV_5TId_3ir5kazvqnhiPQuu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NiBTYWx0ZWRfX9iQJ3lifz0LI
 HvXaXEWIce+WbuutumD762pgSMIJqUz4W3+qMlljEiX3lG/MuFdSW/g5XgEbMpANiBmfAytlKZZ
 plwKwARlFR6y7l2Mp+XR3yJKxQGonL4=
X-Proofpoint-GUID: J4GooVqaiV_5TId_3ir5kazvqnhiPQuu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140056
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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



On 12/10/2026 1:17 AM, Alistair wrote:
> On Wed, 2026-12-09 at 21:01 -0300, Daniel Henrique Barboza wrote:
>> We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
>> Filter them out right at the start of the function to avoid using
>> these
>> bits in the address calculation algorithm later on.
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
>> Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
>> Signed-off-by: Daniel Henrique Barboza
>> <daniel.barboza@oss.qualcomm.com>
>> ---
>>   target/riscv/tcg/pmp.c                    | 18 +++++-
>>   tests/tcg/riscv64/system/meson.build      |  5 ++
>>   tests/tcg/riscv64/test-pmpaddr-reserved.S | 72
>> +++++++++++++++++++++++
>>   3 files changed, 94 insertions(+), 1 deletion(-)
>>   create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
>>
>> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
>> index cdcdea64d8..b41ba9cc35 100644
>> --- a/target/riscv/tcg/pmp.c
>> +++ b/target/riscv/tcg/pmp.c
>> @@ -599,10 +599,26 @@ target_ulong pmpcfg_csr_read(CPURISCVState
>> *env, uint32_t reg_index)
>>   void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
>>                          target_ulong val)
>>   {
>> -    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
> 
> I do feel like we should trace the original value that is actually
> written

Fair enough.  I'll keep the trace in its original place.  Thanks,

Daniel

> 
> Alistair
> 
>>       bool is_next_cfg_tor = false;
>>       uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
>>   
>> +     /*
>> +      * For RV64, bits 54-63 of the address registers
>> +      * PMPAADDR(0-63) is a WARL zero field (priv spec,
>> +      * section "Physical Memory Protection CSRs").
>> +      *
>> +      * Similar to what we're doing in pmpaddr_csr_read() we need to
>> +      * check for TARGET_RISCV64 to avoid compiler warnings with
>> +      * the target_ulong 'val' being a 32 bit variable.
>> +      */
>> +#ifdef TARGET_RISCV64
>> +    if (riscv_cpu_mxl(env) == MXL_RV64) {
>> +        val &= PMPADDR_RV64_RWMASK;
>> +    }
>> +#endif
>> +
>> +    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
>> +
>>       if (addr_index < pmp_regions) {
>>           if (env->pmp_state.pmp[addr_index].addr_reg == val) {
>>               /* no change */
>> diff --git a/tests/tcg/riscv64/system/meson.build
>> b/tests/tcg/riscv64/system/meson.build
>> index 44b6994281..3eec2cc6d0 100644
>> --- a/tests/tcg/riscv64/system/meson.build
>> +++ b/tests/tcg/riscv64/system/meson.build
>> @@ -186,6 +186,11 @@ tests += {
>>       'cflags': cflags,
>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>     },
>> +
>> +  'test-pmpaddr-reserved.S': {
>> +    'cflags': cflags,
>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>> +  },
>>   }
>>   
>>   if 'qemu-system-riscv64' in emulators
>> diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S
>> b/tests/tcg/riscv64/test-pmpaddr-reserved.S
>> new file mode 100644
>> index 0000000000..d71ec95f4d
>> --- /dev/null
>> +++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
>> @@ -0,0 +1,72 @@
>> +/*
>> + * Test if reserved pmpaddr bits are zero on read and write.
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
>> subsidiaries.
>> + * SPDX-License-Identifier: GPL-2.0-or-later
>> + */
>> +
>> +.option norvc
>> +	.text
>> +	.global _start
>> +
>> +_start:
>> +	lla	t0, trap
>> +	csrw	mtvec, t0
>> +
>> +	la	x8, dpage
>> +
>> +        /* A=TOR, RWX */
>> +	li	t0, 0x0f
>> +	csrw	pmpcfg0, t0
>> +	srli	x9, x8, 2
>> +
>> +	/* Reserved bits [63:54].  */
>> +	li	t0, 0xffc0000000000000
>> +	or	x9, x9, t0
>> +	csrw	pmpaddr0, x9
>> +
>> +	csrr	t1, pmpaddr0
>> +	and	t1, t1, t0
>> +	bnez	t1, _fail
>> +
>> +	li	a0, 0
>> +	j	_exit
>> +
>> +_fail:
>> +	li	a0, 1
>> +	j	_exit
>> +
>> +trap:
>> +	# Any trap is a fail code 1
>> +	li	a0, 1
>> +
>> +# Exit code in a0
>> +_exit:
>> +	lla	a1, semiargs
>> +	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
>> +	sd	t0, 0(a1)
>> +	sd	a0, 8(a1)
>> +	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
>> +
>> +	# Semihosting call sequence
>> +	.balign	16
>> +	slli	zero, zero, 0x1f
>> +	ebreak
>> +	srai	zero, zero, 0x7
>> +	j	.
>> +
>> +	.data
>> +
>> +	.balign	64
>> +cbo_step:
>> +	.word 0
>> +buffer:
>> +	.fill 64, 1, 0xa5
>> +
>> +	.balign	16
>> +semiargs:
>> +	.space	16
>> +
>> +	.p2align 12
>> +dpage:
>> +	.fill 4096, 1, 0x5a


