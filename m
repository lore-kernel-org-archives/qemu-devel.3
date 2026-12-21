Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF498606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwzKti4z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UvpUVjeB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfee2-0007AD-Hg; Mon, 21 Dec 2026 09:45:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedd-000790-Pz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:45:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedc-00051y-4U
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:45:21 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUuYP095554
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ws4pLSesWS9fFIs7nfeoUufeRZb+ToMtbE6IzvB9fFQ=; b=TwzKti4zM25WpQA9
 ncgoDWBWZmRmoEX+EZ4UunKwARzsVtf35dxK9jqG3D5A2k/CsjIQI2caJhUnlfdc
 K5dMuAHGGOXe8Q4iF1cf6CBitwUcqRAxil6eUPLSuOjW9Kr6PVYPwCpWoWGlkL31
 U2zumUvjwcBWuAF7mLFilz5WmiJGzf6fwj0xF9/3Ryx6mu/nwFsdEg4o/YKRF5mt
 zZVX515+/2jDhkO8Gjhk+Q3P70sekba5qu9rH9GjohfYX0ctGhBsx9uj31aj9swD
 kr62wy2MmXTeJb0hzh0sistpDXLDejAszikf/zasZVn/qVH4ynJiHDXPknu2hEX+
 JFoKjg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahm01-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:45:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5604a2e01a6so54150791cf.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797864318; x=1798469118; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ws4pLSesWS9fFIs7nfeoUufeRZb+ToMtbE6IzvB9fFQ=;
 b=UvpUVjeBIaTNgH/yABAmaUQ6Tzw9CYov62jXq4QG/u2Iv4d6QC5Y0bA9oFZYoARdrL
 Hyilpkn3+aNC+KEi+dmKjvqhXyI5tjfANw/yMmM8ZWwm0lJ2ZwWxUaanN0RE3D7MvG/m
 4Rynydm1nTZXhWq+FngvAzIUfSQau3BBQmh3lDTUi6qNu2F/5dfUElGUdSPQSrSYJd6I
 iAvlQWHPE6pacvo41Al72++oL39/D1za6w2axk7pOPIoXBdXcFHHYsTIOu1fAPJSypLJ
 pVUSyFCDY2lZ0Z2c6L64OtrIeqJOruPoesna5YQF1PPItcP/y7SkHPPALZXs/aVD+AX5
 Zwgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864318; x=1798469118;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ws4pLSesWS9fFIs7nfeoUufeRZb+ToMtbE6IzvB9fFQ=;
 b=zZRvfN7inwfshilyUlK0qjum+dDY3FJtz0RZpBw2zEExAp5oJmMZzOSeIOFcDRy2E6
 LkkcSdIQ1R8GB6o+BvTch0itaeFbeIQJOWHtJ0Z6CPoquTnXUZuP+jHZ+B0fH6g7J41S
 YtrzUy5KX3v5z7pa1/gOvHbNqcYY1ojMjA0Fdlkir5aL12LgfEFUCua76abxV1f7fQ7o
 XwwQCInzV0JeNc0TtFZ2uDR2BHmUFecg5IJ6NUDtGENIWRTMvpE6G15BN0NUExJJ7ZuC
 YROMYUKF0tW1UX9vJtTYL9ZMPbispoTmqtl6Io6S9iH3TyUvuAPCflUQH+wFRwczF7Z2
 50WA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgoK3SpmIAnbkKxeawJChyNpZmBFKj/osIGdRCJKdLyvqAU+qWUOj7fLJaD8T1qigVgbRY8+GhQUdX@nongnu.org
X-Gm-Message-State: AB4q+uGEstdTNEpx3LKUEnPTqM7PYbnikoqQO5DRUHxWyxNAGHhqmwvT
 o4dF0N8BzXW1Z57k9JPnVA+ktmL1LK2nKrjLLLOQa5VAQo1SKMFh2o/ofv/VMjGitrwP/gF/GqK
 cWJr/j2hOygIL30UtkCeeITR7NFsJs2ewQ3tH7d0UgmnXNvthqVhziQlWSg==
