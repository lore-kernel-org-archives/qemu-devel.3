Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76537606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CB58Jig9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f9KvZI7u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0d0-0005Kz-1W; Fri, 11 Dec 2026 08:25:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0cx-0005K0-KT
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:25:35 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0cv-0007O0-HG
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:25:35 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pDY72380378
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NaDiXBuvrQHOb4DVFR85bngtqG3sSFLs77wwQJf976Y=; b=CB58Jig9o/Dc1FbK
 uFEUw3DsSWTo15Shup96Cgnpvf7iViVJt4k8GJ8giH5O1zw77viaVwWy4EDK93iX
 94asnr9w4B06gVqhR8js9U9fH3OpLB8Y3wmR0H/PZU5qZ2G9ReY4FHL9ltJ0vgVW
 KIWgGBm5nGC2WfvHpx6wykkAukv5da1yp1ZNk/+O6DP8LpNKIHvbHlst4MBs0Q0s
 LN0rUgDl+mylhfkER2cwxzRdT+2GF+XOagJd4QKGm0yL4kP+NIMA6kSuXfQdmVvc
 I1hMnDpCqTVvoI0685JcNFmmCRhuICJZFFz5Z032YaiYuWS88aAzaZ6Xat5770Fq
 OYLMbw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbahs7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:25:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949dc497896so109889085a.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796995530; x=1797600330; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NaDiXBuvrQHOb4DVFR85bngtqG3sSFLs77wwQJf976Y=;
 b=f9KvZI7u+y8wsIT6Ww2F9Ixfg8bH9RXXJw/t0sc7YmBhy5nnDcAs9L5wOsqBH74ifK
 XJH8Qe+Ae87suEwqbDYQWmSJKujH90euIM6Kxcb1YCvNxhmEZ1defxMYi14mI5nYg9Ky
 lCp6LxdbHmTXGn5eqBufuV2pW9aqgWsOGU3+5TN5fU4+o+WWlQc+nw7JrfmCtx6yapXh
 bDLj6tCEfscjRfYZm/LBgGIuZHi/c6xwIHW7FMMn48hQ+ODFN4rAlRsIUj/Oqr6mnnZr
 LtX8feRSWe9UrJjEQz3dz1hcLfIEPtDl8NI68oLzPuk3o40Krd9DsIa9CnnBG5rgHUEz
 b5mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995530; x=1797600330;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NaDiXBuvrQHOb4DVFR85bngtqG3sSFLs77wwQJf976Y=;
 b=Cyd6/7/03btgZNqTmRrP1Yl+EQTqbHmlpZ14Mxzz1UX/P/mQGFYAjbAxnlAKfd1lKQ
 vCxZu77P9JqJUmbGZthTZLnGq13gslapoBjZpqq21ExVgpiVnOPAQK00/h8kSKjrc7Rn
 ETm/lPWg6guh6Nf/ZavK6S6SwOfeNyf7ALC481FIkZ8pve0N+n2IYOeIYR+Wp2Nik05Q
 jVHjYZr4Z+7FBJyvisX4FEc7xez52F+6hpwj568dn2bOIiUwHkqEbYnW6ym6Q/3ErLbG
 Qph/EPXs+vt5QM1uTWgf0BvfNVkx1mZE9QvxoNwSlG69OQudXepfopVX+gowtvQtwrpf
 diBA==
X-Forwarded-Encrypted: i=1;
 AL+hErHV7KVrMxCw4JNPWoQyz3kvvfVencyrOAuO9hF4SEvtQSWt2RJXIhZP0F1RJBE9psdKSpVg0khRCPsm@nongnu.org
X-Gm-Message-State: APuU4Z+fcRBJumIZsdQS1HY3oOT7tDZk7mJkQCc3pCkTuKvQimpTDNF4
 9JWhBRRfLZuoFZuN0hXOkitzDF7e+6gp6THeVuI363chp4mg4fikK4ukJ3j4I01qe1w6YkfuiXz
 55PV5+ukODmf2FpylOGxOA50H8lpfLCnGBwOFUF0v38DDb99txpJbxu0yPw==
X-Gm-Gg: AZFdTZfA7y3c0pUonUorcOUVRTNEDXQxQlDcTBjSSLB0rv7otKWmxXY2vGGTwbZQ/Gp
 4+hkitNDNfE/ifS9u8Bj5izuhysHhfSX2yJUdSikQGb+8xprfzg5L9CJsEU/BvRDTdxFtVZd6rJ
 6LCgEpcXxiFnvk2sU22e64mEAxgVRuA2swiUHq/L6upLx1P33HNT94qzTENXWDvrm0SILTuCf2H
 N+PftJh7nuDCxDQE9c9qBubh2JMlXxCGM84zgI9zs93G54fgI8SJxS6544DOReweVZSeGeSC5An
 vCXCoaOSLVhfF5zLjEBfoyjEqwsnNg5s2LY3MogzZ+ljcboWTPpDtMMXrHJRukBsFqbguQXlTk+
 sL6Xv47jNUdsrnRBv73FWI8+tO9ANODpkxjSltIihaFCTPUmhvUhpymWF+qutHp5NzVeOIrupJN
 RlWBmpTQzf4g==
