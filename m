Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4BE606A332
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=neBg1sUc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak20U9mf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWSB-00062V-T5; Fri, 18 Dec 2026 06:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWSA-00061d-CT
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:48:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWS8-0004iu-BK
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:48:50 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg1vD1084150
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=; b=neBg1sUcr13afGC7
 zuq8iot5Ekq0jXL2lUUUWyQKZV31NqFPfWxyNGibvO+q6/Z9ysk+TViKniz8EwGD
 Pl8NdaIXxZOY+aiG15ycBMDshqqHwoc/kTwSMoTflWJJPyHbPXnzsVTCUYr5b1YV
 BmlGmdVsrYBN3E9odtzlQq28G36hrXj3uZeMaUZuMNnn6sTslIod/S0E9ZU9edX6
 +cpBR8A6qywqpx4y9lEbyfMLS9DvR9/y2CXEXH+t4xslVsWIt0yECPARhZuj5jpN
 aoCjqaL6L9kvzfZXaXUBS9VAg1r3f++3F4gja5rjh4qlJL+7mQSEprjh9eJGhrSw
 N7n+0w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbh2y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:48:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d322fbso297194485a.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594526; x=1798199326; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=;
 b=Ak20U9mf5HlWoBR0XknFxkkWESjosCLBBf+EDV6X3WTMmLIJS97cHhY93s0Y14Kq8a
 IKuQ0RdG9ne78xF3D764vWHZQ7V+Nyb/7zQjZz9qj2s6NCfcXhOT8W+BPFVRGeneo7ig
 bBqlWDaJIjIg5yE3hksjGn0Lm6hwbS2LLPQky1o0wR2KZGXn7hEqWt9fKxWNnHjDaB9J
 euKn5mWds2OtrxCcrtAyVVUa3z6q/2B/xS5GD+A4uvqJwFN/+KMm5RPHNoLPmuzz7Swx
 I9EwHBIrirgfozb2qYmctT+bamRVxVF5lDCtCO+6C/6FGBvLV5onyaCVYit/kSMocVwX
 NWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594526; x=1798199326;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=;
 b=MOqus395Vn51XQt3O+FGDcbZ7D/bD0/9Gofr38eg700cmpMrxg2S0mKE9E4ceDPcsR
 dVMLOT/kqW1jW2Lk9WdzMC6hdkNkeNrayjrDjrUZO8morIGUoW3uFTtsuYAOpOaWcK2C
 enKaeyV/6/TpJe661AMQg0WUmr680acXixS+7KoVnxCSOUIhd4HqKrAoE7+YqmZCwz7H
 Zp5875HIrXZRhC1dDBSX67xlzv+wHupVKpJk2o4Or4rZeHxDv6hHZIQeuGoAZi/9bhvk
 +CzPxhdS60XVPCVYchFDJwzOAeL4ej0sD14eWIMC70tw4J3a8cC/2lNcisGraYVE/kL1
 hXmw==
X-Gm-Message-State: AB4q+uG3axuE6d3wc7sL40Hqe+nYJLmq30D7th03TKUXnZZFJw+lqphy
 ZLCSfl05kRcqJmGNTGod9s78GTn2U6D0Ek8+rE5OGKAWkZHDjrKlhD6Z/g90boeKUtnZcgibNrh
 sTaZGr7DucM8G/5yndMTWhGi/uO003t+DTOVINibHe5GLAr+v4nu+itdfUbbV9DkhPg==
X-Gm-Gg: AZFdTZfqcWjnBsYkcRAoeJHlbAnAJmZ/iBieQ9ffXppEYpX2G5OrtpwfXVG/x9YBtHU
 5ebyqWEXc3GLF6OwODFWrkDrEGozVzAd5f9PzpI58xL/7U1yzwpPmjh7w6u2+YdqzyWUwOwCG+N
 C/iL15qIENfZ9RVnuqETZ+D/+fnQasxDySOstRB6ae0rTrpbmx9W/RpPBlVsJFeR437gI0juaMH
 0loN98WBpmghK8iFKe9XzqyjiEGjg3Kt1Xd1w2ZVJ1Y6ahx9JmXtOhagahwmwttSUOUB9BYysbS
 C25jX744CspNYsb7247kx8zNZFlLEXfL//a7bcOXNezlvNCly4TFzH2vEPQBHQ54KxsxMtgWH1J
 7lnIXyGnIyvRGpQ3j799XMh12jIxmDn6mhuUhYjqSnWxALzRjR6sVpwrHbLxe3cTonQEvpWWIlW
 P+WIE6lIPsIAaX2vMIENiwoHenFAwWqMoufWsux599bAZffScPXpM=
