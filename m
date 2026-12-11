Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAF9606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHrrOWd5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jvwpCc3d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc05Y-0002LU-JO; Fri, 11 Dec 2026 07:51:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc05W-0002LC-V5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:51:02 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc05T-0005kv-W7
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:51:02 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p5Dx1483838
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:50:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 01u4cbhoHoGZEip3Qzb4jTGc+5MiqWOWGPg9VJ8yrb4=; b=IHrrOWd5ekZUCfq/
 RKEHcFigb/O1TId44nD+tM3lIzPgsL+9ZsTmJs/aja3jgKNalUX+z7f9gt+loNUJ
 DjLzsWWW+Tpnou51lFlS8mm8QHgkKd8Rtd/0DvzilqDbLiBj1rlp6rxnkcpFkCsl
 ThzFOODk4857QbUGiGdoTuEBy+n18s20lRMJTrQXsc7zDj6wznmUim0Sy9l8jCxg
 4GD6sOXlKqjrsxCC8CKwvnqkrtzdn7hphC1jDcfBeJtRyM9mRnxlGSF8GkdMYyik
 aYus3nv7EmwYz/8o6wSjnSCnynmaNay65TZIA9YZ+2V3JmPtlkNlpu/aJl5SwlDh
 yLZlHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhap4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:50:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9496ff065bcso136886185a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 04:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796993458; x=1797598258; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=01u4cbhoHoGZEip3Qzb4jTGc+5MiqWOWGPg9VJ8yrb4=;
 b=jvwpCc3dDzB8H4b7iF35KjzfwSD7vQnyUq1siV7fYkZKmiWS1Bew6B3gZjH6fye9tQ
 XYLiLCN86CB+tTfSynu6aHHoP7R+3t/W+GCIzKP9qwgl5ngMfMDLqlZBkAYiJeDzyC/5
 s3DXyGoY180vV1NjMh8ygr+ok9u5fL4jHYOF4qW0p1tJYi+eBGx4HOgWlnIVGiLTZzVV
 aTzrvlTcnL3vFW+2gd2+L5u4ediTSi8ZuaXlkAVPyVAvqHJkzbERDv9bx4EDnXgqlbW4
 4y0H+iz1JoI2UXg8oVoXZKs8GnowkL0NDJjcesLHeoDqdfduAlCQzZwuwcY55f7Lluxu
 KBBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796993458; x=1797598258;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=01u4cbhoHoGZEip3Qzb4jTGc+5MiqWOWGPg9VJ8yrb4=;
 b=WeBjJEsJ0CIq4MJEKP5nFFcluPiqzy67z/hHMtsp66T0/BhZEv/5TUB/6fceRBbD8q
 87WAx4XGX26MT9OT/QliTvUTJiM5+fCoP2bSQWQ8RW5tDGgmUCyiPXaJAAYVp283VoeJ
 rOj6Jb5wKIsm0FRvMauoz2f+4oYRBOAn46vNU2wtUH1H5xPodBX7dxOq8JIM4Ov6RELE
 KFUK7JSC4DmrG2pxVwGaZReq0oYHttXhVkuY0nqrSl/hXrbTjc0vUtiXNXK1JEsJbO5h
 sKR1RXJJLLNCx05uismWpF/+CvceoG6qK6zdtne7ykZfNPf5lRfDinb6N8pTRA65Yzhm
 GgLw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpDQTtLAfKiH+lzPpqYbZjZFZLeqIPU60Z1V16tfD/v4Rc+BodBMr6xqcZBZKzRfx2oOwM6s+K7Zsk@nongnu.org
X-Gm-Message-State: APuU4Z+wDMj55zLvdbloXWgLSTXQIqa5hWdReOayreB9khvQ/GxeCf7+
 jTgfp0NXtda2NYKWF3dyAgNW0BFzII2W9BgDzuS5oueH06A4lV2ajgIp+P8MH4FwGN16OmNVRS1
 qRGlBXZpoJadMH5JfoibjhTdGKZk+PfCbdtpP7WrnSVCck8SdZUArFgsu4Q==