X-Received: by 2002:a05:620a:2908:b0:939:2d77:d6a8 with SMTP id
 af79cd13be357-94ae6e536b6mr374135685a.34.1796995530145; 
 Fri, 11 Dec 2026 05:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:2908:b0:939:2d77:d6a8 with SMTP id
 af79cd13be357-94ae6e536b6mr374129885a.34.1796995529565; 
 Fri, 11 Dec 2026 05:25:29 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c16d85sm233515785a.30.2026.12.11.05.25.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:25:28 -0800 (PST)
Message-ID: <69e46408-8238-4a8b-a937-d385a8341db6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:25:25 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] target/riscv: Write zero into mtinst/htinst for
 SSAMOSWAP faults
To: =?UTF-8?B?QWx2aW4gQ2hlLUNoaWEgQ2hhbmco5by15ZOy5ZiJKQ==?=
 <alvinga@andestech.com>, "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "alistair.francis@wdc.com" <alistair.francis@wdc.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>,
 "chao.liu@processmission.com" <chao.liu@processmission.com>
References: <20261117132638.1452474-1-alvinga@andestech.com>
 <20261117132638.1452474-2-alvinga@andestech.com>
 <177600b6-c65b-4dba-ae3b-44e7e32cea96@oss.qualcomm.com>
 <SEYPR03MB67004C961696BA26D77175E6A84C2@SEYPR03MB6700.apcprd03.prod.outlook.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <SEYPR03MB67004C961696BA26D77175E6A84C2@SEYPR03MB6700.apcprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXwtmKnpebW2vd
 JcoStnUfC6KeW6NbQMt5Xky9kvkfeQUNpSBuS90qwV3QX0GdIT8OF9hJ48fuIC5jX1rU+wNifNI
 heY8F5weR0UCj+15xNi8xmlR+cLEWRk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX5q6OHyq0e91U
 a2Iuj3vQ2tuSMgq4egKgJ0XB7rw2gxRBMDZ1k3jVFg/ZxN7kXET032VRp/IH63WNb/eqIymseS9
 yeoSITuIEDP9CiqI0pX7ChtpbrgxQ5bkZwfHNCao6ItvUfNwznOOmTQMKGQiUA0LkHAr4hwyZBs
 +oa4X+QReYiOFznXUmEv9FBxGrIuBBiSQzxnCBYMNL9QDiKTCjeXSIKyYflI5b8krEvM/2uf8LJ
 8/yXoyzWrK7896vVU3YXppG7zs8bcVb8/WH9Ayk90xX56888yM7pf57g+acax7SAVUqRc0ZVxOl
 ADHcCVeA9QtJkP38Z0I9Trg9tr7zHHPZYkPaGSp9N+kUv2tCRYpeojgDTaR89LdO9WuXKhWTnr4
 ukzD3iTv+FoMNbDSno/M9SgDsnYatMyUARu8w+B3Ea4aAE/Qm0uUxwH8xH3ql3gPK5R4ZwrO9Eq
 TNO4XL62/AK8KD+j5HQ==
X-Proofpoint-ORIG-GUID: 8TJL50j2Vm7G64NhFnSKHP2JH3s1V_JT
X-Proofpoint-GUID: 8TJL50j2Vm7G64NhFnSKHP2JH3s1V_JT
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf9cb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NEAV23lmAAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=ZT-azI6cAAAA:8
 a=69wJf7TsAAAA:8 a=JF9118EUAAAA:8 a=pGLkceISAAAA:8 a=SRrdq9N9AAAA:8
 a=FRSEYCzRAAAA:8 a=iPBl-b0A_zdRympMRuoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=MMnepr4wVL9Sz6vaZzge:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 12:31 AM, Alvin Che-Chia Chang(張哲嘉) wrote:
> Hi,
> 
> I found https://github.com/riscv/riscv-isa-manual/pull/3601 which indicates SSAMOSWAP has a transformation.
> If that's true, we should drop this commit: [PATCH v1 1/2] target/riscv: Write zero into mtinst/htinst for SSAMOSWAP faults

Hmm really?  But this commit is fixing a bug:

https://gitlab.com/qemu-project/qemu/-/issues/4721

Does this means that the bug is now invalid?  If that's the case can you
please post a comment in the bug?


Patch 2/2 is still applicable, I take?


Thanks,
Daniel

> 
> 
> Regards,
> Alvin
> 
>> -----Original Message-----
>> From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>> Sent: Tuesday, November 24, 2026 1:01 AM
>> To: Alvin Che-Chia Chang(張哲嘉) <alvinga@andestech.com>;
>> qemu-riscv@nongnu.org; qemu-devel@nongnu.org
>> Cc: alistair.francis@wdc.com; liwei1518@gmail.com;
>> zhiwei_liu@linux.alibaba.com; chao.liu@processmission.com
>> Subject: Re: [PATCH v1 1/2] target/riscv: Write zero into mtinst/htinst for
>> SSAMOSWAP faults
>>
>> [EXTERNAL MAIL]
>>
>> On 11/17/2026 10:26 AM, Alvin Chang wrote:
>>> The privileged spec defines transformed instructions for standard AMO
>>> instructions which do not include SSAMOSWAP. The spec also says: "If a
>>> synchronous trap occurs for a standard instruction for which no
>>> transformation has been defined, the trap instruction register shall
>>> be written with zero".
>>>
>>> So mtinst and htinst should be zero for SSAMOSWAP faults. The previous
>>> implementation only compares opcode which is not enough to distinguish
>>> SSAMOSWAP from standard AMO instructions. This commit further
>> compares
>>> it with funct5.
>>>
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4721
>>> Fixes: f06bfe3dc38c ("target/riscv: implement zicfiss instructions")
>>> Signed-off-by: Alvin Chang <alvinga@andestech.com>
>>> ---
>>
>>
>> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>>
>>>    target/riscv/instmap.h        | 2 ++
>>>    target/riscv/tcg/cpu_helper.c | 9 ++++++---
>>>    2 files changed, 8 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/target/riscv/instmap.h b/target/riscv/instmap.h index
>>> f877530576..bddcf313df 100644
>>> --- a/target/riscv/instmap.h
>>> +++ b/target/riscv/instmap.h
>>> @@ -165,6 +165,8 @@ enum {
>>>        OPC_RISC_AMOMAX      = OPC_RISC_ATOMIC | (0x14 << 27),
>>>        OPC_RISC_AMOMINU     = OPC_RISC_ATOMIC | (0x18 << 27),
>>>        OPC_RISC_AMOMAXU     = OPC_RISC_ATOMIC | (0x1C << 27),
>>> +
>>> +    OPC_RISC_SSAMOSWAP   = OPC_RISC_ATOMIC | (0x09 << 27),
>>>    };
>>>
>>>    #define MASK_OP_SYSTEM(op)   (MASK_OP_MAJOR(op) | (op & (0x7
>> << 12)))
>>> diff --git a/target/riscv/tcg/cpu_helper.c
>>> b/target/riscv/tcg/cpu_helper.c index 58e98e975c..94e385261b 100644
>>> --- a/target/riscv/tcg/cpu_helper.c
>>> +++ b/target/riscv/tcg/cpu_helper.c
>>> @@ -2078,9 +2078,12 @@ static target_ulong
>> riscv_transformed_insn(CPURISCVState *env,
>>>            /* Transform 32bit (or wider) instructions */
>>>            switch (MASK_OP_MAJOR(insn)) {
>>>            case OPC_RISC_ATOMIC:
>>> -            xinsn = insn;
>>> -            access_rs1 = GET_RS1(insn);
>>> -            access_size = 1 << GET_FUNCT3(insn);
>>> +            /* Exclude SSAMOSWAP.W and SSAMOSWAP.D */
>>> +            if (MASK_OP_ATOMIC_NO_AQ_RL_SZ(insn) !=
>> OPC_RISC_SSAMOSWAP) {
>>> +                xinsn = insn;
>>> +                access_rs1 = GET_RS1(insn);
>>> +                access_size = 1 << GET_FUNCT3(insn);
>>> +            }
>>>                break;
>>>            case OPC_RISC_LOAD:
>>>            case OPC_RISC_FP_LOAD:
> 
> CONFIDENTIALITY NOTICE:
> 
> This e-mail (and its attachments) may contain confidential and legally privileged information or information protected from disclosure. If you are not the intended recipient, you are hereby notified that any disclosure, copying, distribution, or use of the information contained herein is strictly prohibited. In this case, please immediately notify the sender by return e-mail, delete the message (and any accompanying documents) and destroy all printed hard copies. Thank you for your cooperation.
> 
> Copyright ANDES TECHNOLOGY CORPORATION - All Rights Reserved.