X-Received: by 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94f116217demr897333385a.34.1797594525812; 
 Fri, 18 Dec 2026 03:48:45 -0800 (PST)
X-Received: by 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94f116217demr897331185a.34.1797594525381; 
 Fri, 18 Dec 2026 03:48:45 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243d9de52asm57547676d6.36.2026.12.18.03.48.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:48:44 -0800 (PST)
Message-ID: <ded6fdbd-314f-4203-9a67-7e4a0002f295@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:48:40 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] target/riscv: Gitlab fixes super pack 2.0
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2p8W5EnYW6vk
 5wvQ8r5B6QfrNoiSPWZQZvATXd7zcXLnVVSsONqig4mbo3YT6vxE5M6jX7pevuduzh/E0qB8g3R
 XSIemEhf/ttvU9ZWWfiv+U0VgJZoooBqYoF8pOwqZ/vUCLEtidYvu/EKG8OHadGNfW6pUHb42f3
 aMVay3oPNy5zTyRu9MrWGBRuNxtpjxOpPkPZXQoSihfSksSmRzBJiLHNut0wrlMxuwks+PPtJKw
 ftU0pMDSba9YMH/A7sRGGvX0JFlL4gRzgsisD98f4qRZtxRF7axAI7fvRpMlTnllXHtb9NL24HR
 /CBrMOk5tASAD4/icyx+I8VNPydU3LMScy8n9EP0oaL9aZSyKj2/YsaHrywdXXL5Z2T0dmAZQNK
 LlyBrE206inANlhRTqVdbI4PJaKYh13+a64ofPbdkruZb8i6B2RgsfbxZUL0pI9D4+FmNu+EqIE
 BmVGbRcrNX3xDm2y1zg==
X-Proofpoint-ORIG-GUID: n0MLtqUs3MaHc7cyQ-K6Aih7OW2iBsP-
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251d9e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VrWp2L7k0lmEk8hSy-EA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX1rMK9ti3mzr9
 ZwbS9f4M6xii3EKM2IhAjIVLKZeP0SFEuvscE+bWOuVEzQoMTflw8konoQxY6SgrjqSl+1Hu5AT
 g3eClsZ6FIfPc+E9U5IwzDZeiYYESjA=
X-Proofpoint-GUID: n0MLtqUs3MaHc7cyQ-K6Aih7OW2iBsP-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Alistair, when you queue this up can you please also queue:

[PATCH v2] target/riscv: fix VS-mode sireg access to a counter exception

it is already acked.  The reason is that I have another fix train ready to go
that uses code from that patch.


Thanks,
Daniel


On 12/15/2026 9:39 PM, Daniel Henrique Barboza wrote:
> Hi,
> 
> In this version we removed references to AI model names from patches 9
> and 10.
> 
> No other changes made.  Patches based on alistair/riscv-to-apply.next.
> 
> Changes in v3:
> - patches 9, 10:
>    - do not mention AI model/brand in code and commit msg
> - v2 link: https://lore.kernel.org/qemu-devel/20261214162923.3653-1-daniel.barboza@oss.qualcomm.com/
> 
> Daniel Henrique Barboza (11):
>    target/riscv/csr.c: make htinst writable
>    target/riscv: do not write hstatus WPRI bits
>    target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
>    target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
>    target/riscv: remove fault_pte_addr from get_physical_address()
>    target/riscv: check excp_cause before using env->guest_phys_fault_addr
>    target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
>    target/riscv/tcg: use 'write_gva' to write mstatus.GVA
>    target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
>      traps
>    target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
>    target/riscv: accept zfh and zvfh for fli.h
> 
>   target/riscv/cpu_bits.h                       |  11 +-
>   target/riscv/tcg/cpu_helper.c                 |  84 ++++++----
>   target/riscv/tcg/csr.c                        |  30 ++--
>   target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
>   target/riscv/tcg/pmp.c                        |  31 ++++
>   tests/tcg/riscv64/system/meson.build          |  50 ++++++
>   tests/tcg/riscv64/test-fli.S                  |  89 +++++++++++
>   tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 ++++++++++++++
>   tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++
>   tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++
>   tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
>   tests/tcg/riscv64/test-htinst-w.S             |  54 +++++++
>   .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
>   tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 +++++++++++
>   tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 ++++++++++++++
>   tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 +++++++++
>   16 files changed, 1105 insertions(+), 48 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-fli.S
>   create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
>   create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
>   create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
>   create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
>   create mode 100644 tests/tcg/riscv64/test-htinst-w.S
>   create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
>   create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
>   create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
>   create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
> 