X-Gm-Gg: AZFdTZfguvkSRTdXYh7uI4cGec9/ukzxAl/AzC16QjMEqAOVCXDUKqa9CYUjSjtvErJ
 6lezEaws2Gt9Yz5DIt08+UWmYlYizWY7b+JAJxlxo02xXyXdbApMo7OgGolEdqwMZV9+I4Wg5U3
 vt0HPKwd1JLsxcwOIl71Y8uvs57R5+/+lL0urtXOpbhpYnfeIjisp7B65H7RcurVVdWaavsdfL6
 UAO6P9/BbkN//T1sXbuB8MpBMp1wWpBJR1erbvTLff+AqUJsnfR/7xLHODpq0capbXnUWAmx/99
 eKmha8zkVw1pnjibpaLgCNUiXeenaQWi9p58hQGFxCP+sC5ddr2eSzuXdnSlog2g5hkMKBB5Lbm
 pCHykBVCSyHD4VK1xeIN92v5nw4N63WnT/EglWdF6oIRTJiU2sdgFFGS1jgPjYGqYQQfLWMx0j5
 suQe67aj+Fvw==
X-Received: by 2002:a05:620a:f15:b0:94a:96e:82b with SMTP id
 af79cd13be357-94ae6e706c2mr363540585a.51.1796993457888; 
 Fri, 11 Dec 2026 04:50:57 -0800 (PST)
X-Received: by 2002:a05:620a:f15:b0:94a:96e:82b with SMTP id
 af79cd13be357-94ae6e706c2mr363534485a.51.1796993457163; 
 Fri, 11 Dec 2026 04:50:57 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f6394sm227047085a.39.2026.12.11.04.50.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 04:50:56 -0800 (PST)
Message-ID: <c61749d0-e822-4d98-8f98-56a467a552ac@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:50:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] hw/riscv: add support for ACPI RQSC table
To: Drew Fustini <fustini@kernel.org>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>, Weiwei Li <liwei1518@gmail.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicolas Pitre <npitre@baylibre.com>,
 =?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>,
 Atish Patra <atish.patra@linux.dev>,
 =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 yunhui cui <cuiyunhui@bytedance.com>,
 Chen Pei <cp0613@linux.alibaba.com>, guo.wenjia23@zte.com.cn,
 liu.qingtao2@zte.com.cn, Jinjie Ruan <ruanjinjie@huawei.com>,
 Jinjie Ruan <2118537295@qq.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Vasudevan Srinivasan <vasu@rivosinc.com>
References: <20261129-riscv-rqsc-v3-0-dc15db6e9915@kernel.org>
 <20261129-riscv-rqsc-v3-2-dc15db6e9915@kernel.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261129-riscv-rqsc-v3-2-dc15db6e9915@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: f1w3O9InyQ-NIzwPuInD6Ud2Us_DuhrF
X-Proofpoint-ORIG-GUID: f1w3O9InyQ-NIzwPuInD6Ud2Us_DuhrF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5fb/pTeaH103
 XLD+1sDP7OXq7LZg+axEu59Nc36bym5mYEBI+HjvKz3OsJkqZYw6aKsiF0FdVj2Mv7t84FLGYSt
 JT0jWizPBmN2rsL1jcTjZ05+lZUn4GRYzpH0+SRCzYY56EtNRfYn0NvnbIgF2wsd8qslLtT8ASf
 IHt29VlTYuZGdoTayfB0AXR6GreFt25UIgrmTnm6b3OcNm6f7NWxp9q8v8HKQWNFJ0FXYjsiHWd
 bWspDDGZ2Wcp9fNA4S1HbwVuLky5ETHOWeHztEJ6bL/S22Z2TM6QnCAwia+CZ5OsKeNsu0Pb2KY
 lwO/0HIxpr6soYYr6F0XMSnsR3brRuRxgU9PMD9xLcGw96Vxx7Z+ilB5ThgHVcH/lVPwq0iYk5B
 X3rzHP8PEMoF9IQ6vBgiJ1QIcPTDZ0BXsjmfzTtJrrtqcarPzAjVLZWwWzZf6e2qnKtgxzfPz0L
 d3XhZkJyd3i3TZuOVqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9rQgkOY+R6Eg
 ZF4lc0JIGgeaJSJxNLZKsNguaSIg+TZDb5PGxW7NiuoadVzjfAKjCgrjN8FSKRpa/sEqkwsTipW
 lrgey6H7IjOV/qI04OFEL5Tck/mlQAI=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf1b2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=V1jnuoLLAAAA:20 a=h0uksLzaAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=YoiM_HcGdfp5OxRQD8gA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=MSi_79tMYmZZG2gvAgS0:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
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



