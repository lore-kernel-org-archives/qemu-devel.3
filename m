Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AE6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kW5copH0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaSup-0004KO-W5; Mon, 07 Dec 2026 02:13:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaSuf-0004HQ-2n; Mon, 07 Dec 2026 02:13:29 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaSub-0001XD-JH; Mon, 07 Dec 2026 02:13:28 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=Uf4EfiCQK13ieNp3rKngbw2AAPZkeVh/NimdZSYohB8=;
 b=kW5copH0AMobT25NT9ZnBUIfSuvhTBiSUx6NVJJnTnGas8ppHPA0JCZRaNscycVVRoCW+zQpp
 7Jm1m19EGOAKokZtdlyRGCbV252ajkla/p0UCBF4eIN+16n3WZKMAtVi2cPR3qq2pdqm+IPhHKJ
 RlkT7LrzevVHCI+/SZcrOks=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjYDb2wYSzKmSs;
 Mon,  7 Dec 2026 15:11:27 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 7A61C40572;
 Mon,  7 Dec 2026 15:12:55 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 15:12:54 +0800
Message-ID: <ba48c755-14eb-4a6d-9371-4ef101d7cfbe@huawei.com>
Date: Mon, 7 Dec 2026 15:12:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/37] hw/arm/mpam: Add MSMON monitor selection and window
 configuration
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_A8F7986545254D664209D1EB165DCA754605@qq.com>
 <20261103030217.19ec8290@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103030217.19ec8290@jic23-hlaptop>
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
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_NONE=0.001,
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



在 2026/11/3 11:02, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:44 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Add the monitor-side plumbing shared by the monitor types: the
>> MSMON register definitions (MON_SEL, MBWU_FLT/CTL), the per-RIS
>> monitor instance array with the num-mbwu-mon and bw-nominal-bps
>> properties, and the read/write handling of the selection and
>> window registers (monitor/RIS selection with range clamping,
>> filter and control storage, write-one-to-clear overflow status).
>>
>> The monitor selection resolves a (RIS, monitor) pair through
>> mpam_mon_ris()/mpam_mbwu_mon(), and mpam_nrw_id_for() maps a
>> filter PARTID onto the internal PARTID whose configuration
>> governs it.  No monitor type is advertised yet; the MBWU counter
>> model arrives with the next patch.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  hw/arm/mpam.c | 134 ++++++++++++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 134 insertions(+)
>>
>> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
>> index b484509..77e0277 100644
>> --- a/hw/arm/mpam.c
>> +++ b/hw/arm/mpam.c
>> @@ -109,6 +109,36 @@ REG32(MPAMF_MBWUMON_IDR, 0x0090)
>>      FIELD(MPAMF_MBWUMON_IDR, HAS_LONG, 30, 1)
>>      FIELD(MPAMF_MBWUMON_IDR, HAS_CAPTURE, 31, 1)
>>  
>> +REG32(MSMON_CFG_MON_SEL, 0x0800)
>> +    FIELD(MSMON_CFG_MON_SEL, MON_SEL, 0, 8)
> This look wrong (LLM found it) seems to be 16 bits.
> Now narrower than that is fine, but we haven't been modifying these
> masks for other field defines to suit what is implemented so
> should look to be consistent.

Good catch! I completely missed that. Will fix in v2.

> 
>> +    FIELD(MSMON_CFG_MON_SEL, RIS, 24, 4)
>> +
>> +REG32(MSMON_CFG_MBWU_FLT, 0x0820)
>> +    FIELD(MSMON_CFG_MBWU_FLT, PARTID, 0, 16)
>> +    FIELD(MSMON_CFG_MBWU_FLT, PMG, 16, 8)
>> +    FIELD(MSMON_CFG_MBWU_FLT, RWBW, 30, 2)
>> +
>> +REG32(MSMON_CFG_MBWU_CTL, 0x0828)
>> +    FIELD(MSMON_CFG_MBWU_CTL, TYPE, 0, 8)
>> +    FIELD(MSMON_CFG_MBWU_CTL, MATCH_PARTID, 16, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, MATCH_PMG, 17, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, SCLEN, 19, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, SUBTYPE, 20, 4)
> 
> 3 bits. There is another field in the top one.
> (LLM spotted this was different from Linux)

Good catch! I completely missed that. Will fix in v2.

