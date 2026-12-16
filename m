Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5BF606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDyYvoFa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE48gL5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdnVI-0005Hj-UW; Wed, 16 Dec 2026 06:49:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVG-0005H8-QV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:49:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVE-0005Yy-8c
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:49:02 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbEgN3909874
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=; b=SDyYvoFafcMLV4yP
 32ugY+ILa/7/au6b17573J4rEF5Wra+S1cGaXrJfoC09vhAGwVdgCElUGmA+4pKL
 IXcBIWUL9KgrRvKvfwqXIhPVt3aZqHCkfr6rSI6GN/dekp1aI0PMgaiiD0T4l50m
 UylmQT7G1JCYphy+U5ShUPspBc41gRpUrXMErzFlmmb1t6cy7jW5p/p4B/1DYIXc
 S9Z6R1DvE3OO0ir7pwEi4LC9LMUVv0vFuifiZ7P4odbEsnoTFmvnhaSUyEihbRaW
 mosisnL55Irq4puPKbKvVn49TVCbOW45qVpGKa1qNyFB19QzU3+5T5YklAGAX1xl
 y5W35A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2hn0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:48:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923c287b30eso33460976d6.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 03:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797421737; x=1798026537; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=;
 b=TE48gL5FL2FRLaK73RMM4r8WrjFY4YmcfxF93STeqGAy+Ox8ridpjYf5PMEdEtBDdO
 Yjn48fcZjKqo88hO6KQioE6ZPRG4/8piAIvNHayexc3mbvGG+urlcW3PsruVHtXC5r4u
 p4SoUa1AbOIAkYU2wlZaMMPcjr2s5jvwcno2TLVQdVfREK9ex8Dh3WOQ+5R8YRDBRWgH
 4M/HeNcc8nyhdUNpC4CNovzXwp+vIsLxDHMei7ASRqzoNUV0dqpYs128o4U9d4iO4bGf
 fFBOSwdiRGzxJdJo01DYeylSigCWORbSj/paGNy1ZFn50A9LVMo8zqYTlL6XcbuPi+kg
 +BaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421737; x=1798026537;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=;
 b=uE832XzvNS/sFNgtRbZaLsUcVnrLA1PfTcurLfiR9Fut/APaGx2Q8A+y0uy/W4bx3z
 cIxJYBg9sd/keoLSOIk3/huU9mpEO8SAOkRdEAj3Dnu7KrgXJGPK6J3nyhu+LV9autk/
 SVSgTU7Qzn50r58irkrBrMBtnysCncMuzSS4h5SNwPAam48go8KxtrFtCC5lPx56eU3V
 n8O2OMI45QSBuHKtD35kn/15G/1z3lDkCb4QAR5kCnb23uHgAz8+PwNE3LRfUTyCj4P0
 6ZcaOyTdcWwP5qRqiGwuuqgrr3GFjLgqd5LbNUMya1x3cwglMrhO3CubH8pq5ZLvL8IK
 hBnA==
X-Forwarded-Encrypted: i=1;
 AL+hErERVucr1rMpQYAk+3LpNH4amiUDK52p6K/5L2DrLnv+xk8ST2okgJ8m3k2rFq1Kq9ajtwoJZrp0uhiA@nongnu.org
X-Gm-Message-State: AB4q+uEXzP1jr6FSVbYiQ2jdWH2/G+PxPWgwe0eS0jwV9e5tZYE53LGm
 NTnAkUOj7AiwhmOPLlEIU8Er88rMG05USoXearQk8Jfi63IRo9Yb9MeIsAn5XJAhXnWd+213N+q
 K5xOS0VWYwiUnf2aJZLvfoddOTZxsFf7xlyiOzMdr6EjgF8ZLiHlicWIpZw==
X-Gm-Gg: AZFdTZfwsg+vcJvWe+qrGdtAWBhZVhhPUYnifUADjUJ6Juby2jbQRA4NIg5AuvVRHrx
 p7t0cLEhtqDKrMhoN9thOscxea/2TV/Fwu5svHHUssugpmsxk/1lQpo1U8zTfI1bTJWIF3IF9Cu
 6VftzoDEfD+PVLIbyBc6ba04nmligMKDzUbVThM7gRoUojP9OdwcRoT1gTIIj+w4HUXDQeGmqTA
 Sp2PC6YBPPBF0e2ahH7XaNYZP1cwD2H+At39R++HgsaVuLQ+RHT5J+wu2X+q7Abyn3qLLvgkhAR
 73Xg7fbkrOoQmUDKyRBpBmp0wv7in1w/ZVF7UdBN1JQB+TYOc4QRJKIJSo62S3YCDM8JOUG4AV6
 WSjfdTjLMKwNecFmvylqnrhjTDy4TBrS06arl9ZBXWxerhpeuX0J4qq0/UpiyAHV+EAxzuZf7Vk
 q4H0dpt/Dt1zmPKSjLH/5EaGyNEDByZVgS46jy36asjjWW+1gyOYk=
