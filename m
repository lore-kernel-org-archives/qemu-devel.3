Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B70D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YLde7lMY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXa8-0005Gk-8v; Mon, 07 Dec 2026 07:12:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXZG-000504-Jz; Mon, 07 Dec 2026 07:11:52 -0500
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXZC-0005wn-KF; Mon, 07 Dec 2026 07:11:41 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=JTX1Tex9uuHPPZes4Lsebb+651uyfD9gzCRnXfefZPI=;
 b=YLde7lMYTXoC+LAlL4fjyYvQaxlga0U0egO2oSgmdwaCKAbmdpTXrKU/ybuRW/GhPN5o+cRzc
 bf/aKC5l+2lBNCn0Ws/wnMt3jzbJqE3k9POL4C0CHOmczddQF1wBswRG7aDQzfGGQXDqRQ9bTPE
 n4xtnkJz4tDB4lNfgL6swp8=
Received: from mail.maildlp.com (unknown [172.19.162.144])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jjgs75J8czRhTY;
 Mon,  7 Dec 2026 20:10:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 8B1214056E;
 Mon,  7 Dec 2026 20:11:31 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 20:11:30 +0800
Message-ID: <b306f853-0ddc-4616-b004-519a5499db48@huawei.com>
Date: Mon, 7 Dec 2026 20:11:30 +0800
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.221;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout06.his.huawei.com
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

Agree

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


