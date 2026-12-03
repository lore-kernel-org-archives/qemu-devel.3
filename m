Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FA5606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LCPqUqb1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ0Tk-0003h2-93; Thu, 03 Dec 2026 01:39:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xZ0TZ-0003gR-LH; Thu, 03 Dec 2026 01:39:30 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xZ0TV-0003g0-H6; Thu, 03 Dec 2026 01:39:29 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=20vQOSD+s2ExvdSUSx3x/A3KbCBKRCl0lZKwaaclW+w=;
 b=LCPqUqb1Q7f3Ji1/EuvIFEvEVAmggzwB9vGbPFoxXNXMyCbbRAQEyhyh2q3NtVfEg9zMrWYkn
 6FZOqaqRvpRqnKk2QXLqcZ6GKm4ek6RjZJ+BAy69jEMnzEUcWrFo2hhND/6smPSiLjxlPlv3VQQ
 4JzriZUlqwqiVs0EO0gFR9c=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jg4gb312fzpSx3;
 Thu,  3 Dec 2026 14:37:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id CB8664057F;
 Thu,  3 Dec 2026 14:39:03 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 14:39:03 +0800
Message-ID: <2254ada1-e19c-4ac5-ba22-b0e263a20c35@huawei.com>
Date: Thu, 3 Dec 2026 14:39:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 20/37] hw/arm/virt: Create memory-side MPAM MSCs
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_C40E52C43367C7292B3F69BC13A88845B708@qq.com>
 <20261103020027.395d2fac@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103020027.395d2fac@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/3 10:00, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:40 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> With mpam=on, create one mpam-msc-mem per NUMA node with memory
>> (256 request PARTIDs narrowed to 32 internal PARTIDs), or with
>> mpam-min-msc=on a single shared MSC with one RIS per memory node
>> and extreme narrowing (2 internal PARTIDs).  MSC creation requires
>> NUMA nodes to be specified.  Cache MSC creation arrives with the
>> next patch.
>>
>> Based on an RFC series by Jonathan Cameron, adapted to the current
>> cache topology API (machine_get_cache_topo_level).
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> A couple of formatting suggestions.  Otherwise LGTM
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
>> ---
>>  hw/arm/virt.c | 61 +++++++++++++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 61 insertions(+)
>>
>> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
>> index 3ad7de8..77942e7 100644
>> --- a/hw/arm/virt.c
>> +++ b/hw/arm/virt.c
>> @@ -2144,6 +2144,63 @@ static void create_virtio_iommu_dt_bindings(VirtMachineState *vms)
>>  #define MPAM_VIRT_NUM_PARTID     256
>>  #define MPAM_VIRT_NUM_INTPARTID  32
>>  
>> +static void create_mpam_msc(VirtMachineState *vms, Error **errp)
>> +{
>> +    MachineState *ms = MACHINE(vms);
>> +    DeviceState *dev;
>> +    int i, count = 0;
>> +    hwaddr base = vms->memmap[VIRT_MPAM_MSC].base;
>> +
>> +    if (ms->numa_state->num_nodes == 0) {
>> +        error_setg(errp,
>> +                   "MPAM support requires NUMA nodes to be specified");
>> +        return;
>> +    }
>> +    if (!vms->mpam_min_msc) {
>> +        for (i = 0; i < ms->numa_state->num_nodes; i++) {
> 
> Perhaps pull the declaration of i into each loop just to be
> clear that it is locally scoped.

Yes.

> 
>> +            /* at most 16 mem MSCs (4-bit selector space, SPI budget) */
>> +            if (ms->numa_state->nodes[i].node_mem > 0 && count < 16) {
> Maybe flip logic to reduce indent.
> 	    if (count >= 16)
>                 break;
> 
>             if (ms->numa_state->nodes[i].node_mem <= 0)
>                 continue;


It will be more clear.

> 
>             dev = ...
> 
>> +                dev = qdev_new(TYPE_MPAM_MSC_MEM);
>> +
>> +                object_property_set_uint(OBJECT(dev), "node", i,
>> +                                         &error_fatal);
> 
> Perhaps with slightly lower indent and going a touch over 80 these might fit
> on fewer lines.
> 
>> +                object_property_set_uint(OBJECT(dev), "num-ris", 1,
>> +                                         &error_fatal);
>> +                object_property_set_uint(OBJECT(dev), "num-partid",
>> +                                         MPAM_VIRT_NUM_PARTID,
>> +                                         &error_fatal);
>> +                object_property_set_uint(OBJECT(dev), "num-int-partid",
>> +                                         MPAM_VIRT_NUM_INTPARTID,
>> +                                         &error_fatal);
>> +                sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
>> +                sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, base);
>> +                base += MPAM_SIZE;
>> +                count++;
>> +            }
>> +        }
>> +    } else {
>> +        int count_with_mem = 0;
>> +
>> +        for (i = 0; i < ms->numa_state->num_nodes; i++) {
>> +            if (ms->numa_state->nodes[i].node_mem) {
>> +                count_with_mem++;
>> +            }
>> +        }
>> +        dev = qdev_new(TYPE_MPAM_MSC_MEM);
>> +        object_property_set_uint(OBJECT(dev), "num-ris", count_with_mem,
>> +                                 &error_fatal);
>> +        object_property_set_uint(OBJECT(dev), "num-partid",
>> +                                 MPAM_VIRT_NUM_PARTID, &error_fatal);
>> +        object_property_set_uint(OBJECT(dev), "num-int-partid",
>> +                                 2, /* extreme narrowing */
>> +                                 &error_fatal);

And a large amount of code is repeated for the if/else branch, we can
extract a function for reuse.

>> +
>> +        sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
>> +        sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, base);
>> +        base += MPAM_SIZE;
>> +    }
>> +}
> 


