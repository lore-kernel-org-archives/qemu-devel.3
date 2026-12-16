Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C63606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UjIyceAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6nnyJZF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnVS-0005OM-6h; Wed, 16 Dec 2026 06:49:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVQ-0005MT-SS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:49:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVP-0007hU-8y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:49:12 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb1vC1448887
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=; b=UjIyceAkG0DTb9iv
 oEGkSs2DutLPNIVr1yM/ImEUAvXPLTNFrH0MiOh19mYZPYalrEiMrRSuX5rgc4hK
 FW6rKsQjEoWkcjbss2Z4jkMBesGI6rElh93T1xBkfLIVyzCr0+TammkmvuagP0Je
 DV6VYvPZ1SJC4xl3HARUEuCabO+Jd4pEF4zD4YfQZY/ipgvkDFLqGoid5ci0uF72
 C65kliFMuAfPiECkkKUh8bf5Ytl2DvZ92YT2JkoVavFSUkFBSG5Nj3gUTsWZrG1i
 Czg2NE1FSoK7OwdavG6WEA5KBIKpx+8mVF828KUPRYDSUAp5AQZpcqO1gr596J3b
 4d1YsQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse706a8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:49:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b03c45677so368935885a.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 03:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797421749; x=1798026549; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=;
 b=F6nnyJZFXRgJbwnl0MRr4b6oa0+Fh0ZAnxvYwOEeyIGxi87P09MWw7RUv3tCv0fHcN
 6wKYqvKGouU3N1YFqM5FUKiKTHdfqnKLgU0w65WYJZjT01Rsyir8xBQLsLwP/Uj+z0Ni
 1RzloRigSYN+aWG3CBFrsv+GjCvwxBJB1fn9AikbeIWqh+i6Uo/uJMAQuh2t1e8B1fyn
 O2wZdWe3ey62zxStBmqnGviyDe3lH7zNDAp2F6JJf6sne+2W91d55PKGeHcjgbmfHLvU
 fviuszpQGmAOMh3GxabOOJnz6c3TlWyTehZfSlRGNGHDrCvg/8BzNaBuFe2kgLf0YBXX
 joeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421749; x=1798026549;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=;
 b=m3nDodmiBGuAT5VqU2CAeT7Nm2Xopt9oFMHyheaBJheEghK6aiCk38sPUXYqBDCH4c
 UEJMYhC81+BKRhbkr5VXrYsX6rMRhSOJNLwYOAn+CiVLPPuXyjjbl3zxaMNm8fBY1tqL
 HkMvLXniuOi0706EgK9sXWJeCVojjrGmneBdZvyHr4QHMivYRHBSTZaoL7VJ2K7Egq4+
 ML4oi6j5igB376oV998+620QDSEC2NqJz3izy0Qp1gQnfvL48fcq5S1NkQpHrQmQr3Rl
 CAKAurKZW9v3WN7IfG3UJRXt/VpnS7nNzAQHmeDXn2tIX60ISqJkvJ3xZKJ1FxdFdW11
 JgMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSKMPQ+4s7BEm5J36t7C3Mc1FtV29Irn0kKZCqbVMqRtNDjI8lEExd3CwkwuinbR1IpG2wDelW5es3@nongnu.org
X-Gm-Message-State: AB4q+uES2I6tqljVz54NmC7cnK8R1FBBjz89TrK3lUA82K4t+eL7SkqN
 KOD0V+5DVqREwaIIomdhQ87y2gDaRIqIArJS3QBRZn53TPf/Bx1FQad+W0/rERd+UxURREkphfD
 5nJ8RJ0WTrFb/b3Y+u1sjU3VguFV09elxG43YTXL46VgPFMQ81IaS7kr5Ig==
X-Gm-Gg: AZFdTZdVTPe2UZYVPP5JYC5HwEc3/BZORpcn9XC+K3hPN9dbH9w94UEdXqXzBX57ioR
 D9bHjjKnoV3PK4YBLup9OJrUA3nxJ3Jz4qOcsUQLkmTrc921eCVqMbCJ1j6kZqCvG0njB/MIP7B
 O8YuDXn8deVbbLy4C+6YoxJf010hbTM0gSp0tln4TXOeoFXgnBKPEFLKOOnW3X0JrU6mfR8Sfpz
 tK9v8YmNTxJV8Zd2MdlDoUP74z64U8gPP0M8tv6GSJd/lheCwTB5RD3TI4Ts/KhRgDbOtoOvLMm
 pxtxwRTLGZbHoc3IscmBvAGTzhrTMmjZk2mxRLQPdT9A3LCafWl4q71Kfhx905fFIiBCn48AqvX
 K6q7sDzYLKS/DRsr4iiyxhjs9MjSzThTE7HkYFgpPvz0aFDYqCTPUOH5tH2XBIsW0EIp0okQPsv
 h5siHpHG57uMXw4/BFubSorr9GUOdHSLAHwgWx4evY2rFSC3thCZc=
