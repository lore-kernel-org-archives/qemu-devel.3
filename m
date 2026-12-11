Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461DC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYjMJmTY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V7Iy54Ul
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6te-0007yH-AT; Fri, 11 Dec 2026 15:07:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6td-0007y3-0s
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:07:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tb-0000Fd-0O
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:07:12 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuWpF2553453
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T2o//IFVhMxB7A1Ftz2uo/QVVqT5nDBgKDe8DuuzGmo=; b=nYjMJmTYuIym7i8V
 T9d0ZDlcdn89uTo4PtmpVMclrb2gR1EAVNZZbr/QUNiu0bgX3YcVxvo0Qkjlgr8u
 gY1m70aaAV5mqwK62BndjNnxycqyPsxLfGxDaU6DtNxEtLhjg/HJsMcwzZ39LbII
 r7cWbaIznQb9H6Q4qJLhS25CEy7kMiyg9Y2zDeoJqT+VaOmeQhDA7/s9Kui2CVLf
 O03ujXhWyebAiJICXTdCRk4O4ndfbYQJNnxwqDQNMQ0FQiJNE2rZkMM2/VnCHgpV
 B3u+rQzDJ8x8zF9W0jPzQZTp5GQc9W7MljwNsGpnVmixNM7f+LhoCNSypV/WMczb
 K1LzsQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf32dv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:07:08 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-91256a7b7b3so18192056d6.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797019628; x=1797624428; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=T2o//IFVhMxB7A1Ftz2uo/QVVqT5nDBgKDe8DuuzGmo=;
 b=V7Iy54Ulzn5VYH7QkjN6k31Z4ZkF1abjM0xbglDmvIyOCQJt94Ot5R9Sp63u6FsIed
 CZvwTeNcgmCnAEkYEFo7ci1IwzbnC7+3KRhyTRl3p5JfOoffwmgoxV7b5Il9TfAa5u+G
 yJWzi7pVJ0BUiVfYBsN0Uvva7IXVQnWWwn2O82W7AHdk5ZTQl6Li1keOLssyjuqPv3s8
 7uvzIZau6I62FMTHkOPQ97rkj1wyK0lfjNePVbPb9+YC5SrMFQYpcy7wqJZnxPNviiIg
 H57Qt+/D1wtCxwBBFrKmP4P646zVNGRwTNaE/QXvJcDkc28/aKYPCrQ5qW9b2K9BIRw5
 Tggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019628; x=1797624428;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T2o//IFVhMxB7A1Ftz2uo/QVVqT5nDBgKDe8DuuzGmo=;
 b=yBvnIoHJBL5B1QKXLNqg6xGzJIsNo21/fBSrTEluhBJWiZ5o5+op5SfX/3xI8JG3IP
 VswAUogMxmTsszIpgI3KhSjiIL7yUHh/aacVcFub/T4QJqngMB3GRRW0WP/Z+0Z88Pzc
 tUbgD+cxJJrmgOxQVXVHf3kFZiHLTBoRKgIOwnGBVzH2u1TTwBCgABnuiiBQUebdcjkw
 AVoau6ymzVIZSl8JN861MUfRXGdZS+18m5mkj4LM1u2SErnPR7jGa77av75/vz3qZPc8
 +QRiuZ36IbwErIWt69JS84yc5hlptz6rF2FmaOhwayZ1HQ4uRFckMg3yrzGc969SFbyQ
 ++rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGDoY2xWcA+BXwZMAtARe6A39ZhdZY0mosFBOgdqx2fi6ffb6TWu6xOvAAx4lyxVemOkBhcqDwcghqF@nongnu.org
X-Gm-Message-State: AB4q+uEeeWum8jUUyTQD5MGHGMVMP/s7rviNvjHu9MavEMYCnZiPep/Q
 LLZpqLKMLqAiPyWqBXWln4YrXj32xrkQ5oFB4J1j1eTi4NDYKgD1nJkKTPaQyEX2ScGXR3eu7Kz
 i6kSQtMyNxkbJEPHgtk3dwLSQHXW5iqVp8P12u9iz+E/Yrbh1Rtoq0zTebA==
