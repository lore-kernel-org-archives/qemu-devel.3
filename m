Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0139606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx7FHW3I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2eBfHI0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAie-00006H-2U; Thu, 03 Dec 2026 12:35:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhZ-0007yu-Rj
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:44 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhY-0006wL-1Z
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:37 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmIUF165193
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=GRCTYc8ptaf
 rBbtWTDmRjcDfxTT47RwXnWOWR5WGDXQ=; b=kx7FHW3IGX3FoMU9GYofIi6e8NJ
 3REbtXEZi94Lrq/pOE1vrKbuFAtdoCdWor8WgKQLk4Bt9NyxFoB5/ugviSKPZPnV
 qpFds7gjdlP4fEVVXmFm2jpPqQ3GUbcvrSN8voLQlBlIRQn3Yp5UznHnxhGmsAPl
 v9z4z8PxspuFCJn08sX/AIlBbickuWCa/55g5b/wIvy50TtKnR4VIJBgnmugdey2
 8+wO0DaPgvThaYRF1b18H6uLNjZboZTOXrK+48o6GrN3IN9hc3oO6Zgpov//a9GD
 B/EDyMB6EaG3lD/hxt9ftMFxDlx8oJY3s9FnCqGdf/3eSBGEfj2EbFb9V7A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9akjf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38355b03cb8so13801939eec.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319274; x=1796924074; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GRCTYc8ptafrBbtWTDmRjcDfxTT47RwXnWOWR5WGDXQ=;
 b=b2eBfHI0oFOhPB33sSZtE0kEhOXv3UXp9UxKsZ4RHQaO/8HYYRSmfdz0YjP73wESHS
 WdVOwma3t9O8zHj/Gikk5Pk5ArzHkuBtmde1d9hCREBF3eL8DoUzEuAEx3jYl5lZwBxF
 fC7MGSmSd8crhbet125vDC6PNsW8YBwQsDiMtuUQwax9z75Q4BA+BVi1emPQ9QnfNfpa
 vd4XHOuRP+gvCgbjAQ/WCx0IVoC6eKbdUTxAHnwaiccycL6pZbOV+BzA8bR8izhPtFZn
 l4/fLXqpJWzX7S6oFDo8rI8MXpCHNqg2qz0PWQZpNHDVO3g2oFAitwsQiH0IDrCtQGKg
 uZDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319274; x=1796924074;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GRCTYc8ptafrBbtWTDmRjcDfxTT47RwXnWOWR5WGDXQ=;
 b=XXNQOO7uOuk5LaaeA2ZQWWQhYLDJPzpWzQzzD/vgrJbvx3bJzY7lugVH9FoyR6ypVl
 FyCsjSxhyV6U4l0KBLIOxMz6iI0roRuQWEXyWuk3LK3r2GIPSN9VcqqEVRgP50y1APrK
 2hyz5Br9z+vWga+jphKu9BnzQVIj8oDqbxLPILkroMdLxPkJNju0L8q029ACOAlv/ZJS
 UEbWR3tW/OPzM+Yn+qUPQfbG7yK0lYqH8ziYPA9LGauiWIfoWIdN9VA7XN9sYR+EJq8F
 EJ4YtMVxGuter6OiTBPO2dcaM9e+fUpYcdwbr6IkJs5UHFLbdMlS0kph+ph4tzT90e8e
 kllQ==
X-Gm-Message-State: APuU4Z+4MbDmLNWCpFsjfSWGimiNXIT7IlD/N78WEw2uqYi3DrTQUYP3
 dePTz13aRGDccgwgAkhRNmtqE8RvL6GxDk16aoiiZe+4isz6442VCDieXp2qxtVMAa/c+v001F7
 45lnop3/uLEclNpNCp8x8qf1SYe3PjzR1bC3xsJJhfwU+GO+MQqzZRFbVfyGExjdNiw==