> 
>> +    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_FRZ, 24, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_INTR, 25, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, OFLOW_STATUS, 26, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, CAPT_RESET, 27, 1)
>> +    FIELD(MSMON_CFG_MBWU_CTL, CAPT_EVNT, 28, 3)
>> +    FIELD(MSMON_CFG_MBWU_CTL, EN, 31, 1)
>> +
>> +REG32(MSMON_MBWU, 0x0860)           /* 31-bit counter, bit31 NRDY */
>> +REG32(MSMON_MBWU_L, 0x0880)         /* 64-bit counter */
>> +REG32(MSMON_MBWU_CAPTURE, 0x0868)
>> +REG32(MSMON_MBWU_CAPTURE_L, 0x0890)
>> +REG32(MSMON_CAPT_EVNT, 0x0808)
>> +REG32(MSMON_CFG_CSU_FLT, 0x0810)
>> +REG32(MSMON_CFG_CSU_CTL, 0x0818)
>> +
>>  REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
>>  REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
>>  REG32(MPAMF_ERR_MSI_ADDR_H, 0x00e4)
>> @@ -232,6 +262,21 @@ typedef struct MpamfPerNrwId {
>>          uint32_t cfg_mbw_prop;
>>  } MpamfPerNrwId;
>>  
>> +/*
>> + * One MBWU monitor instance.  The counter is lazily advanced on
>> + * access: value = base + rate x (now - t0), where rate is the
>> + * nominal bandwidth scaled by the MBW_MAX fraction of the filtered
>> + * PARTID.  Monitoring therefore reads back values that track the
>> + * configured bandwidth control.
>> + */
>> +typedef struct MpamMbwuMon {
>> +    uint32_t flt;
>> +    uint32_t ctl;
>> +    uint64_t base;
>> +    int64_t t0;
>> +    bool oflow;
>> +} MpamMbwuMon;
>> +
>>  typedef struct Mpamf {
>>      uint64_t idr;
>>      uint32_t iidr;
>> @@ -257,6 +302,8 @@ typedef struct Mpamf {
>>  
>>      MpamfPerNrwId *per_nrw_id;
>>
>> +    MpamMbwuMon *mbwu_mons;
>> +
> No blank line here.  Like the one above should have
> been in this patch, this one should be in whatever comes after
> the white space.

Will remove the blank line in v2.

> 
>>  } Mpamf;
>>  
> 
>>  typedef struct MPAMMSCMemState {
>>      MPAMMSCState parent;
>>  } MPAMMSCMemState;
>> @@ -405,6 +497,20 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
>>          return mpamf->csumon_idr;
>>      case A_MPAMF_MBWUMON_IDR:
>>          return mpamf->mbwumon_idr;
>> +    case A_MSMON_CFG_MON_SEL:
>> +        return s->mon_sel;
>> +    case A_MSMON_CFG_MBWU_FLT:
>> +        return mpam_mbwu_mon(s, mpam_mon_ris(s))->flt;
>> +    case A_MSMON_CFG_MBWU_CTL:
>> +    {
>> +        MpamMbwuMon *m = mpam_mbwu_mon(s, mpam_mon_ris(s));
>> +        uint32_t ctl = m->ctl;
>> +
>> +        if (m->oflow) {
>> +            ctl |= R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_MASK;
> 
> See below. Either the write needs to actually clear the bit or this
> side needs to mask it from m->ctl

Has mask the oflow bit.

> 
>> +        }
>> +        return ctl;
>> +    }
>>      case A_MPAMF_ERR_MSI_MPAM:
>>          return mpamf->err_msi_mpam;
>>      case A_MPAMF_ERR_MSI_ADDR_L:
>> @@ -623,6 +729,30 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
>>          mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_pbm[array_offset] = value;
>>          return;
>>      }
>> +    case A_MSMON_CFG_MON_SEL:
>> +        s->mon_sel = value & (R_MSMON_CFG_MON_SEL_MON_SEL_MASK |
>> +                              R_MSMON_CFG_MON_SEL_RIS_MASK);
> 
> Mask on whether HAS_RIS?

Both HAS_RIS and ext RES0.

> 
>> +        return;
>> +    case A_MSMON_CFG_MBWU_FLT:
>> +        mpam_mbwu_mon(s, mpam_mon_ris(s))->flt = value;
> 
> I think this wants a write mask and bits of it are conditional
> on HAS_RWBW as well.

ok.

> 
>> +        return;
>> +    case A_MSMON_CFG_MBWU_CTL:
>> +    {
>> +        MpamMbwuMon *m = mpam_mbwu_mon(s, mpam_mon_ris(s));
>> +
>> +        m->ctl = value;
> 
> Probably wants a write mask as some of this register is read only.
> Given this doesn't mask out the oflow (to match a write one to clear)

It seems write 0 to clear instead of write one to clear.

> and the read path isn't masking that bit out, how does it ever appear to
> clear?
> 
>> +        if (value & R_MSMON_CFG_MBWU_CTL_OFLOW_STATUS_MASK) {
>> +            m->oflow = false;               /* write-one-to-clear */
>> +        }
>> +        return;
>> +    }
>> +    case A_MSMON_CAPT_EVNT:
>> +    case A_MSMON_CFG_CSU_FLT:
>> +    case A_MSMON_CFG_CSU_CTL:
>> +        qemu_log_mask(LOG_UNIMP,
>> +                      "MPAM: cache-usage monitoring not implemented (write %lx)\n",
>> +                      offset);
>> +        return;
> 