X-Received: by 2002:a05:620a:6910:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94d810dd674mr289780385a.81.1797421749272; 
 Wed, 16 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94d810dd674mr289776685a.81.1797421748683; 
 Wed, 16 Dec 2026 03:49:08 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94e0e13d19bsm37671985a.38.2026.12.16.03.49.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:49:08 -0800 (PST)
Message-ID: <0ccf24e4-bb51-448c-a85c-be656a5907d2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 08:49:05 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: Add a sc.w and lr.w test case
To: alistair23@gmail.com, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
References: <20261216052759.902340-1-alistair.francis@wdc.com>
 <20261216052759.902340-3-alistair.francis@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216052759.902340-3-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX/MVgVeaLEH3I
 LBtPdsCaCG9qOIVOWo5FLZRKXjuoUL6jOe08fNl/Vl4DMOmZSIgcsm+IY4wMtY6FmxHdSgzH1Df
 9vFJUMR5gKRMlTBqqE7SG2AcSJZjg/A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX/wDsQA1BJ8NV
 IHcbjKMGSXBEIekGVuf6h2NrjwfdasVZwxYgsDntAJ7VNEoYY3AsiJS4eB6ZrVXgoIqjg2i7wvt
 1OlNyEDudpYD3thoAED0uTokhzFLzAUFfRPtaLa7CkbgvHOiGOsveMWeXWMDh94fNrYHG3HEmSw
 lHOcMA3224NREb5v+reMfazmjte9SNBXlVGJBTcr9H705xpQ+lLZG/D/dMRm/d8wmTYhH9rf90q
 ZIYq1CqUs7ANUC9/tkBLUd7pphHIX91crZSt9WEWEGnQIiTfApDf2cVB/rlrCGdl5tAhMNqR7Ag
 vkNiEx0EDec7ptATG3Da8Ccz1+rXd0JJxBRhIeEeVfN7cutds9sflL0Gy168SlNqMTW7Yej8f10
 FrYKl/iHrl8J5/PU/R8CA8u50DdZ/H/BMLrZB7gFXI0mL9p17tscg75BwB0dmNDtMouSL7ZkmzI
 gqYDTVkbCjfnvcC9U7w==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227ab5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8 a=6dqkMxcxVDHQvrwgoecA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: ymYTJuUahs4puy4a72Vcp0Szw8RSx6iW
X-Proofpoint-GUID: ymYTJuUahs4puy4a72Vcp0Szw8RSx6iW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 2:27 AM, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
> 
> This adds a test case to ensure sc.w and lr.w generate the correct
> faults.
> 
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build |  5 ++
>   tests/tcg/riscv64/test-sc-w-traps.S  | 80 ++++++++++++++++++++++++++++
>   2 files changed, 85 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a07..4980e2ebf752 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests += {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
>     },
> +
> +  'test-sc-w-traps.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>   }
>   
>   if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-sc-w-traps.S b/tests/tcg/riscv64/test-sc-w-traps.S
> new file mode 100644
> index 000000000000..53816b83ce9b
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-sc-w-traps.S
> @@ -0,0 +1,80 @@
> +/*
> + * Test that lr.w and sc.w correctly generate faults.
> + * Derived from Gitlab 4100.
> + *
> + * Copyright (c) 2026 Western Digital
> + * Author:  Alistair Francis <alistair.francis@wdc.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.option norvc
> +	.text
> +	.global _start
> +
> +_start:
> +	lla	t0, trap_load_fault
> +	csrw	mtvec, t0
> +
> +	li	x8, 0x100
> +	li	x15, 0xADDEDCAB
> +	li	x14, 0xBAD
> +
> +	lr.w	x14, (x8)       # should raise load access fault
> +
> +_fail_load:
> +	li	a0, 1
> +	j	_exit
> +
> +	addi	x6, x0, -1107
> +
> +	lla	t0, trap_store_fault
> +	csrw	mtvec, t0
> +
> +	sc.w	x6, x15, (x8)   # should raise store/AMO access fault
> +
> +_fail_store:
> +	li	a0, 1
> +	j	_exit
> +
> +trap_load_fault:
> +	csrr	t0, mcause
> +	li	t1, 5		/* Load access fault. */
> +	bne	t0, t1, trap_fail
> +
> +	/* Skip next two instructions in _fail_load */
> +	csrr	t0, mepc
> +	addi	t0, t0, 12
> +	csrw	mepc, t0
> +	mret
> +
> +trap_store_fault:
> +	csrr	t0, mcause
> +	li	t1, 7		/* Store/AMO access fault. */
> +	bne	t0, t1, trap_fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +trap_fail:
> +	li	a0, 1
> +
> +# Exit code in a0
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
> +
> +	# Semihosting call sequence
> +.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	16
> +semiargs:
> +	.space	16


