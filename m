Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933F606A680
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m9UIDEiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9VsPjHu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWZB-0002E5-SP; Fri, 18 Dec 2026 06:56:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWYy-00026H-WB
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:55:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWYt-0006ul-62
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:55:51 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfmFF3727560
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:55:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=; b=m9UIDEiWm+EIVOxS
 1wR3BILVusZWgMORpmkO1vOaJ+yK4o5OzQwc06o2gqlbKAUMMRotRVqVo2e+loPZ
 LDgve/Q6szznAVW5mrHF8+ggZKXd7jBcB4L+E+NrASuPSoZqLG1CpuqbTN+tRpUf
 Jjy7ATA880ma/6BXF6kpZm9w9dB+hMrKZ6n8CT3D+M62c+WMXFIVejMiGnM3hluC
 e9BCrn847eoeNyLV1Uv1o3Tm5Vkh+a5s4ProKx2Jovk4mMOtiPqkMTRCwzt9AlOL
 UIN2Q5JwlHCaDYxJFqvxQ9iX2D9ELTHvFXAlLTRAd3Tz2amru/RFuTG8zcaYybF2
 tcbskw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea99yg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:55:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9496ff065bcso295083185a.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594943; x=1798199743; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=;
 b=U9VsPjHuL+zTydq9u2ky3Q4HT9yhXuekTX4ncqf4CKKNSEQnxBG/2iWJC7pYs9gEkm
 JXaq6usKS+c12QkduP6C6DOE3o+Yi+/dLnJNe5Ta+5KXsC1emFRBW6IswwScd4AZwS9a
 iWbTjEn0pDe++EaarOV0M23wV5Uso8+20jf203dQt6V8ja553SYP3UlSd+Ru6TZtElMr
 xr//Er8q2tOHR+nt84CHdSXK2mm+tEohYJpxtefD5EF/ag76FMqCzm7Lgs1AwPD39NZQ
 ZdJ1E3LMvC3tbj9777YwJVDAT2R5PwOpnGm9tAmSnU+nTrAxmex7TadkC3ggiwfLSkCe
 fp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594943; x=1798199743;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/jwSqVbVKzAJAuXcjG4XmiHvPzbWsavnv9GMfQrD5Q=;
 b=Z2oLkhdlY+OiFin3hisZGIKwVPDCVTw19fSA2v3USybLUfKzyn2wxTwX8oLwkwHQkA
 omEUn8REA0W6XOsnthrl8KwxtFC6IirKLuEL9Jo0K3i5yX0yeIXfdj0p85e1/D+J1mBa
 ki0FzxPNUdxBa+CJrKpQBL+nbBzftQzk6OE3W4cZryuWyAkr9Q2Fu8sFJWbm9lxh9DZK
 wyibaGHZdwUpubZghz9kbFvzYpdNHMjbM8BnJbOV3G71VT4kRpoyKYCpk9+drG5d6R1k
 ztuzcyVwjf+FxLl227Bn4ku8luq7bFUjRPtnach+3Zf1fSTSt5AOLvz7NijXW/0A6Yeq
 afdg==
X-Forwarded-Encrypted: i=1;
 AL+hErEgly9LlUaRwt4DAPl4P/EB8LovVjMs2m9MW1Jx98eQiHeuiQwVDIakPVAJ1ypOquI/ElPKVg2H4h+n@nongnu.org
X-Gm-Message-State: AB4q+uGPGZq516POyAxw2V+Q1IDTlNjq3T4a87kmuAQud9iAQNKHk/Ke
 CqfbAAErLHM7Ds27puVwU6/nxL9x3Ha+V9nEjO2KhOwttaUHVEtdRNU6N7lqxoRA6fjliTBqvsK
 a795npeV90pCmMqnSuZrbwKWP9Jgjlbpi3qQ6aGn/ctgkPBjvTT8GUzIZrQ==
