Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6648A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnaIjfvV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF/yoABi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6tz-00082W-9g; Fri, 11 Dec 2026 15:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tx-00081u-BE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:07:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tv-0001ng-BW
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:07:32 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7M5Q3532241
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:07:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=; b=mnaIjfvVV6+zSgPq
 i66kDtAZ+jzDcWl7sBXQILL/QM5oI53NF9y0Ptxf0snEpuec5rgX+75PaTn+/eCv
 2wC2O+ji9OjSrQmSy1FYy6x20CPPgzeTg8L9j508g2LRS5UivN2lsJ369eti+Z71
 sXF8oEsvOOMATOaoIq8kY1PBEjWFwjLCyeQoOmMjQnaInJQfKYbFh3Nvc2bnNCNw
 p0W2e7VGMcgf2SLRVNi+TOzqvd3ALbP2XoXfWUpQP2l3Heqday6ZYZ18fRiSeL9s
 WDxQ68eKVeatpNznrkvg4ZXlRGxmSqIe3otuVYr42uXmrgCdR+ZGogrCq/ZW98yr
 ZznsmA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4rjeq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:07:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5363763b556so19221351cf.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797019649; x=1797624449; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=;
 b=kF/yoABiqXuPWxPbfX4CzLFh9SDqLjmoofutzMk7qr6O0YVRjgzMZCbVETBNsF3vcM
 oIzKFqBT8xdSCAoeuPtXmHvnd85qdYQwnsLNQANdPGCxuLWwgZ5Per8+LHjwn0agQxjT
 kr0nsuVi8HZAxRIbWa4bCfMorHV9zFZjbUC9AJD3r1vWhH2Y6PMZM57n4jdGRmBZpeZa
 Gy00lrzsoVSXdz4FYsptr6n0D/GSvagcmunz8PDZo6s82zZ12KuqAXbbmr9QrkCvZWez
 kknqesL8NtnBtf9kOsPm/A4Fv1x166zGjoWaaT8D4wtrjVhf2wg/YbEUL8fVy2rpZb9J
 bQ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019649; x=1797624449;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=;
 b=IvZojBXi46Wzmh5u4QC157+UvG5Z+Eba+3EJjK5Pb5RVhyT9csBqXQD8t9a+bUfKTX
 zGSS3tZGMeqXqaggNUW9RyopDZrMKBJ9Caj2pfz4W2ZwQ8UKccorzoxcifAFw0NfyiER
 xe66+vMgkaSLR0/e2R2DA0lnxS3dgGMEBYvssOJchoJ294jmM9nTbGD6mBl0wYQRZelg
 UPRCCaYSpufBErnP3YG1jRRv/AXtNaTHOQAVb6anCMa1QzPFVcNsMDuQDFoq1yhQdPOY
 hTXeLNdVVaKsFhEXAIJc9VeTOeB6tJ8Grt5dnk1v6wrsNgY0cMBoNh0mIbYNkWCtcAMZ
 cDyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYSyDPCdmu64fwLt21rQAxU74MhN2+OK4nwi7IJmg2/3bXatFyxwbCQekgJvi9kSTdBVGhNls470uK@nongnu.org
X-Gm-Message-State: APuU4Z8a2mZR3gzSZUicdrpWHZ9LFrYeYzbO0vfnSai3yXydQOr/HL42
 P2oBvwlMLVy+q/VdBSVXRMMgm3jIWvvcQzDNso+q0YY1gEHi62pVVERj4z8AzYu4WiWwJZ0yNX7
 iF61SkjKM0rN6FJynU6qbhnO5WH2o6GlWHPHbtiSH4Ye8MqphvrXZ72JY5A==
X-Gm-Gg: AZFdTZdXpclviUHhHvXOICU/NRGEnzX9pybK1dm8JvFWPMr+md3rync0zcxV66Q63sg
 3iHcQg2MLObrmsb62WwPsVqSByhMjMnM6wJ5L7eNzENX9PyoS3sq+VEWj+l8/dQFa6vSGsvRB1P
 49qODfzyKRpmmBF31wMxzeegjL4Rqxx83BDAHIxhwRZaekBZjKSVhjpz9DKo2srnQu0MJ4kH42j
 MJqLAgNgSvpjh0ejpLSNTUhgYDrv23/1tUhm6QIamg6uODrP9vxIsTy/Lv/0eE9cAcSfrNmCRFR
 nqL9HuPDseaiR2Do6L7LuONZO/RHmgGoeP09kDDB4GlZU+tW5er0P6xHDF14dYSOx9+JgyH1mIS
 u7Khv3A3U4KBdVCtl8I7E+2a7Ru8jl7I8rypV2q0uwPwm3F++8yZIRisS5sVn8SzLFrvH+ODcyD
 D1Uui5IQxk/Q==