X-Gm-Gg: AZFdTZcYIBenrYRr+fZaZR+pQO4gtJKV2Vl21zrw2yRCZrR3C/5JFV5ezK+9jTvpJWY
 VTIB+TxPMeU+6wNWsZtyGhif2V6wNI8mxdXFZo0cDiAxu/P/sA4UpGrjPwCV4eqY0c0UOJPGTkD
 oB7eXoePviuuE6E/oCC3l2X3XablvQ5H1SKvovzExd+6OWCiSP24/7H3HTrbwmkz9J9dLCxopIQ
 U/y4RBEK2pa+WJyi9zcMNgc/kUBus4FwPy1x4IhEDvrV7q4gKiAHK92VSh9NzFyyyEzMfH9KAgJ
 T5X9MZIqAlaX+ugfzcBW41mcUVQVY5y0u35oGHvBmVfsqhgNkXoKj4xzhAMT+hLqtk9tIFzFHpj
 QMTff8IHhFDmnDyZh2Xde8/heEPY4vQB+gmO1YiBYIAUM3DftCUe+hwE1HjZAiIRgclCGmCF27T
 KwezuRiyrLhYynn6XR/bcAhBWtuaDrgOlfgRYVEwTlP8ZjJXzarJr5TRJsBeVA
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-386a8de2f67mr35329544eec.6.1796319273904; 
 Thu, 03 Dec 2026 09:34:33 -0800 (PST)
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-386a8de2f67mr35329518eec.6.1796319273145; 
 Thu, 03 Dec 2026 09:34:33 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:32 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>,
 Sia Jee Heng <jeeheng.sia@starfivetech.com>
Subject: [PATCH v3 3/6] hw/riscv/virt: Add ACPI PPTT table
Date: Thu,  3 Dec 2026 23:03:55 +0530
Message-ID: <20261203173358.992632-5-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11a82a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Bq6zwJu1AAAA:8 a=20KFwNOVAAAA:8 a=8oLsa9PwzfbqYDICNYYA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-ORIG-GUID: pbGIf6Is0xfZlUKp2a0X_8WuuNpJ7qOP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX2g2j6KHOLEzl
 JNoMAxvhkhM//EQNPV/E55GTBaqo5ZO7AE7BiNod+Gaz6IJdRLIKbGwm4P21oZhosDS7I02d3TE
 7EaN8TCnT3Xsc5itPZy0+yYVQ3JYuc3IbUykdQ2Zf8qIFExU/S/MXVAGBS2YnMsDlLJ5l8WbT+O
 E3GAR3H5PGMGSRhaxubWWV4nNHAsASKUnrQtRkcASM1+Q9OCC7iHggdf75wBeRvdSp5iIy0AhMS
 VLUU6mHtLp+mIOY/iK04tlzWm4U0i1ctnrEFQNlYQtDUodQ0jluIapuhQ8l9/HI9MZhdkz59wUB
 4k4nJ/o3+1u9PFhVX5Q3lP3vaotNGXdGTERNqaAN5FccZIFAW5FtPG2x96+/F7Mqh4JGs0b6L9H
 BRfYtrPwJ/yCa7BmHLtA/9YH4sBrHg2bKKpCtazPP9WgbD8jmVdvTBDTzi23A7gBAQDPlnrTE08
 rZ49yg3ZHdXYu891mhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX3OXn1MASEZIx
 C625sNzmHaI1qyyHAa5GMwaWZjz+UNOWSHBNeMsQEAYkd5hXt9LCSFUFhY4mL8NLbAahaCioeeH
 FtEp8nK6oPpQK+5Hw7z6zdoF7w9dAN8=
X-Proofpoint-GUID: pbGIf6Is0xfZlUKp2a0X_8WuuNpJ7qOP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generate the Processor Properties Topology Table (PPTT) for the RISC-V
virt machine.

