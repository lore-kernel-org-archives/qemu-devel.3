Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57550606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUi0C32w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=khK5vjf7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZbl-0003j5-WC; Fri, 04 Dec 2026 15:10:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZZbV-0003e6-EJ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:10:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZZbR-0006qz-R2
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:10:00 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4JbD7W575929
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 20:09:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RV1ICPOC470ILmIn61YFN+T8takDENi2Gm/9/0QufnI=; b=DUi0C32w5wES8/t2
 mPs+2yiOPJKUEqEgxb5w+NDmxWZ5mXtej0lB94zNTNiDY+bPdnRFyc039T5mCnHi
 z3OfwU/UxW899IsI9QngJ+rih5mtxKutYRqVy2NZ5ppCuvSTGmqEtCLkopIYnRvE
 7Wx9oObU/TigG5qN/aG+8ppUaexkl1/p7nEntefBaXlVt6EeooUkZAfv/P96ydBO
 l1bzQKD3dltlNPf58rKBMybcb2J9dGTWtKHuNKe5OJxFE7AU2pE/Sc56+npeAUvD
 9tYSWUOoxN3DDXAbJbdUTxsctTg5eWqnMR9ou79Fku9oYYKTpi+2EpkQrl6h+ly6
 1600qw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3tu037g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 20:09:55 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5b37993ecso5589374c88.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796414995; x=1797019795; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RV1ICPOC470ILmIn61YFN+T8takDENi2Gm/9/0QufnI=;
 b=khK5vjf7yIuavxOkk9/21ADT//WlrDAsm5TVl2cVBJ1CKWaIv0UgusKsNCqH1zqkXK
 hqOU645VwcsVRmxsXjJBCsIiJmYyuCNn9XiAGSUDByXVtzIwuJRqLRfl5uxaHH8TdUFf
 nM0NJYdPPyXvW3DBbZkRcf+KDRjWqsHznER655eiUE0gNYwiseazPXvt/1OO3RBk7HW8
 Cuesl7Q8VBT1tVuWg9HdcOcUFjW9wTenQwpmW5ovkdOirF6nnwsJStorbJlBvFk6Qcyv
 uU7wqQJ8DuwVsw4mWX6cieEEGOZeuo/9YhP2w6rO+mD3xPczkrktcAir8hik8V3CghGX
 xLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796414995; x=1797019795;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RV1ICPOC470ILmIn61YFN+T8takDENi2Gm/9/0QufnI=;
 b=WL6yOlI8q1YKqMUzu9hyLT119b4WW8UqNNJF10s3+uDDkvAK0ArawxUzi4FqhhujMi
 wQO6J0wV+qtUfJ0IXgQh+2MjtBzy9jrGDy4c9Y74GTo9XMEdmtlcLyB4yYutmno7/ncL
 T32BZz1pEFHHUGMF3GaThW4pjd277Ik9RKvU6QNe2RlbvlsM3QoKfPaVXq/VfGjc9/Wa
 pOW/VfO5MGthdDZocdixiZfsTywvqngDL69kKEI7ro6wLS3Yeezrd5Q+NxTG+FQolCjK
 0aqaeNs6Ue+OmWywWEWekOO48o1r/KU03h/2L16gG554Irub+frXy3b3I1mFKX1YkBaJ
 wXRA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnM/H0wglua14kWnOv3Z14WRoAkMO+cBgpSw0eH1M170SbS1cZty7TK8flpo7qNgggJ4SQngvRd+af@nongnu.org
X-Gm-Message-State: APuU4Z/YOr320zlwg+ntca3aGA6VpTHV5gpSxJnCHubQWgGNCPjaPStd
 6HwOmwly+FZ2fSGn+/ozR5CE+mqf+YbazYB3aNxi+M3KuUoGfDND1v+ySaD6UdTCC53cEeEbwjT
 LUFh2lyANKtIdg8YrOiQ2W0X5vZX0ESXCkZ6JV8p3UM2JO0KAYYHjlyAzdQ==
X-Gm-Gg: AZFdTZc0IR4wgA7ul4xL7HeHeSH+VebNsM9asyQXjR0VOEH4yxv1/fUWoYvNv0W29kD
 uRkctDJjRXsFuN3opDvxJhjoQBKspkHftbjHGCDLvTCAga4jNsXiA/xAbSYVuHbEAN7s1woaixL
 xMjom28bgd3flfKafSkP8qmFwPnn8PDJE1YZRM1peXGtLPB2S6eKBIu17wGsFsqEx5EfOPp8XvA
 qiLVl0EmcKGqhdoq829iow61hyn/Zby4emp2q4HARsOGsxQ5qNVLYZ058chcOcS3009h3muBFGy
 SMLQocihDC8KXSbkZV5AYBaIqu3TvZOtuN6hmODB2fhVAKUt/ioYIn2M1/LSOFl4UxTkHu4C4sx
 hEg1LCyvOUAdKnBxN4wj//DZVywOZ2pz5IVLPdgvnXqAHuDKQx/FZLNo3CAuEfEYXHqQUlzHEGb
 KOZM86Kms=
X-Received: by 2002:a05:701b:2704:b0:167:d73a:e994 with SMTP id
 a92af1059eb24-1b5d70e916fmr2922079c88.24.1796414994641; 
 Fri, 04 Dec 2026 12:09:54 -0800 (PST)