X-Gm-Gg: AZFdTZct0Nd+ewt/3219tATjI78Hc++Xe0I97ZBfjtpYIDPHzdMZNf0ErDBEJcNeX62
 ypXN4ijTHlUNsrummUd9UR4l6X8zj2KABQ7GL8eI8lcEw1z3CbUgdqM9B5VC6syYzg45+0wy43t
 CMoaT1+6o244lUhUVbmrtd6jbQGpoevSCiYd8tPcG5JSySmZDZfjvLxD26Wj/uuxmG8ZipvUp/I
 69e3svToTdIaB9IDpm4Begk/338c5f7bKtJcXMJNevmti9VQKnuMEPyZEfD2LyRvPvW7gsNPa6Z
 dRoaLTRZi9DDeg9bbIPqLh3S446K6SA43FJ9BBzcHG3fq5zPep5D36m2Jqckn6/Rj+mSLjkwJj0
 lElKVROJ1HJ213cZH/3RT6YxwjQ2shJbxZ1xXsROf1ebumbt7J7Lq0COyKYz9OXnkr/F0cAJlV8
 N062z9gfNyZZr4efwuGq/1F9mOAQG5baxRcAmqMoYiLQ8opAP5UYk=
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id
 af79cd13be357-9504e682f7emr374891885a.51.1797594943006; 
 Fri, 18 Dec 2026 03:55:43 -0800 (PST)
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id
 af79cd13be357-9504e682f7emr374889185a.51.1797594942463; 
 Fri, 18 Dec 2026 03:55:42 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm67820826d6.42.2026.12.18.03.55.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:55:41 -0800 (PST)
Message-ID: <22ff509c-74fe-4ab5-8ffd-9dbd53204f71@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:55:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
To: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-stable@nongnu.org, visitorckw@gmail.com,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
References: <20261216100855.34564-1-munkhuu0825@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216100855.34564-1-munkhuu0825@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwWDA2+RsY7HU
 E6kpHH4hryqbS1Rxt4wOkLgaqxlf0taEzJSDUZsH0V7YqjDhiDhcnttmL5x7lkyV/5v1x821L9q
 uHNb3lmMIrK3mTT6wqjQYSaZKFABL5NiG2PKg8niu37+q0l8+J41axh69gw7Ogi//7+xnVflYiU
 KGeZ0wFI0qfb2+XttJlsapUrwyrPWgef0QjS9x0/4cJ7SGm2hL7SzH+cOExVz1alAYZjED8MW2B
 RKQZfIeCJzZXXlgiSHziNlOHlyIMU7W2UCAxdSI/A14kTxvzsM5X8L1SHbVn63Qj/yFkUrDvNOL
 UDh86kEpJrZwzuNY8CbTAavxyT9De1MCuptlD9fb7xfEazXQM0fs/NASBrJIJdOGb13e9RMk6kt
 OKLUGXHSoNCwvOm6If2+XSgn3R3WI1ml1DC7P42+FB4ToVUZWsHClR+mfRDcK5EjS8ckmZsOHfe
 9po9BeY38rw0Xt5wBGA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f40 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=9AdMxfjQAAAA:20 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=se7xGl0W4ZZOlFkIuI4A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: 3DI6R0NKbfapP7_xg90oagAIPfebP0bu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX97kpx0zGQ/Tc
 /oqQ1eZ8U9QO84bmuCQJ8j7NYW0sQ7bN89VRQtf5YqA+tiUBmXMGiLYoAqOsGoswmf45F6wEEHR
 iOdgc6Yn0WvNw57hrpQh3w7lbBs0KvY=
X-Proofpoint-GUID: 3DI6R0NKbfapP7_xg90oagAIPfebP0bu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 7:08 AM, Munkhbaatar Enkhbaatar wrote:
> While looking into the implementation of Milk-V Duo I found that its
> timebase frequency 10MHz does not match the Linux timebase frequency
> 25MHz.
> 
> https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi
> 
> Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
> Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/cv1800b.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
> index 9386c40de8..7fd971966d 100644
> --- a/hw/riscv/cv1800b.c
> +++ b/hw/riscv/cv1800b.c
> @@ -19,6 +19,8 @@
>   #include "hw/sd/sdhci.h"
>   #include "hw/misc/unimp.h"
>   
> +#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
> +
>   const MemMapEntry cv1800b_memmap[] = {
>       [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
>       [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
> @@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
>                                  RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
>                                  0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
>                                  RISCV_ACLINT_DEFAULT_MTIME,
> -                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
> +                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
>   
>       plic_hart_config = riscv_plic_hart_config_string(num_harts);
>       s->plic = sifive_plic_create(


