Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02218606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vDb3rhKP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXYS-0004f7-5m; Mon, 07 Dec 2026 07:10:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXYO-0004eI-3P; Mon, 07 Dec 2026 07:10:48 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaXYH-0006hr-TC; Mon, 07 Dec 2026 07:10:46 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=zRods3Juv9JF2tXEBRy7+ciq0SlArvuS5zPXftLTt3I=;
 b=vDb3rhKPMqXqMVol3AOHoXB1tbKSlmVJrPSuALmDvyHgxIpCSpdIPx9W/LPtUW/mxL/lniAeq
 LrGzK+uHyy5dCaAoq9hOJYjdU8Z426Zu/4F2QB4H0HXf/qqwADSoPWRGGzU8ydSOpdUfYYR7sIh
 rPJsyHemvicgupxplhiIeek=
Received: from mail.maildlp.com (unknown [172.19.163.214])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjgr12sSjzKm4y;
 Mon,  7 Dec 2026 20:09:05 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 96E274057C;
 Mon,  7 Dec 2026 20:10:33 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 20:10:32 +0800
Message-ID: <9e62c00e-9e45-43bb-9e9c-b8934c3cb72a@huawei.com>
Date: Mon, 7 Dec 2026 20:10:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 34/37] hw/arm/virt: Wire MSC error and overflow interrupts
 to the GIC
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_E3765EAA6D66F47871052AAD65C21FD1F905@qq.com>
 <20261103033032.1a097d66@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103033032.1a097d66@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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



在 2026/11/3 11:30, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:54 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Each board-created MSC gets two free SPIs above the platform bus range
>> (MPAM_SPI_BASE = 112 + PLATFORM_BUS_NUM_IRQS), connected to the GIC
>> (sysbus irq outputs [0] error, [1] overflow, both level).  The
>> assigned GSIVs (SPI + 32) are recorded as err-gsiv/oflow-gsiv qdev
>> properties, which the ACPI MPAM table already reports.
>>
>> Guest-verified on virt,mpam=on gic-v3 with linux 7.3.0-rc6:
>> /proc/interrupts lists mpam:msc:error on hwirq 208/210/212 Level, no
>> error storms, full resctrl regression suite passes.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  hw/arm/virt.c | 59 +++++++++++++++++++++++++++++++++++++++++++++------
>>  1 file changed, 53 insertions(+), 6 deletions(-)
>>
>> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
>> index 1bcdd20..4ef7aed 100644
>> --- a/hw/arm/virt.c
>> +++ b/hw/arm/virt.c
>> @@ -2144,8 +2144,35 @@ static void create_virtio_iommu_dt_bindings(VirtMachineState *vms)
>>  #define MPAM_VIRT_NUM_PARTID     256
>>  #define MPAM_VIRT_NUM_INTPARTID  32
>>  
>> +/*
>> + * MPAM MSC wired interrupts start above the platform bus SPI range
>> + * (112 .. 112 + PLATFORM_BUS_NUM_IRQS - 1).  Two lines per MSC.
>> + */
>> +#define MPAM_SPI_BASE   (112 + PLATFORM_BUS_NUM_IRQS)
>> +
>> +/*
>> + * Hand a not-yet-realized MSC its two wired interrupt SPIs (error first,
>> + * overflow second — the sysbus_init_irq() order in hw/arm/mpam.c), and
>> + * record the GSIVs (INTID = SPI + 32) the ACPI MPAM table must report.
>> + */
>> +static void mpam_msc_assign_irqs(DeviceState *dev,
>> +                                 int *err_spi, int *oflow_spi, int *next_spi)
>> +{
>> +    if (*next_spi + 1 >= NUM_IRQS) {
> 
> + 2 ?  Seems more logical as you are going to use 2 of them.

Agree.

> 
>> +        error_report("virt: out of SPIs for MPAM MSC interrupts");
>> +        exit(1);
>> +    }
>> +    *err_spi = (*next_spi)++;
>> +    *oflow_spi = (*next_spi)++;
>> +
>> +    object_property_set_int(OBJECT(dev), "err-gsiv", *err_spi + 32,
>> +                            &error_fatal);
>> +    object_property_set_int(OBJECT(dev), "oflow-gsiv", *oflow_spi + 32,
>> +                            &error_fatal);
>> +}
>> +
>>  static void create_mpam_msc_cache(VirtMachineState *vms, int level,
>> -                                  hwaddr *base)
>> +                                  hwaddr *base, int *next_spi)
>>  {
>>      MachineState *ms = MACHINE(vms);
>>      const CPUArchIdList *cpu_list = ms->possible_cpus;
>> @@ -2180,13 +2207,14 @@ static void create_mpam_msc_cache(VirtMachineState *vms, int level,
>>      }
>>  
>>      for (i = 0; i < cpu_list->len; i += step) {
>> +        int err_spi, oflow_spi;
>> +
>>          dev = qdev_new(TYPE_MPAM_MSC_CACHE);
>>          object_property_set_uint(OBJECT(dev), "num-ris", 1, &error_fatal);
>>          object_property_set_uint(OBJECT(dev), "num-partid",
>>                                   MPAM_VIRT_NUM_PARTID, &error_fatal);
>>          object_property_set_uint(OBJECT(dev), "num-int-partid",
>> -                                 MPAM_VIRT_NUM_INTPARTID,
>> -                                 &error_fatal);
>> +                                 MPAM_VIRT_NUM_INTPARTID, &error_fatal);
> Push that back to where it was introduced, not here.

Agree.

> 
>>          object_property_set_uint(OBJECT(dev), "cache-level", level,
>>                                   &error_fatal);
>>          object_property_set_uint(OBJECT(dev), "cache-type", UNIFIED_CACHE,
>> @@ -2196,8 +2224,13 @@ static void create_mpam_msc_cache(VirtMachineState *vms, int level,
> ...
> 
>>      } else {
>>          int count_with_mem = 0;
>> +        int err_spi, oflow_spi;
>>  
>>          for (i = 0; i < ms->numa_state->num_nodes; i++) {
>>              if (ms->numa_state->nodes[i].node_mem) {
>> @@ -2252,14 +2295,18 @@ static void create_mpam_msc(VirtMachineState *vms, Error **errp)
>>          object_property_set_uint(OBJECT(dev), "num-int-partid",
>>                                   2, /* extreme narrowing */
>>                                   &error_fatal);
>> -
> If you don't want this white space, figure out where it came from in earlier
> patch and never introduce it.  Let's keep these patches tidy!

Yes, this is not necessary

> 
>> +        mpam_msc_assign_irqs(dev, &err_spi, &oflow_spi, &next_spi);
>>          sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
>>          sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, base);
>> +        sysbus_connect_irq(SYS_BUS_DEVICE(dev), 0,
>> +                           qdev_get_gpio_in(vms->gic, err_spi));
>> +        sysbus_connect_irq(SYS_BUS_DEVICE(dev), 1,
>> +                           qdev_get_gpio_in(vms->gic, oflow_spi));
>>          base += MPAM_SIZE;
>>      }
>>  
>> -    create_mpam_msc_cache(vms, 3, &base);
>> -    create_mpam_msc_cache(vms, 2, &base);
>> +    create_mpam_msc_cache(vms, 3, &base, &next_spi);
>> +    create_mpam_msc_cache(vms, 2, &base, &next_spi);
>>  }
>>  
>>  static void create_pcie(VirtMachineState *vms)
> 