On 11/30/2026 3:45 AM, Drew Fustini wrote:
> Build the ACPI RISC-V Quality of Service Controllers (RQSC) table for
> the virt machine when CBQRI controllers are present. A capacity
> controller is described by the PPTT Cache ID of the cache it backs and
> a bandwidth controller by the SRAT proximity domain of its NUMA node.
> 
> Make RISCV_VIRT select RISCV_CBQRI as the table code calls into the
> CBQRI devices.
> 
> Link: https://github.com/riscv-non-isa/riscv-rqsc/releases/tag/v1.0.0
> Co-developed-by: Vasudevan Srinivasan <vasu@rivosinc.com>
> Signed-off-by: Vasudevan Srinivasan <vasu@rivosinc.com>
> Signed-off-by: Drew Fustini <fustini@kernel.org>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/Kconfig           |   2 +-
>   hw/riscv/cbqri_bandwidth.c |  11 ++
>   hw/riscv/cbqri_capacity.c  |  11 ++
>   hw/riscv/virt-acpi-build.c | 292 ++++++++++++++++++++++++++++++++++++++++++++-
>   include/hw/riscv/cbqri.h   |  18 +++
>   5 files changed, 332 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index 983b90982549..0fb1f1f48685 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -76,7 +76,7 @@ config RISCV_VIRT
>       select ACPI
>       select ACPI_PCI
>       select RISCV_DEVICE_COMMON
> -    imply RISCV_CBQRI
> +    select RISCV_CBQRI
>   
>   config RISCV_SERVER_PLATFORM_REF
>       bool
> diff --git a/hw/riscv/cbqri_bandwidth.c b/hw/riscv/cbqri_bandwidth.c
> index 6c33d1738d27..8f4247b2b72c 100644
> --- a/hw/riscv/cbqri_bandwidth.c
> +++ b/hw/riscv/cbqri_bandwidth.c
> @@ -760,4 +760,15 @@ DeviceState *riscv_cbqri_bc_create(hwaddr addr,
>       return dev;
>   }
>   
> +void riscv_cbqri_bc_get_details(DeviceState *ds, RqscController *rqsc)
> +{
> +    RiscvCbqriBandwidthState *bcs = RISCV_CBQRI_BC(ds);
> +
> +    rqsc->type = RQSC_CONTROLLER_TYPE_BANDWIDTH;
> +    rqsc->mmio_base = bcs->mmio_base;
> +    rqsc->rcid_count = bcs->nb_rcids;
> +    rqsc->mcid_count = bcs->nb_mcids;
> +    rqsc->node = bcs->node;
> +}
> +
>   type_init(riscv_cbqri_bc_register_types)
> diff --git a/hw/riscv/cbqri_capacity.c b/hw/riscv/cbqri_capacity.c
> index 288f0b9e0d77..e91a62e3bd75 100644
> --- a/hw/riscv/cbqri_capacity.c
> +++ b/hw/riscv/cbqri_capacity.c
> @@ -809,4 +809,15 @@ DeviceState *riscv_cbqri_cc_create(hwaddr addr,
>       return dev;
>   }
>   
> +void riscv_cbqri_cc_get_details(DeviceState *ds, RqscController *rqsc)
> +{
> +    RiscvCbqriCapacityState *ccs = RISCV_CBQRI_CC(ds);
> +
> +    rqsc->type = RQSC_CONTROLLER_TYPE_CAPACITY;
> +    rqsc->mmio_base = ccs->mmio_base;
> +    rqsc->rcid_count = ccs->nb_rcids;
> +    rqsc->mcid_count = ccs->nb_mcids;
> +    rqsc->cache_level = ccs->cache_level;
> +}
> +
>   type_init(riscv_cbqri_cc_register_types)
> diff --git a/hw/riscv/virt-acpi-build.c b/hw/riscv/virt-acpi-build.c
> index 74a3eec592c4..f159ce270fc1 100644
> --- a/hw/riscv/virt-acpi-build.c
> +++ b/hw/riscv/virt-acpi-build.c
> @@ -34,6 +34,7 @@
>   #include "hw/pci-host/gpex.h"
>   #include "hw/riscv/virt.h"
>   #include "hw/riscv/numa.h"
> +#include "hw/riscv/cbqri.h"
>   #include "hw/virtio/virtio-acpi.h"
>   #include "kvm/kvm_riscv.h"
>   #include "migration/vmstate.h"
> @@ -279,6 +280,289 @@ spcr_setup(GArray *table_data, BIOSLinker *linker, RISCVVirtState *s)
>   /* RHCT Node[N] starts at offset 56 */
>   #define RHCT_NODE_ARRAY_OFFSET 56
>   
> +/*
> + * RISC-V Quality of Service Controllers (RQSC) table, v1.0
> + * https://github.com/riscv-non-isa/riscv-rqsc/releases/tag/v1.0.0
> + */
> +
> +/* RQSC Resource Type and Resource ID Type */
> +#define RQSC_RESOURCE_TYPE_CACHE                0
> +#define RQSC_RESOURCE_TYPE_MEMORY               1
> +#define RQSC_RESOURCE_ID_TYPE_PROCESSOR_CACHE   0
> +#define RQSC_RESOURCE_ID_TYPE_MEMORY_RANGE      1
> +
> +#define RQSC_MAX_CONTROLLERS                    10
> +
> +/* PPTT nodes start after the 36-byte table header */
> +#define PPTT_NODE_ARRAY_OFFSET                  36
> +/* PPTT revision 3 Cache Type Structure */
> +#define PPTT_NODE_TYPE_CACHE                    1
> +#define PPTT_CACHE_NODE_LEN                     28
> +#define PPTT_CACHE_ID_OFFSET                    24
> +
> +static bool virt_has_cbqri(RISCVVirtState *vs)
> +{
> +    BusChild *kid;
> +
> +    if (!vs->platform_bus_dev) {
> +        return false;
> +    }
> +
> +    QTAILQ_FOREACH(kid, &vs->platform_bus_dev->parent_bus->children, sibling) {
> +        const char *type = object_get_typename(OBJECT(kid->child));
> +
> +        if (!strcmp(type, TYPE_RISCV_CBQRI_BC) ||
> +            !strcmp(type, TYPE_RISCV_CBQRI_CC)) {
> +            return true;
> +        }
> +    }
> +
> +    return false;
> +}
> +
> +static int rqsc_cmp_mmio_base(const void *a, const void *b)
> +{
> +    const RqscController *x = a, *y = b;
> +
> +    return x->mmio_base < y->mmio_base ? -1 : x->mmio_base > y->mmio_base;
> +}
> +
> +static unsigned int gather_cbqri_details(RISCVVirtState *vs,
> +                                         RqscController rqsc[])
> +{
> +    BusChild *kid;
> +    unsigned int count = 0;
> +
> +    if (!vs->platform_bus_dev) {
> +        return 0;
> +    }
> +
> +    QTAILQ_FOREACH(kid, &vs->platform_bus_dev->parent_bus->children, sibling) {
> +        const char *type = object_get_typename(OBJECT(kid->child));
> +        bool is_bc = !strcmp(type, TYPE_RISCV_CBQRI_BC);
> +        bool is_cc = !strcmp(type, TYPE_RISCV_CBQRI_CC);
> +
> +        if (!is_bc && !is_cc) {
> +            continue;
> +        }
> +
> +        if (count == RQSC_MAX_CONTROLLERS) {
> +            error_setg(&error_fatal, "RQSC: more than %d CBQRI controllers",
> +                       RQSC_MAX_CONTROLLERS);
> +        }
> +
> +        if (is_bc) {
> +            riscv_cbqri_bc_get_details(kid->child, &rqsc[count]);
> +        } else {
> +            riscv_cbqri_cc_get_details(kid->child, &rqsc[count]);
> +        }
> +        count++;
> +    }
> +
> +    /*
> +     * The bus lists its children newest first. Order the controllers by
> +     * address so that the n-th capacity controller of a cache level is
> +     * the one backing the n-th cache of that level.
> +     */
> +    qsort(rqsc, count, sizeof(*rqsc), rqsc_cmp_mmio_base);
> +
> +    return count;
> +}
> +
> +/*
> + * Return the PPTT Cache ID of the idx-th unified cache of the given level,
> + * or -1 when there is none. Walk possible_cpus the way build_pptt() does.
> + */
> +static int64_t rqsc_pptt_cache_id(MachineState *ms, unsigned int level,
> +                                  unsigned int idx, unsigned int *num_caches)
> +{
> +    const CPUArchIdList *cpus = ms->possible_cpus;
> +    int64_t socket_id = -1, cluster_id = -1, core_id = -1;
> +    unsigned int n, found = 0;
> +    CpuTopologyLevel topo;
> +
> +    *num_caches = 0;
> +
> +    switch (level) {
> +    case 2:
> +        topo = machine_get_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L2);
> +        break;
> +    case 3:
> +        topo = machine_get_cache_topo_level(ms, CACHE_LEVEL_AND_TYPE_L3);
> +        break;
> +    default:
> +        return -1;
> +    }
> +
> +    for (n = 0; n < cpus->len; n++) {
> +        const CpuInstanceProperties *p = &cpus->cpus[n].props;
> +        bool first;
> +
> +        switch (topo) {
> +        case CPU_TOPOLOGY_LEVEL_SOCKET:
> +            first = p->socket_id != socket_id;
> +            break;
> +        case CPU_TOPOLOGY_LEVEL_CLUSTER:
> +            first = p->socket_id != socket_id || p->cluster_id != cluster_id;
> +            break;
> +        case CPU_TOPOLOGY_LEVEL_CORE:
> +            first = p->socket_id != socket_id ||
> +                    p->cluster_id != cluster_id || p->core_id != core_id;
> +            break;
> +        default:
> +            return -1;
> +        }
> +
> +        if (!first) {
> +            continue;
> +        }
> +
> +        socket_id = p->socket_id;
> +        cluster_id = p->cluster_id;
> +        core_id = p->core_id;
> +
> +        if (found++ == idx) {
> +            return PPTT_CACHE_ID(UNIFIED_CACHE, level, n);
> +        }
> +    }
> +
> +    *num_caches = found;
> +    return -1;
> +}
> +
> +/*
> + * Return true if the PPTT at pptt_start holds a Cache Type Structure with
> + * the given Cache ID. build_pptt() does not emit every cache level for
> + * every smp-cache layout, for example an L3 cache placed at core level.
> + */
> +static bool rqsc_pptt_has_cache_id(GArray *table_data, unsigned int pptt_start,
> +                                   uint32_t id)
> +{
> +    const uint8_t *pptt = (const uint8_t *)table_data->data + pptt_start;
> +    uint32_t len = ldl_le_p(pptt + 4);
> +    uint32_t off = PPTT_NODE_ARRAY_OFFSET;
> +
> +    while (off + PPTT_CACHE_NODE_LEN <= len) {
> +        uint8_t node_len = pptt[off + 1];
> +
> +        if (pptt[off] == PPTT_NODE_TYPE_CACHE &&
> +            node_len >= PPTT_CACHE_NODE_LEN &&
> +            ldl_le_p(pptt + off + PPTT_CACHE_ID_OFFSET) == id) {
> +            return true;
> +        }
> +        if (!node_len) {
> +            break;
> +        }
> +        off += node_len;
> +    }
> +
> +    return false;
> +}
> +
> +static void build_rqsc(GArray *table_data, BIOSLinker *linker,
> +                       RISCVVirtState *s, unsigned int pptt_start)
> +{
> +    MachineState *ms = MACHINE(s);
> +    RqscController rqsc[RQSC_MAX_CONTROLLERS];
> +    unsigned int num, i, nr_cc[4] = {};
> +    AcpiTable table = { .sig = "RQSC", .rev = 1, .oem_id = s->oem_id,
> +                        .oem_table_id = s->oem_table_id };
> +
> +    acpi_table_begin(&table, table_data);
> +
> +    num = gather_cbqri_details(s, rqsc);
> +
> +    /* Number of QoS Controllers */
> +    build_append_int_noprefix(table_data, num, 4);
> +
> +    for (i = 0; i < num; i++) {
> +        bool is_cc = rqsc[i].type == RQSC_CONTROLLER_TYPE_CAPACITY;
> +        /* A Memory resource carries 8 bytes of Bandwidth per Block */
> +        unsigned int res_len = is_cc ? 20 : 28;
> +        uint8_t res_type, id_type;
> +        int64_t id;
> +
> +        if (is_cc) {
> +            unsigned int level = rqsc[i].cache_level;
> +            unsigned int num_caches;
> +
> +            res_type = RQSC_RESOURCE_TYPE_CACHE;
> +            id_type = RQSC_RESOURCE_ID_TYPE_PROCESSOR_CACHE;
> +            id = rqsc_pptt_cache_id(ms, level, nr_cc[level]++, &num_caches);
> +            if (id < 0 && !num_caches) {
> +                error_setg(&error_fatal,
> +                           "CBQRI capacity controller at 0x%" PRIx64
> +                           " backs an L%u cache, but no smp-cache option"
> +                           " places the L%u cache",
> +                           rqsc[i].mmio_base, level, level);
> +            } else if (id < 0) {
> +                error_setg(&error_fatal,
> +                           "CBQRI capacity controller at 0x%" PRIx64
> +                           " is L%u controller %u, but the smp-cache"
> +                           " topology has only %u L%u cache%s",
> +                           rqsc[i].mmio_base, level, nr_cc[level] - 1,
> +                           num_caches, level, num_caches == 1 ? "" : "s");
> +            } else if (!rqsc_pptt_has_cache_id(table_data, pptt_start, id)) {
> +                error_setg(&error_fatal,
> +                           "CBQRI capacity controller at 0x%" PRIx64
> +                           " backs an L%u cache, but the PPTT has no L%u"
> +                           " cache with ID 0x%" PRIx64,
> +                           rqsc[i].mmio_base, level, level, (uint64_t)id);
> +            }
> +        } else {
> +            res_type = RQSC_RESOURCE_TYPE_MEMORY;
> +            id_type = RQSC_RESOURCE_ID_TYPE_MEMORY_RANGE;
> +            id = rqsc[i].node;
> +        }
> +
> +        /* Controller Type */
> +        build_append_int_noprefix(table_data, rqsc[i].type, 1);
> +        /* Reserved */
> +        build_append_int_noprefix(table_data, 0, 1);
> +        /* Length */
> +        build_append_int_noprefix(table_data, 24 + res_len, 2);
> +        /* Register Interface Address */
> +        build_append_gas(table_data,
> +                AML_AS_SYSTEM_MEMORY,
> +                0,
> +                0,
> +                4,
> +                rqsc[i].mmio_base);
> +        /* RCID Count */
> +        build_append_int_noprefix(table_data, rqsc[i].rcid_count, 2);
> +        /* MCID Count */
> +        build_append_int_noprefix(table_data, rqsc[i].mcid_count, 2);
> +        /* Controller Flags */
> +        build_append_int_noprefix(table_data, 0, 2);
> +        /* Number of Resources, one per controller */
> +        build_append_int_noprefix(table_data, 1, 2);
> +
> +        /* Resource Structure */
> +        /* Resource Type */
> +        build_append_int_noprefix(table_data, res_type, 1);
> +        /* Reserved */
> +        build_append_int_noprefix(table_data, 0, 1);
> +        /* Length of Resource Structure */
> +        build_append_int_noprefix(table_data, res_len, 2);
> +        /* Resource Flags */
> +        build_append_int_noprefix(table_data, 0, 2);
> +        /* Reserved */
> +        build_append_int_noprefix(table_data, 0, 1);
> +        /* Resource ID Type */
> +        build_append_int_noprefix(table_data, id_type, 1);
> +        /* Resource ID 1: PPTT Cache ID or SRAT Proximity Domain */
> +        build_append_int_noprefix(table_data, id, 8);
> +        /* Resource ID 2 */
> +        build_append_int_noprefix(table_data, 0, 4);
> +        if (!is_cc) {
> +            /* Bandwidth per Block, 0 means not provided */
> +            build_append_int_noprefix(table_data, 0, 8);
> +        }
> +    }
> +
> +    acpi_table_end(linker, &table);
> +}
> +
>   /*
>    * ACPI spec, Revision 6.6
>    * 5.2.37 RISC-V Hart Capabilities Table (RHCT)
> @@ -879,7 +1163,7 @@ build_srat(GArray *table_data, BIOSLinker *linker, RISCVVirtState *vms)
>   static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
>   {
>       GArray *table_offsets;
> -    unsigned dsdt, xsdt;
> +    unsigned dsdt, xsdt, pptt_start;
>       GArray *tables_blob = tables->table_data;
>       MachineState *ms = MACHINE(s);
>       CPUCoreCaches caches[CPU_MAX_CACHES];
> @@ -913,9 +1197,15 @@ static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
>       }
>   
>       acpi_add_table(table_offsets, tables_blob);
> +    pptt_start = tables_blob->len;
>       build_pptt(tables_blob, tables->linker, ms, s->oem_id,
>                  s->oem_table_id, num_caches, caches);
>   
> +    if (virt_has_cbqri(s)) {
> +        acpi_add_table(table_offsets, tables_blob);
> +        build_rqsc(tables_blob, tables->linker, s, pptt_start);
> +    }
> +
>       acpi_add_table(table_offsets, tables_blob);
>   
>       if (ms->acpi_spcr_enabled) {
> diff --git a/include/hw/riscv/cbqri.h b/include/hw/riscv/cbqri.h
> index 10b64613599f..3a504cb8d0f3 100644
> --- a/include/hw/riscv/cbqri.h
> +++ b/include/hw/riscv/cbqri.h
> @@ -78,4 +78,22 @@ DeviceState *riscv_cbqri_cc_create(hwaddr addr,
>                                      const RiscvCbqriCapacityCaps *caps);
>   DeviceState *riscv_cbqri_bc_create(hwaddr addr,
>                                      const RiscvCbqriBandwidthCaps *caps);
> +
> +/* RQSC QoS Controller Type */
> +#define RQSC_CONTROLLER_TYPE_CAPACITY   0
> +#define RQSC_CONTROLLER_TYPE_BANDWIDTH  1
> +
> +/* What the ACPI RQSC table reports about one CBQRI controller */
> +typedef struct RqscController {
> +    uint8_t type;           /* RQSC_CONTROLLER_TYPE_* */
> +    uint64_t mmio_base;
> +    uint16_t rcid_count;
> +    uint16_t mcid_count;
> +    uint8_t cache_level;    /* capacity controllers */
> +    uint32_t node;          /* bandwidth controllers */
> +} RqscController;
> +
> +void riscv_cbqri_bc_get_details(DeviceState *ds, RqscController *rqsc);
> +void riscv_cbqri_cc_get_details(DeviceState *ds, RqscController *rqsc);
> +
>   #endif
> 


