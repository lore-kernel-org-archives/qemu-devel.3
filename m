Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5B8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5WF5vgdm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYKq3-0001RC-8p; Tue, 01 Dec 2026 05:11:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xYKpk-0001Lh-6t; Tue, 01 Dec 2026 05:11:36 -0500
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xYKpg-0004RT-NT; Tue, 01 Dec 2026 05:11:35 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=Zi+aitJ2GKgYr3y0dQRBYFsj0rahvHwHAsTzO9kpsAk=;
 b=5WF5vgdma/sHFinS2aF9AAJo7uK9aQova/Q5JW18gY4uTCA1e8+1dAQDzmgu+G1IGOx8atb0d
 i9QHRcufdEb+i0PRr4MONgDvoKQ15bAE71BghJ9YBd/oDMMYAw0lFNx4LmPaS+lgWR8A0IzdLzF
 wpYYMuv41KzjR21fCYBPUY8=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jdxTH1DnpzcbMh;
 Tue,  1 Dec 2026 18:09:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id B8173202E6;
 Tue,  1 Dec 2026 18:11:11 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 18:11:11 +0800
Message-ID: <9ff1fccc-a803-47ae-9fce-8ce6d70e0372@huawei.com>
Date: Tue, 1 Dec 2026 18:11:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/37] hw/arm/mpam: Add mpam-msc-mem memory-side MSC
 subtype
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016094733.1898485-1-2118537295@qq.com>
 <tencent_2A6A4523CD66C21191EC56406A7866E2B805@qq.com>
 <20261103010508.4e123573@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103010508.4e123573@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.217;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout02.his.huawei.com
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



在 2026/11/3 9:05, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 17:47:01 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>


Hi Jonathan,

>>
>> Add the mpam-msc-mem subtype for memory-side components.  Its
>> realize assembles the identity view of MPAMF_IDR (PARTID space,
>> optional RIS support, HAS_ESR/HAS_EXTD_ESR, HAS_PARTID_NRW when
>> the internal PARTID space is smaller) plus IIDR/AIDR, and
>> advertises no partitioning features yet: the bandwidth controls
>> come with the MBW patch.
>>
>> Based on an RFC series by Jonathan Cameron.
>>
>> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> Just some minor comments, mostly about comments I left lying around
> that I now don't see any purpose in keeping.
> 
> 
>> ---
>>  hw/arm/mpam.c | 68 +++++++++++++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 68 insertions(+)
>>
>> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
>> index b1d6472..8a85c3b 100644
>> --- a/hw/arm/mpam.c
>> +++ b/hw/arm/mpam.c
>> @@ -260,8 +260,15 @@ typedef struct MPAMMSCState {
>>  
>>  } MPAMMSCState;
>>  
>> +typedef struct MPAMMSCMemState {
>> +    MPAMMSCState parent;
>> +} MPAMMSCMemState;
>> +
>>  DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
>>  
>> +DECLARE_INSTANCE_CHECKER(MPAMMSCMemState, MPAM_MSC_MEM_DEVICE,
>> +                         TYPE_MPAM_MSC_MEM);
>> +
>>  static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
>>                                    unsigned size)
>>  {
>> @@ -367,6 +374,52 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
>>      sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
>>  }
>>  
>> +static void mpam_msc_mem_realize(DeviceState *dev, Error **errp)
>> +{    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
>> +    int i;
>> +
>> +    mpam_msc_realize(dev, errp);
>> +
>> +    for (i = 0; i < s->num_ris; i++) {
>     for (int i = 0; ..

OK.

> 
>> +        Mpamf *mpamf = &s->mpamf[i];
>> +
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, PART_ID_MAX,
>> +                                s->num_partid - 1);
>> +        /* No PCMG for now */
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, PMG_MAX, 0);
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, EXT, 1);
> 
> I guess if being flexible this would emulate with and without
> EXT, but meh, not sure it adds much value.

It seems that this EXT bit only affects whether MPAMF_IDR is 32-bit or
64-bit?

Maybe we implement it as 64-bit but use default values for the upper 32
bits.

> 
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_RIS, s->num_ris > 1);
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, RIS_MAX,
>> +                                  s->num_ris > 1 ? s->num_ris - 1 : 0);
>> +         /* Optional - test with and without */
> 
> Should drop that comment, or add the ability to test with and without

OK, will drop the comment.

> - honestly I'm not sure which field that was even referring too as
> kind of applies to all the HAS_ ones.


Does it mean that error reporting on invalid parameters is not implemented?

> 
> 
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_ESR, 1);
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_EXTD_ESR, 1);
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW,
>> +                                s->num_int_partid < s->num_partid);
>> +
>> +        /* We won't implement any implementation specific stuff */
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, NO_IMPL_PART, 1);
>> +        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, NO_IMPL_MSMON, 1);
>> +
>> +        mpamf->iidr = FIELD_DP64(mpamf->iidr, MPAMF_IIDR, IMPLEMENTER,
>> +                                 MPAM_IIDR_IMPLEMENTER);
>> +        mpamf->iidr = FIELD_DP64(mpamf->iidr, MPAMF_IIDR, REVISION, 0);
>> +        mpamf->iidr = FIELD_DP64(mpamf->iidr, MPAMF_IIDR, VARIANT, 0);
>> +        /* FIXME get allocation for this emulation */
> 
> That still needs fixing before this can be merged. If sticking to Hisilicon
> implementer, need to get one set aside so it is never real hardware - just
> in case we run into problems.
> 
> Or... Use implementer 0 which is reserved for software use on CPUs and
> hence I assume is fine here?  Maybe then set the product ID to 'Q' like
> the gicv2m emulation does?

I will use 0  and 'Q' here.


Thanks,
Jinjie

> 
> 
>> +        mpamf->iidr = FIELD_DP64(mpamf->iidr, MPAMF_IIDR, PRODUCT_ID, 42);
> 
> :)  I was clearly having one of those sorts of days.
> 
>> +
>> +        mpamf->aidr = FIELD_DP64(mpamf->aidr, MPAMF_AIDR, ARCH_MINOR_REV, 1);
>> +        mpamf->aidr = FIELD_DP64(mpamf->aidr, MPAMF_AIDR, ARCH_MAJOR_REV, 1);
>> +
>> +        if (s->num_int_partid < s->num_partid) {
>> +            mpamf->partid_nrw_idr = FIELD_DP32(mpamf->partid_nrw_idr,
>> +                                               MPAMF_PARTID_NRW_IDR,
>> +                                               INTPARTID_MAX,
>> +                                               s->num_int_partid - 1);
>> +        }
>> +    }
>> +}
> 


