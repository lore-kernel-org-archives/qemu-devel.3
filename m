Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77A5606A334
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oc8gBSht
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaUup-0007gs-SA; Mon, 07 Dec 2026 04:21:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaUue-0007g4-0D; Mon, 07 Dec 2026 04:21:36 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaUuX-0004mE-MT; Mon, 07 Dec 2026 04:21:35 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=7ozG5Ia1aupc0LNKLigGlDTPPSNkwLfpcVI/EF1TzWs=;
 b=oc8gBShtpJIYAQb5981deIGyr4bKrC/KZdHXoILjAXiNyD1UNKoq2C5fJDfDTsgFB3YkzJ8+/
 mKOZBf+E1chKQ7INFaxNT6r5yEHqhbYbyIXW3NHjyDBw6xnbW6dkF3fByV0uuPr7yRhI3+GX5Jg
 0NG1DTa4vEL9QUQX5/m1A9k=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jjc4v3HfhzpSv2;
 Mon,  7 Dec 2026 17:19:59 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 2C8C540537;
 Mon,  7 Dec 2026 17:21:23 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 17:21:22 +0800
Message-ID: <f012a8ec-ab6e-41bf-b51b-5b0dc2f42a83@huawei.com>
Date: Mon, 7 Dec 2026 17:21:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 31/37] hw/arm/mpam: Add device reset and power-on state
 initialisation
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_A847C7182BCA69DC138B882EB70852E13308@qq.com>
 <20261103032253.01faabaf@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103032253.01faabaf@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/3 11:22, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:51 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Move the power-on initialisation out of realize into
>> mpam_msc_state_init() (shared with the new legacy reset callback):
>> selection state and ECR/ESR cleared, per-RIS partition and monitor
>> storage zeroed, the PARTID narrowing map identity-wrapped so the
>> indirection is always in range before the driver programs it, and
>> MBW_MAX reset to 0xffff (full bandwidth) -- an unprogrammed PARTID
>> must not read as zero bandwidth.
>>
>> Also fix the realize error message for num-partid == 0, which
>> repeated the num-ris text.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> I'd push the refactor back to the original introduction. Reduces churn
> and then is trivial to use here in the reset.

Make sense for me, have merged it to the original introduction patch.

> 
>> ---
>>  hw/arm/mpam.c | 78 +++++++++++++++++++++++++++++++++++++++------------
>>  1 file changed, 60 insertions(+), 18 deletions(-)
>>
>> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
>> index fe78adb..c4a7567 100644
>> --- a/hw/arm/mpam.c
>> +++ b/hw/arm/mpam.c
>> @@ -1041,6 +1041,63 @@ static const MemoryRegionOps mpam_msc_ops = {
>>      },
>>  };
>>  
>> +
>> +/*
>> + * Power-on state of the MSC, shared between realize and reset: ID narrowing
>> + * map identity-wrapped, partition config at reset values, monitors off.
>> + */
>> +static void mpam_msc_state_init(MPAMMSCState *s)
>> +{
>> +    int i;
>> +
>> +    s->ris = 0;
>> +    s->part_sel = 0;
>> +    s->internal_part_sel = false;
>> +    s->mon_sel = 0;
>> +    s->ecr = 0;
>> +    s->esr = 0;
>> +
>> +    for (i = 0; i < s->num_ris; i++) {
>> +        Mpamf *mpamf = &s->mpamf[i];
>> +        int p;
>> +
>> +        mpamf->ecr = 0;
>> +        mpamf->esr = 0;
>> +        memset(mpamf->per_nrw_id, 0,
>> +               sizeof(MpamfPerNrwId) * s->num_int_partid);
>> +        memset(mpamf->cfg_intpartid, 0,
>> +               sizeof(uint32_t) * s->num_partid);
>> +        memset(mpamf->mbwu_mons, 0,
>> +               sizeof(MpamMbwuMon) * s->num_mbwu_mon);
>> +        memset(mpamf->csu_mons, 0, sizeof(MpamCsuMon) * s->num_csu_mon);
>> +
>> +        /*
>> +         * Until resctrl programs the map, wrap each request PARTID onto an
>> +         * internal PARTID so the narrowing indirection is always in range.
>> +         */
>> +        for (p = 0; p < s->num_partid; p++) {
>> +            mpamf->cfg_intpartid[p] = p % s->num_int_partid;
>> +        }
>> +        /*
>> +         * per_nrw_id is indexed by INTERNAL PARTID: it has
>> +         * num_int_partid entries, not num_partid.  Writing it with the
>> +         * request-PARTID count overflowed the allocation by 224 entries
>> +         * (malloc(): corrupted top size once the struct grew).
>> +         */
>> +        for (p = 0; p < s->num_int_partid; p++) {
>> +            /* MBW_MAX resets to full bandwidth on real hardware */
>> +            mpamf->per_nrw_id[p].cfg_mbw_max = 0xffff;
>> +        }
>> +    }
>> +}
>> +
>> +static void mpam_msc_reset(DeviceState *dev)
>> +{
>> +    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
>> +
>> +    mpam_msc_state_init(s);
>> +}
>> +
>>  static void mpam_msc_realize(DeviceState *dev, Error **errp)
>>  {
>>      MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
>> @@ -1052,7 +1109,7 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
>>          return;
>>      }
>>      if (s->num_partid == 0) {
>> -        error_setg(errp, "num-ris must be <= 16");
>> +        error_setg(errp, "num-partid must be nonzero");
>>          return;
>>      }
>>      if (s->num_int_partid == 0) {
>> @@ -1061,28 +1118,12 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
>>  
>>      s->mpamf = g_new0(Mpamf, s->num_ris);
>>      for (i = 0; i < s->num_ris; i++) {
>> -        int p;
>> -
>>          s->mpamf[i].per_nrw_id = g_new0(MpamfPerNrwId, s->num_int_partid);
>>          s->mpamf[i].cfg_intpartid = g_new0(uint32_t, s->num_partid);
>>          s->mpamf[i].mbwu_mons = g_new0(MpamMbwuMon, s->num_mbwu_mon);
>>          s->mpamf[i].csu_mons = g_new0(MpamCsuMon, s->num_csu_mon);
>> -        /*
>> -         * Until resctrl programs the map, wrap each request PARTID onto an
>> -         * internal PARTID so the narrowing indirection is always in range.
>> -         */
>> -        for (p = 0; p < s->num_partid; p++) {
>> -            s->mpamf[i].cfg_intpartid[p] = p % s->num_int_partid;
>> -        }
>> -        /*
>> -         * per_nrw_id is indexed by INTERNAL PARTID: it has num_int_partid
>> -         * entries, not num_partid.
>> -         */
>> -        for (p = 0; p < s->num_int_partid; p++) {
>> -            /* MBW_MAX resets to full bandwidth on real hardware */
>> -            s->mpamf[i].per_nrw_id[p].cfg_mbw_max = 0xffff;
>> -        }
>>      }
>> +    mpam_msc_state_init(s);
>>  
>>      memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
>>                            MPAM_SIZE);
>> @@ -1301,6 +1342,7 @@ static void mpam_msc_init(ObjectClass *klass, const void *data)
>>      DeviceClass *dc = DEVICE_CLASS(klass);
>>  
>>      device_class_set_props(dc, mpam_msc_props);
>> +    device_class_set_legacy_reset(dc, mpam_msc_reset);
>>  }
>>  
>>  static void mpam_msc_mem_init(ObjectClass *klass, const void *data)
> 