X-Gm-Gg: AZFdTZdWRdrA5u1eVLggw1JFunFAAYMo9yBFXVRc0JtvkgT0btlz2kOg6hmgPGRUmpi
 BM0eM5wLevwdYA5z3NbnXUHIqNAyZcAz4KtS59k5FclJkLNQHC86juQOiUpTFpdKC6idQ5IvtIW
 BjOTmenpEg1tPkA3ZiMb6bcXUAePGW0EzTLlipYnkbggYT6fGxlIz/cksN9aZDJHS0WyASn1nlU
 aXrV8IDVUta1JDHHDZz+Ze0vrfmh+Ubjjt7y0jw3CkQfmZLLJ453HELiP9EsLkCTnR9XtgwPLCz
 OmkdIOnvOXeMllCHhfkTGNePRfr888UyoFkSKGb6kMOEJM1tz0v2u0RFYW0IfhjjbN1Y0vi/ffL
 nli+ozZxKvdb+svuE3jeJHI4bIOhxwdY+LDmFiFAupQjaQo25+4T9oXzF+Wu1gEP4XiPYM3Gwqw
 88mmyvgZ9B/g==
X-Received: by 2002:a05:6214:5f10:b0:921:353c:8a07 with SMTP id
 6a1803df08f44-923e492ce0cmr53923736d6.8.1797019627643; 
 Fri, 11 Dec 2026 12:07:07 -0800 (PST)
X-Received: by 2002:a05:6214:5f10:b0:921:353c:8a07 with SMTP id
 6a1803df08f44-923e492ce0cmr53923406d6.8.1797019627234; 
 Fri, 11 Dec 2026 12:07:07 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3e8f3eesm27998366d6.8.2026.12.11.12.07.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:07:06 -0800 (PST)
Message-ID: <e43cf7b4-db00-41df-9af8-97a00607aff0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:07:02 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/6] hw/riscv/virt: Add ACPI PPTT table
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
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sia Jee Heng <jeeheng.sia@starfivetech.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-5-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-5-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfXxko0N2zxhTyK
 s4LJDWMTZkxlz4Q2ABTieKC45BJ4ALHC7jxFUe0FLVFdjFNTQdBNOF2CKF9Pxw+M5Vjt0Q5qztw
 jgJqFt4rGkvBE5uEgYxF6zCfpBEUgsQ=
X-Proofpoint-ORIG-GUID: PPW3ZsZ9r08OO8bxgdQdV4iRrArWkgm-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX57BbXl5ud2kp
 cwvAkgSfzEgnxErVqJBetKzS58N1TdPmVeNrdTHtKxzYMa330e0nY5NZ8VXgD2nHqx9oTjPaihZ
 jg2KzR+HImWrUgFhkQYM+5LqPNRpsSYcaEf/gjM5dTJ4pX4UW1GNi26kihR2gSUj8vGwtLg7ow1
 iT1wN8EWJQgO95pk8rTAJe5sGtU0V3ebesP8UZwInbgLTLVBUvWfhN9FHOqPxgk1Yvh4o8zZCHo
 gGRwyubfZmKzt+NIvd5/8hB95xsQKYMM5Cfi0GRO6Jhp66DWx8Awb6FvYS+mrhh4df9og0qNyxf
 aPhA7sqS6e8PgmvSiFQz6xQ3dM8y3kwLM/3omRGESrd8zlSZQwYaEkxR3s55E3BHfx5sWiioHoR
 JopNtz/5v+OZhiCwKtPJZaTovnkIMJcp9m/6AQpwj2cu8n5Ry8XsZZtrijIw5Pb/Qi2+KaWbGv5
 SQKDH56C1e7rocuN96A==
