Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57936606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=08TDO9j5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXz3-0000eH-9v; Mon, 07 Dec 2026 07:38:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXyu-0000de-Vq; Mon, 07 Dec 2026 07:38:13 -0500
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXyr-00055Z-Vb; Mon, 07 Dec 2026 07:38:12 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=PzyV4pkR4xmJzNkBh243v3HD41g+R5c+BI0nlhFrC/U=;
 b=08TDO9j5x1BrIamw7Mq5YfAGGFv4sk98XNs32z6htB2uyPQdpLdZZe4EmqQOhWi6c/LVYmDmX
 bPpxz80JsYZwl6hw8ilpZHwo1nxw5UwfYXFt+SXsM6oOHki8Gbdy/Z9hxVL7UOZ7tsUFZemxTkX
 SddScZXlUJDzr0dDIjroucM=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jjhRz6s54z1T4Gd;
 Mon,  7 Dec 2026 20:36:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 194AC4057F;
 Mon,  7 Dec 2026 20:37:55 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 20:37:54 +0800
Message-ID: <25c1fb9f-56c6-4621-839f-a443d5002cfc@huawei.com>
Date: Mon, 7 Dec 2026 20:37:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 35/37] hw/arm/virt: Default to implicit node 0 for MPAM
 without -numa
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_EA6765326D6BC209B1EEF6434A6E46E93805@qq.com>
 <20261103033240.39b521e1@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103033240.39b521e1@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.216;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout01.his.huawei.com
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



在 2026/11/3 11:32, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:55 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Instead of failing with 'MPAM support requires NUMA nodes to be
>> specified', -M virt,mpam=on with no -numa now treats all RAM as one
>> implicit node 0 and creates a single memory MSC for it (node 0, one
>> RIS, same partitioning configuration as a per-node instance).  The
>> ACPI MPAM locator keeps proximity domain 0, which the mainline
>> arm_mpam driver resolves to node 0 via its pxm_to_node()
>> NUMA_NO_NODE fallback; no SRAT is fabricated and the guest stays
>> non-NUMA-aware.  Cache MSC creation is unaffected, and explicit
>> -numa / mpam-min-msc paths are unchanged.
> 
> I'd push this back to where that check was introduced in the earlier
> patch.
> 
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  hw/arm/virt.c | 30 +++++++++++++++++++++++++-----
>>  1 file changed, 25 insertions(+), 5 deletions(-)
>>
>> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
>> index 4ef7aed..ee4308e 100644
>> --- a/hw/arm/virt.c
>> +++ b/hw/arm/virt.c
>> @@ -2244,11 +2244,31 @@ static void create_mpam_msc(VirtMachineState *vms, Error **errp)
>>      hwaddr base = vms->memmap[VIRT_MPAM_MSC].base;
>>  
>>      if (ms->numa_state->num_nodes == 0) {
>> -        error_setg(errp,
>> -                   "MPAM support requires NUMA nodes to be specified");
>> -        return;
>> -    }
>> -    if (!vms->mpam_min_msc) {
>> +        /*
>> +         * No -numa: treat all RAM as one implicit node 0 -- a single
>> +         * memory MSC with one RIS.  The ACPI locator keeps proximity
>> +         * domain 0, which the arm_mpam driver resolves to node 0 via its
>> +         * pxm_to_node() NUMA_NO_NODE fallback; no SRAT is fabricated and
>> +         * the guest stays non-NUMA-aware.
>> +         */
> I lost track, but doesn't this just correspond to 1 node 1 ris?  Why can't
> we use either of the existing paths below having tweaked the number of nodes?

Agree, we can reuse the following code.

> 
>> +        int err_spi, oflow_spi;
>> +
>> +        dev = qdev_new(TYPE_MPAM_MSC_MEM);
>> +        object_property_set_uint(OBJECT(dev), "node", 0, &error_fatal);
>> +        object_property_set_uint(OBJECT(dev), "num-ris", 1, &error_fatal);
>> +        object_property_set_uint(OBJECT(dev), "num-partid",
>> +                                 MPAM_VIRT_NUM_PARTID, &error_fatal);
>> +        object_property_set_uint(OBJECT(dev), "num-int-partid",
>> +                                 MPAM_VIRT_NUM_INTPARTID, &error_fatal);
>> +        mpam_msc_assign_irqs(dev, &err_spi, &oflow_spi, &next_spi);
>> +        sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
>> +        sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, base);
>> +        sysbus_connect_irq(SYS_BUS_DEVICE(dev), 0,
>> +                           qdev_get_gpio_in(vms->gic, err_spi));
>> +        sysbus_connect_irq(SYS_BUS_DEVICE(dev), 1,
>> +                           qdev_get_gpio_in(vms->gic, oflow_spi));
>> +        base += MPAM_SIZE;
>> +    } else if (!vms->mpam_min_msc) {
>>          for (i = 0; i < ms->numa_state->num_nodes; i++) {
>>              /* at most 16 mem MSCs (4-bit selector space, SPI budget) */
>>              if (ms->numa_state->nodes[i].node_mem > 0 && count < 16) {
> 