X-Received: by 2002:ac8:5a0c:0:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e9908fbbamr69035171cf.14.1797019648654; 
 Fri, 11 Dec 2026 12:07:28 -0800 (PST)
X-Received: by 2002:ac8:5a0c:0:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e9908fbbamr69034581cf.14.1797019648015; 
 Fri, 11 Dec 2026 12:07:28 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a776d2esm23795951cf.20.2026.12.11.12.07.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:07:27 -0800 (PST)
Message-ID: <97e71c01-b118-4572-83ff-dae027f87757@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:07:23 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/6] docs/system/riscv/virt: Document smp-cache usage
To: Sunil V L <sunilvl@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S . Tsirkin"
 <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-7-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-7-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qTxsDno-UaISI5VVSsCH0L79K7EkAjty
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1c5801 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=bONCXCVloaZbIlxZViAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX09VkP0T4N4Vj
 R3oq/bt8iVaazXDTsCcEtLXiqOM0X4Z9aYr03iXJ3TkWx46A/lO1XfeB+AalgZKcXtZFOCYq54X
 VqezlKlHEU+AvNfZrh4x+xyMxR8/RnM=
X-Proofpoint-ORIG-GUID: qTxsDno-UaISI5VVSsCH0L79K7EkAjty
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX3HVGuv0I8vRt
 7rxU17Zwy8SQSn335fHdf4WTvQU8W2qpoWapaaTuw+ulusDIlnAib4WxZQqIkK4mnN8rhJGjZwe
 QsVuC97ebuC+YcEtqo10dR47hNEhZtU/b1vC4kE7GMFRirlGIGv0BrIh8WbPSxxmmEfB0ifV+QS
 +KHgHGy78czHik4+vaCnXu738pcTrvYaWIfmr/+Y2kSCOxFTx1U52afaaomMBF0x83pMc5sWP70
 THGEqVZpJ7MCiXt844DtT3Cn9zspFhchWD+EzPsZ9ZFY5b/lCk9UPaea7lI7pC8JL8nJrtamlv4
 V4B7PL01HYCrwGtIh6YFi7PsWVCHty/Lv1A+7wNSZjL/4LsBdk0/V2Q2Rul08fl+y5LAlJtFDNt
 spmtHUQBdV6HHiz29ejsxHy0qmZBrLfK3bYKG4z9r7raBA7eIoDtw/GSkBTtqhnEAtfjh2vpJUg
 jbVHLbe/l2Zc4H/W8cA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110080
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:33 PM, Sunil V L wrote:
> Explain how to configure cache topology on the virt machine.
> 
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   docs/system/riscv/virt.rst | 30 ++++++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
> 
> diff --git a/docs/system/riscv/virt.rst b/docs/system/riscv/virt.rst
> index 3c87246891a6..18b022524e3c 100644
> --- a/docs/system/riscv/virt.rst
> +++ b/docs/system/riscv/virt.rst
> @@ -257,3 +257,33 @@ Then launch QEMU with some additional arguments to link a TPM device to the back
>   
>   The TPM device can be seen in the memory tree and the generated device
>   tree and should be accessible from the guest software.
> +
> +SMP cache topology
> +------------------
> +
> +The ``virt`` machine accepts ``smp-cache`` properties to describe which CPUs
> +share each cache. Set a cache and its sharing topology using the same index:
> +
> +.. code-block:: text
> +
> +  smp-cache.<index>.cache=<cache>
> +  smp-cache.<index>.topology=<topology>
> +
> +The ``cache`` value can be ``l1d`` (L1 data), ``l1i`` (L1 instruction),
> +``l2`` (unified L2), or ``l3`` (unified L3). The ``topology`` value identifies
> +the CPU topology level whose CPUs share that cache. For ``virt``, use
> +``core``, ``cluster``, or ``socket`` as appropriate to the ``-smp``
> +configuration. Thread level cache topology is not currently accepted.
> +
> +These properties describe cache sharing; they do not set cache size or
> +geometry. The selected CPU model must provide cache descriptors for the
> +cache details to appear in the ACPI PPTT.
> +
> +For example, this configures separate L1 data and instruction caches per
> +core, and a unified L2 cache shared by the cores in each cluster:
> +
> +.. code-block:: bash
> +
> +  $ qemu-system-riscv64 \
> +      -machine virt,acpi=on,smp-cache.0.cache=l1d,smp-cache.0.topology=core,smp-cache.1.cache=l1i,smp-cache.1.topology=core,smp-cache.2.cache=l2,smp-cache.2.topology=cluster \
> +      -smp 8,sockets=1,clusters=2,cores=4