X-Received: by 2002:a05:701b:2704:b0:167:d73a:e994 with SMTP id
 a92af1059eb24-1b5d70e916fmr2922060c88.24.1796414994106; 
 Fri, 04 Dec 2026 12:09:54 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646ce0fsm8824788c88.12.2026.12.04.12.09.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 12:09:53 -0800 (PST)
Message-ID: <9286b052-0ec4-407b-ae79-4c7420fb4730@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 17:09:47 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv/cpu: Add default cache for generic cpu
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
 <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XKR5wY1eW1iCHdyyJCXyWKBJjMq8BICA
X-Proofpoint-ORIG-GUID: XKR5wY1eW1iCHdyyJCXyWKBJjMq8BICA
X-Authority-Analysis: v=2.4 cv=dI8zC+Zb c=1 sm=1 tr=0 ts=6b131e13 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2U-IeG8y7wXCp_hYcNQA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4MCBTYWx0ZWRfX2W25DuRdN1En
 J+zwz4sI+kcqvSmq5iIwzD8bmY/kf89CbBIO7g6Zdc2zaXf0j1eK6IKRY5SXzgdJjaIE0QiUlhc
 o3hsdtAC82C0J/0vIpGFAov9tvecXhU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4MCBTYWx0ZWRfXwM9glitUEloB
 lgeDvczc2dZXlCyEi26pOsGDHtjG/lyMTrDGv1XRoSpVx6eeLX1gWPTf2ydyxzUWq4sgbP6bgI9
 FNJM5Czfo4SfkG8VcLOyYKR9LomBEj90MNgFgQCIxzUjj/ghV+/D0DUEOSXuKYKjZZvRgKNJjMM
 g6lc5KdBt4JbW4A+JrnZqInIG131NvkjxB9CSxhzcnOxy2rYZUCbhe8mQaIqX0+YU9vdZxuus9t
 4m0hVFnioMkC7KO7vACZdl7iToeDrl834X+D60ZXg5YGRFOqkWhlCoVqjMGi2IcQudc218Dr8vj
 ZimXxlVsUxfRpVeH95QE1ZcOVGRTNQH60cogOQSWRGbungTrlnKNkWU8ZL9pf/05kVQdZg+g2hN
 Ex/Ov4e0A+ze/6mwlgMZ1zJ+mWISvdfOuOZQQulV13GZaxiBFGU4ABmNA+dSgDj6j3RkZlc7IYa
 NlBiyY6hFfg46UAVcNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 phishscore=0 malwarescore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612040080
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:33 PM, Sunil V L wrote:
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>

Patch LGTM but can you please add more info in the commit msg, in particular
what's the intended purpose of adding a default cache?  This cache structure
added here is an abstraction intended to facilitate the ACPI PPTT work.  We're
not going to add an actual TCG instruction cache.


Thanks,
Daniel

> ---
>   target/riscv/cpu.c | 42 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 42 insertions(+)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 176eeba67206..b60344606abf 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -18,6 +18,7 @@
>    */
>   
>   #include "qemu/osdep.h"
> +#include "qemu/units.h"
>   #include "qemu/cutils.h"
>   #include "qemu/qemu-print.h"
>   #include "qemu/ctype.h"
> @@ -3451,6 +3452,45 @@ static void riscv_cpu_instance_finalize(Object *obj)
>       g_clear_pointer(&cpu->multi_ext_user_opts, g_hash_table_destroy);
>   }
>   
> +static const CPUCoreCaches riscv_generic_caches[] = {
> +    {
> +        .type = DATA_CACHE,
> +        .sets = 256,
> +        .size = 64 * KiB,
> +        .level = 1,
> +        .linesize = 64,
> +        .attributes = 0x0,
> +        .associativity = 4,
> +    },
> +    {
> +        .type = INSTRUCTION_CACHE,
> +        .sets = 256,
> +        .size = 64 * KiB,
> +        .level = 1,
> +        .linesize = 64,
> +        .attributes = 0x0,
> +        .associativity = 4,
> +    },
> +    {
> +        .type = UNIFIED_CACHE,
> +        .sets = 4096,
> +        .size = 2048 * KiB,
> +        .level = 2,
> +        .linesize = 64,
> +        .attributes = 0x0,
> +        .associativity = 8,
> +    },
> +    {
> +        .type = UNIFIED_CACHE,
> +        .sets = 8192,
> +        .size = 4096 * KiB,
> +        .level = 3,
> +        .linesize = 64,
> +        .attributes = 0x0,
> +        .associativity = 8,
> +    },
> +};
> +
>   static const TypeInfo riscv_cpu_type_infos[] = {
>       {
>           .name = TYPE_RISCV_CPU,
> @@ -3466,6 +3506,8 @@ static const TypeInfo riscv_cpu_type_infos[] = {
>       },
>   
>       DEFINE_ABSTRACT_RISCV_CPU(TYPE_RISCV_DYNAMIC_CPU, TYPE_RISCV_CPU,
> +        .cache_desc = riscv_generic_caches,
> +        .num_cache_desc = ARRAY_SIZE(riscv_generic_caches),
>           .cfg.mmu = true,
>           .cfg.pmp = true,
>           .priv_spec = PRIV_VERSION_LATEST,


