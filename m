Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2181C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=02a0VZaK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPha-0005ma-8s; Fri, 04 Dec 2026 04:35:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xZPhV-0005m0-2D; Fri, 04 Dec 2026 04:35:33 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xZPhQ-0002JT-CW; Fri, 04 Dec 2026 04:35:32 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=i8vc8aJk5aITatq1Wu4bP2DYUkCk3muiFnX5uuKwSWs=;
 b=02a0VZaKvfeq68hvTglCNbXGcX9thhk1mDqITxb/H3tvoC/MWBhsVIWNfLxvrgzsC3hXnyu3M
 MDlq+4CBpFxR+p0TI55wmXbdEd/6APcw27h1rD/ydD2t87XwUXHyN1cJz6efjJ9s7iVlAdOlYZO
 Z40auMLDwelyjVzK1uWAtZk=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jgmXJ1R0bzpStH;
 Fri,  4 Dec 2026 17:33:52 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 8CD5A20333;
 Fri,  4 Dec 2026 17:35:10 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 17:35:09 +0800
Message-ID: <3eece0dc-b8cf-4049-8f5f-96d983093ba2@huawei.com>
Date: Fri, 4 Dec 2026 17:35:09 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 23/37] hw/acpi: Build the MPAM ACPI table
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_CCF4A4F14E44206EDE9A4871CF981EA7AE0A@qq.com>
 <20261103024750.35a367ca@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103024750.35a367ca@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.218;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout03.his.huawei.com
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



在 2026/11/3 10:47, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:43 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Assemble the MPAM table when vms->mpam is set: walk the QOM tree
>> for the board-created MSCs and emit each as a memory-controller or
>> cache-controller node with its MMIO base, wired interrupt GSIVs
>> and per-RIS locators -- per-node instances scope their locator to
>> their own NUMA node, single-MSC instances span every memory node,
>> and cache nodes carry the PPTT-referencing cache id.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> One thing around IDs I don't follow. See below.
> 
>> ---
>>  hw/arm/virt-acpi-build.c | 101 +++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 101 insertions(+)
>>
>> diff --git a/hw/arm/virt-acpi-build.c b/hw/arm/virt-acpi-build.c
>> index 871ee45..3b71af9 100644
>> --- a/hw/arm/virt-acpi-build.c
>> +++ b/hw/arm/virt-acpi-build.c
>> @@ -985,6 +985,102 @@ static void build_msc_cache_controller(GArray *table_data, int identifier,
>>      }
>>  }
>>  
>> +struct mpam_stat {
>> +    MachineState *ms;
>> +    GArray *table_data;
>> +    hwaddr base_addr;
>> +    int count;
>> +    int cpu_count;
>> +    uint32_t mpam_id; /* Just needs to be unique */
>> +};
>> +
>> +static int mpam_add_msc(Object *obj, void *opaque)
>> +{
>> +    if (object_dynamic_cast(obj, TYPE_MPAM_MSC_MEM)) {
>> +        struct mpam_stat *mpam_s = opaque;
>> +        SysBusDevice *s = SYS_BUS_DEVICE(obj);
>> +        int num_ris = object_property_get_uint(obj, "num-ris", &error_fatal);
>> +        uint32_t oflow_gsiv = object_property_get_uint(obj, "oflow-gsiv",
>> +                                                       &error_fatal);
>> +        uint32_t err_gsiv = object_property_get_uint(obj, "err-gsiv",
>> +                                                     &error_fatal);
>> +        uint64_t *ids = g_new0(uint64_t, num_ris);
>> +        int j = 0;
>> +        int i;
>> +
>> +        /*
>> +         * Locator for each RIS.  A per-node instance (node property set)
>> +         * covers exactly its own NUMA node; a single-MSC instance spans
>> +         * every memory-bearing node, one RIS each.
>> +         */
>> +        if (object_property_get_uint(obj, "node", &error_fatal) != UINT16_MAX) {
>> +            ids[j++] = object_property_get_uint(obj, "node", &error_fatal);
> 
> I'm confused.  Why are we setting one id here and the rest below?  What is this
> first id?

The first id is the per-node MSC's own NUMA node; the loop is only for
the single-MSC case that spans all memory nodes.

> 
>> +        }
>> +        for (i = 0; i < mpam_s->ms->numa_state->num_nodes; i++) {
> 
>        for (int i = 0;
> to keep the scope clearly defined.

OK

> 
>> +            if (j >= num_ris) {
>> +                break;
>> +            }
>> +            if (mpam_s->ms->numa_state->nodes[i].node_mem) {
>> +                ids[j++] = i;
>> +            }
>> +        }
>> +
>> +        build_msc_memory_controller(mpam_s->table_data, mpam_s->count,
>> +                                    s->mmio[0].addr, mpam_s->mpam_id++,
>> +                                    num_ris, ids, oflow_gsiv, err_gsiv);
>> +        mpam_s->count++;
>> +        g_free(ids);
>> +    }
>> +
>> +    if (object_dynamic_cast(obj, TYPE_MPAM_MSC_CACHE)) {
>> +        struct mpam_stat *mpam_s = opaque;
>> +        SysBusDevice *s = SYS_BUS_DEVICE(obj);
>> +        int num_ris = 1;
>> +        uint64_t *ids = g_new0(uint64_t, num_ris);
>> +        uint8_t cache_level = object_property_get_uint(obj, "cache-level",
>> +                                                       &error_fatal);
>> +        uint8_t cache_type = object_property_get_uint(obj, "cache-type",
>> +                                                      &error_fatal);
>> +        uint16_t cpu = object_property_get_uint(obj, "cpu", &error_fatal);
>> +        uint32_t oflow_gsiv = object_property_get_uint(obj, "oflow-gsiv",
>> +                                                       &error_fatal);
>> +        uint32_t err_gsiv = object_property_get_uint(obj, "err-gsiv",
>> +                                                     &error_fatal);
>> +
>> +        ids[0] = PPTT_CACHE_ID(cache_type, cache_level, cpu);
>> +        build_msc_cache_controller(mpam_s->table_data, mpam_s->count,
>> +                                   s->mmio[0].addr, mpam_s->mpam_id++,
>> +                                   num_ris, ids, oflow_gsiv, err_gsiv);
>> +        mpam_s->count++;
>> +        g_free(ids);
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +static void
>> +build_mpam(GArray *table_data, BIOSLinker *linker, VirtMachineState *vms)
>> +{
>> +    AcpiTable table = {
>> +        .sig = "MPAM",
>> +        .rev = 1,
> 
> Is there a reason not to go directly to a newer version?
> Doesn't seem like that much changed and it might save us some churn at 
> somepoint such as when adding mpam_fb option.

mpam_fb is exposed as interface_type PCC (0x0A) while DEN0065 keeps
table   Revision 1 for both 2.0 and 3.0-beta, so .rev = 1 already
matches the newer spec and needs no bump when mpam_fb is added.

> 
>> +        .oem_id = vms->oem_id,
>> +        .oem_table_id = vms->oem_table_id,
>> +    };
>> +    struct mpam_stat mpam_s = {
>> +        .ms = MACHINE(vms),
>> +        .count = 0,
>> +        .base_addr = vms->memmap[VIRT_MPAM_MSC].base,
>> +        .table_data = table_data,
>> +    };
>> +
>> +    acpi_table_begin(&table, table_data);
>> +
>> +    object_child_foreach_recursive(object_get_root(), mpam_add_msc, &mpam_s);
>> +
>> +    acpi_table_end(linker, &table);
>> +}
> 