X-Received: by 2002:a05:6214:46a0:b0:921:d9d3:8135 with SMTP id
 6a1803df08f44-9243668241cmr35645576d6.9.1797421736954; 
 Wed, 16 Dec 2026 03:48:56 -0800 (PST)
X-Received: by 2002:a05:6214:46a0:b0:921:d9d3:8135 with SMTP id
 6a1803df08f44-9243668241cmr35645316d6.9.1797421736479; 
 Wed, 16 Dec 2026 03:48:56 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924355bea5bsm17053856d6.4.2026.12.16.03.48.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:48:55 -0800 (PST)
Message-ID: <8e1def01-b5c8-4685-9cbd-835b90a6080f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 08:48:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: Generate access fault if sc comparison
 fails
To: alistair23@gmail.com, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: qemu-stable@nongnu.org
References: <20261216052759.902340-1-alistair.francis@wdc.com>
 <20261216052759.902340-2-alistair.francis@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216052759.902340-2-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SQxaU07Qvq3MPeCToOS3aLZdSPcYRF4c
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b227aaa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=JF9118EUAAAA:8 a=69wJf7TsAAAA:8
 a=EUspDBNiAAAA:8 a=72GHzkRuiaeA-LY5khEA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=xVlTc564ipvMDusKsbsT:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: SQxaU07Qvq3MPeCToOS3aLZdSPcYRF4c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX8/rO56+QXvZH
 aIh7Au585fi4LFl3GJTId/iYIJIzklZe6iYhFJg1AfktVfL8EsC6mN97H2fRhtrdv3SIXzYnBZb
 a4/84W3s86o54oT0+l7lF+Qe3TDRmvo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX/PCF1fp4sm3I
 40zYX4506XdZCS1yhBcTBlBNFVwl5+mxEw7r/DhvnjnqxfHiCpMbus/8WHvOBZcl/H+vWZJuAEH
 jlKwKak0MyecpfndfHcygPJx3e+iZAMvcm4ZA26fT/drlm7aTWy5jEuLlVPHkOLxpB1iDaYb56x
 9jzKhQmx+Z4ydFB5EMnKcf6h0MXlsIOpGyXqUq8BryJxnMDtJ0zfE265IvXyP7Ouyg9AmRqZh7M
 m8ctGvB9czkTsCwyDogpKeGAyow++3WKN9vMY74C5QYVa6qodvtwQVH+Ze0KNDON8M8OATylu4E
 vLaygETEYLN3oJ1xMmAqH6lLaQf9LHSDxaKf5JlZBcLcCxNSTZjBo3ciFr7pxIHE1LBhMkzr3Jc
 6+b0sELOCikPBjycmJLWUqBYABikZRdzQiTzL1JCTHmFgnjJVKasHZH3B7aML7qVw1M30x662dB
 G383mbL4g5nmf2t9Pgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046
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



On 12/16/2026 2:27 AM, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
> 
> This is the second attempt at fixing this. The previous commit tried to
> generate access faults, but didn't correctly handle TLB_MMIO. As pretty
> much the entire empty address space is system memory we didn't generate
> a fault if trying to access that, when we should be.
> 
> This second attempt fixes that by using probe_access_flags() and
> checking the return flags.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: d107b748072c ("target/riscv: Generate access fault if sc comparison fails")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4100
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/op_helper.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index db4cea326a0c..e9c0207e46d4 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -295,13 +295,23 @@ void HELPER(sc_probe_write)(CPURISCVState *env, target_ulong addr,
>   {
>       uintptr_t ra = GETPC();
>       int mmu_idx = riscv_env_mmu_index(env, false);
> +    void *phost;
> +    int ret;
>   
>       if (addr & (size - 1)) {
>           env->badaddr = addr;
>           riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ADDR_MIS, ra);
>       }
>   
> -    probe_write(env, addr, size, mmu_idx, ra);
> +    ret = probe_access_flags(env, addr, size, MMU_DATA_STORE,
> +                             mmu_idx, false, &phost, ra);
> +    if (ret & TLB_MMIO) {
> +        env->badaddr = addr;
> +        riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ACCESS_FAULT, ra);
> +    } else if (ret != TLB_INVALID_MASK) {
> +        /* Success: readable */
> +        return;
> +    }
>   }
>   
>   #ifndef CONFIG_USER_ONLY