X-Gm-Gg: AZFdTZf5J3B5Cn8xfQIws6nc8qWh14O+bpvauUW7MYmeo7s57itbOnxn+ffYbaE1yH7
 AlahVNISMj+I2X5AxrtGu3+vdyoZWXeD5BxSlEiYgWJUPaw15GWeQiB3Xsr7T9ua4Gb2SgnHAKf
 Q0kbWL/pJR8ocILipvsU0tr1tTam6cr3fhtsZdo+VEcbE2b9edcPj8vqlLz7iH8UcZt4VidVUFc
 mL8ZQTgn0JNo0dMdG4C2rbJaSvenD1fz9ttmdV1R+VmBTJGjjWM1RKXU+hZHV3gN/QN9iUi29cq
 c2oftNeVe8aFDh6SNJErlCXHVHOe1RrK1+FyKuKFygKEvGxpLuryKw3AAz/UWfojV4C0IfKe8Fn
 +g63kIgkv/0Tut/tNzG5oeRAiarsLuGIupLwX5R0UXesc/vqFhznF4vBIETEhctcyco1HMsjqo3
 MAiJ7yEYvSYOF/PsLp0w==
X-Received: by 2002:ac8:5dc7:0:b0:55e:296a:d6df with SMTP id
 d75a77b69052e-5606a69590amr120225021cf.71.1797864318265; 
 Mon, 21 Dec 2026 06:45:18 -0800 (PST)
X-Received: by 2002:ac8:5dc7:0:b0:55e:296a:d6df with SMTP id
 d75a77b69052e-5606a69590amr120224271cf.71.1797864317563; 
 Mon, 21 Dec 2026 06:45:17 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm65542361cf.2.2026.12.21.06.45.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:45:16 -0800 (PST)
Message-ID: <92d5bad9-fd61-43ab-bca4-fbc8e96cc5a8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:14 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] hw/intc/riscv_aplic: constrain sourcecfg[i].SM
 write values
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
 <20261218202231.563025-2-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218202231.563025-2-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX2+kjXnSrhs/6
 GcbYzKGHi0rmwDViNTYQJ5203h6QI2H+2llrxbwZvFxt6iIaOQI7evMHiIBlIhFrFNgu4CgZ4zN
 l/Eu2eHau6swojbvlFa5z0+LOMbH9MQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXwalos0QTYfDI
 mq7nX7bs3/fMaMpE6Iz1Tb2beOPbw5qaYf2Z/0URAMvHMrYJhQ0WwkIEUPNLpchvgSbGEpBPeNl
 Owb7A70jJvf5MJVkzYGyI+WXjrfoWvVxwFN3MF82rr8g0xxjlAG7HtCcSU1qoMqbVGx83NURmPk
 s2R0ytwAMbhVCCiziGC01i1xNWWZQ0lJZopezRpZRAxP/oH0JHA5KlUvnEZ9o+tOxafOz3+hSPh
 v2c44ulxaW4wX/XePKcBSOtYUivgMSZzJyb15W+hfpGdPsv+2QvOXe7Zws4NKQP5JuXxG+fnVTR
 /oFt0MuKb5+cbLDW7Dzr957+aEB93WrxWCq7l0UZSIGoX0wA41KDfEIeuCFBfcS38/1xVH0tM3d
 7L35p3Ry0aR2kO1J4w+KEAP27sd9uo73DNt5sb6NjiA3kKwddTJvmL3WY7Nk0dows8UdV1WXHBn
 p/WemnYaICU4MMnWPJQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b293b7f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=khxIZtLS4KGQa7vliVoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: A03ApWoGcbU6lPuJkM0ZQEZxALTSCpyC
X-Proofpoint-ORIG-GUID: A03ApWoGcbU6lPuJkM0ZQEZxALTSCpyC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:22 PM, irtaza-10x wrote:
> The RISC-V AIA Specification states when sourcecfg.D = 0, sourcecfg.SM
> is defined as a 3 bit (2:0) WARL field. SM modes 2 and 3 are reserved
> (see Table 7 in AIA Spec).
> 
> Updated aplic_write to ignore writing sourcecfg[i].SM when sourcecfg[i].D
> is 0 and sourcecfg[i].SM is either 2 or 3. sourcecfg[i].SM falls back to
> SM 0 (Inactive). This fallback state was chosen because it is always
> supported for field SM.
> 
> Patch related to Gitlab issue #5183
> 
> Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/intc/riscv_aplic.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> index b29a22a455..b35dcf2fdd 100644
> --- a/hw/intc/riscv_aplic.c
> +++ b/hw/intc/riscv_aplic.c
> @@ -763,6 +763,13 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_CHILDIDX_MASK);
>           } else {
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_SM_MASK);
> +            /*
> +             * Writing reserved SM 2 and 3 when sourcecfg.D = 0 causes
> +             * sourcecfg[i].SM to fallback to inactive (SM = 0)
> +             */
> +            if (value == 2 || value == 3) {
> +                value = 0;
> +            }
>           }
>           aplic->sourcecfg[irq] = value;
>           if ((aplic->sourcecfg[irq] & APLIC_SOURCECFG_D) ||