Describe the machine using separate L1 data and instruction caches plus
unified L2 and L3 caches, and enable the corresponding cache and cluster
SMP properties.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Signed-off-by: Sia Jee Heng <jeeheng.sia@starfivetech.com>
Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
---
 hw/riscv/virt-acpi-build.c |  7 +++++++
 hw/riscv/virt.c            | 21 +++++++++++++++++++++
 include/hw/riscv/virt.h    |  4 ++++
 3 files changed, 32 insertions(+)

diff --git a/hw/riscv/virt-acpi-build.c b/hw/riscv/virt-acpi-build.c
index 4565359e908c..74a3eec592c4 100644
--- a/hw/riscv/virt-acpi-build.c
+++ b/hw/riscv/virt-acpi-build.c
@@ -882,7 +882,10 @@ static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
     unsigned dsdt, xsdt;
     GArray *tables_blob = tables->table_data;
     MachineState *ms = MACHINE(s);
+    CPUCoreCaches caches[CPU_MAX_CACHES];
+    unsigned int num_caches;
 
+    num_caches = virt_get_caches(caches);
     table_offsets = g_array_new(false, true,
                                 sizeof(uint32_t));
 
@@ -909,6 +912,10 @@ static void virt_acpi_build(RISCVVirtState *s, AcpiBuildTables *tables)
         build_rimt(tables_blob, tables->linker, s);
     }
 
+    acpi_add_table(table_offsets, tables_blob);
+    build_pptt(tables_blob, tables->linker, ms, s->oem_id,
+               s->oem_table_id, num_caches, caches);
+
     acpi_add_table(table_offsets, tables_blob);
 
     if (ms->acpi_spcr_enabled) {
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index ca4d5bc05b52..8fad47d7f5db 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -146,6 +146,21 @@ static void virt_flash_map(RISCVVirtState *s,
                          sysmem, VIRT_FLASH_SECTOR_SIZE);
 }
 
+unsigned int virt_get_caches(CPUCoreCaches *caches)
+{
+    RISCVCPU *cpu = RISCV_CPU(qemu_get_cpu(0));
+    RISCVCPUClass *rcc = RISCV_CPU_GET_CLASS(cpu);
+    const RISCVCPUDef *def = rcc->def;
+
+    if (!def->cache_desc || !def->num_cache_desc) {
+        return 0;
+    }
+
+    g_assert(def->num_cache_desc <= CPU_MAX_CACHES);
+    memcpy(caches, def->cache_desc, def->num_cache_desc * sizeof(*caches));
+    return def->num_cache_desc;
+}
+
 static void create_fdt_socket_plic(RISCVVirtState *s,
                                    int socket,
                                    uint32_t *phandle, uint32_t *intc_phandles,
@@ -1145,6 +1160,12 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
     mc->cpu_index_to_instance_props = riscv_numa_cpu_index_to_props;
     mc->get_default_cpu_node_id = riscv_numa_get_default_cpu_node_id;
     mc->numa_mem_supported = true;
+    mc->smp_props.clusters_supported = true;
+    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L1D] = true;
+    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L1I] = true;
+    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L2] = true;
+    mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L3] = true;
+
     /* platform instead of architectural choice */
     mc->cpu_cluster_has_numa_boundary = true;
     mc->default_ram_id = "riscv_virt_board.ram";
diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
index 63907d736245..62ab6da9488d 100644
--- a/include/hw/riscv/virt.h
+++ b/include/hw/riscv/virt.h
@@ -123,9 +123,13 @@ enum {
 
 #define RISCV_VIRT_UART_BASE_BAUD  230400
 
+#define CPU_MAX_CACHES 16
+
 bool virt_is_iommu_sys_enabled(RISCVVirtState *s);
 void riscv_virt_acpi_setup(RISCVVirtState *vms);
 
+unsigned int virt_get_caches(CPUCoreCaches *caches);
+
 /*
  * The virt machine physical address space used by some of the devices
  * namely ACLINT, PLIC, APLIC, and IMSIC depend on number of Sockets,
-- 
2.43.0