X-Proofpoint-GUID: PPW3ZsZ9r08OO8bxgdQdV4iRrArWkgm-
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c57ed cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Bq6zwJu1AAAA:8 a=20KFwNOVAAAA:8 a=6q68zWMzzMiNFIJsjsQA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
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
> Generate the Processor Properties Topology Table (PPTT) for the RISC-V
> virt machine.
> 
> Describe the machine using separate L1 data and instruction caches plus
> unified L2 and L3 caches, and enable the corresponding cache and cluster
> SMP properties.
> 
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> Signed-off-by: Sia Jee Heng <jeeheng.sia@starfivetech.com>
> Reviewed-by: Michael S. Tsirkin <mst@redhat.com>

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> ---
>   hw/riscv/virt-acpi-build.c |  7 +++++++
>   hw/riscv/virt.c            | 21 +++++++++++++++++++++
>   include/hw/riscv/virt.h    |  4 ++++
>   3 files changed, 32 insertions(+)
> 
> diff --git a/hw/riscv/virt-acpi-build.c b/hw/riscv/virt-acpi-build.c
> index 4565359e908c..74a3eec592c4 100644
> --- a/hw/riscv/virt-acpi-build.c
> +++ b/hw/riscv/virt-acpi-build.c
> @@ -882,7 +882,10 @@ static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
>       unsigned dsdt, xsdt;
>       GArray *tables_blob = tables->table_data;
>       MachineState *ms = MACHINE(s);
> +    CPUCoreCaches caches[CPU_MAX_CACHES];
> +    unsigned int num_caches;
>   
> +    num_caches = virt_get_caches(caches);
>       table_offsets = g_array_new(false, true,
>                                   sizeof(uint32_t));
>   
> @@ -909,6 +912,10 @@ static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
>           build_rimt(tables_blob, tables->linker, s);
>       }
>   
> +    acpi_add_table(table_offsets, tables_blob);
> +    build_pptt(tables_blob, tables->linker, ms, s->oem_id,
> +               s->oem_table_id, num_caches, caches);
> +
>       acpi_add_table(table_offsets, tables_blob);
>   
>       if (ms->acpi_spcr_enabled) {
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index ca4d5bc05b52..8fad47d7f5db 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -146,6 +146,21 @@ static void virt_flash_map(RISCVVirtState *s,
>                            sysmem, VIRT_FLASH_SECTOR_SIZE);
>   }
>   
> +unsigned int virt_get_caches(CPUCoreCaches *caches)
> +{
> +    RISCVCPU *cpu = RISCV_CPU(qemu_get_cpu(0));
> +    RISCVCPUClass *rcc = RISCV_CPU_GET_CLASS(cpu);
> +    const RISCVCPUDef *def = rcc->def;
> +
> +    if (!def->cache_desc || !def->num_cache_desc) {
> +        return 0;
> +    }
> +
> +    g_assert(def->num_cache_desc <= CPU_MAX_CACHES);
> +    memcpy(caches, def->cache_desc, def->num_cache_desc * sizeof(*caches));
> +    return def->num_cache_desc;
> +}
> +
>   static void create_fdt_socket_plic(RISCVVirtState *s,
>                                      int socket,
>                                      uint32_t *phandle, uint32_t *intc_phandles,
> @@ -1145,6 +1160,12 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
>       mc->cpu_index_to_instance_props = riscv_numa_cpu_index_to_props;
>       mc->get_default_cpu_node_id = riscv_numa_get_default_cpu_node_id;
>       mc->numa_mem_supported = true;
> +    mc->smp_props.clusters_supported = true;
> +    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L1D] = true;
> +    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L1I] = true;
> +    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L2] = true;
> +    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L3] = true;
> +
>       /* platform instead of architectural choice */
>       mc->cpu_cluster_has_numa_boundary = true;
>       mc->default_ram_id = "riscv_virt_board.ram";
> diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
> index 63907d736245..62ab6da9488d 100644
> --- a/include/hw/riscv/virt.h
> +++ b/include/hw/riscv/virt.h
> @@ -123,9 +123,13 @@ enum {
>   
>   #define RISCV_VIRT_UART_BASE_BAUD  230400
>   
> +#define CPU_MAX_CACHES 16
> +
>   bool virt_is_iommu_sys_enabled(RISCVVirtState *s);
>   void riscv_virt_acpi_setup(RISCVVirtState *vms);
>   
> +unsigned int virt_get_caches(CPUCoreCaches *caches);
> +
>   /*
>    * The virt machine physical address space used by some of the devices
>    * namely ACLINT, PLIC, APLIC, and IMSIC depend on number of Sockets,


