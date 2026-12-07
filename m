Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA265606A6AE
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=E/f6PGMF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaUEc-0002cT-12; Mon, 07 Dec 2026 03:38:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaUER-0002bZ-Pt; Mon, 07 Dec 2026 03:37:59 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaUEJ-0006kJ-PM; Mon, 07 Dec 2026 03:37:57 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=cYCwUlzRgTYlhx6NboYddBeH1RWjdfGxbkb/EMmLF4c=;
 b=E/f6PGMF1sWtZ9ykzBhCrHSVLfCNyASD4ZEL37B0FbmFYOw19NRaqIws5UZgMV2nFA6+UBlFn
 4itK/nt5JiUUhuIQ1FVasd13jzQYw7bkKpqz4dHeAIna+r7U8QD9z9vaZ/XobE8XgmvjRWb5hKl
 BIDX733eHKa+G1gygOcM66s=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jjb6Y1mrwzpSv2;
 Mon,  7 Dec 2026 16:36:21 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id DFFEE2017D;
 Mon,  7 Dec 2026 16:37:44 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:37:44 +0800
Message-ID: <c424d557-f962-4774-9e6a-46a26c5a0aba@huawei.com>
Date: Mon, 7 Dec 2026 16:37:43 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 28/37] hw/arm/mpam: Emulate CSU cache-usage monitoring
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_AC3DAD6EC21E11ED96534A7C86F518684505@qq.com>
 <20261103031852.3bee78fd@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103031852.3bee78fd@jic23-hlaptop>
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



在 2026/11/3 11:18, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:48 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> Add the CSU monitor: MSMON_CFG_CSU_FLT/CTL window configuration
>> (replacing the unimplemented-monitor placeholder), the MSMON_CSU
>> and MSMON_CSU_CAPTURE reads, and the per-RIS monitor array with
>> the num-csu-mon and csu-capacity-bytes properties.  Occupancy is
>> modelled as a snapshot: csu-capacity-bytes scaled by the CPBM
>> portion fraction of the filtered PARTID, so cache-usage readings
>> track the configured CBM.  Writes to the CSU counters are ignored
>> (they probe NRDY; the snapshot is always ready) and CSU
>> monitoring is advertised in MSMON_IDR/CSUMON_IDR on the cache
>> subtype, which lets the driver pick QOS_L2/L3_OCCUP
>> (llc_occupancy).
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Looks good to me.  Probably need some masking though on the writes where
> there are resv bits.

Make sense for me.

> 
>> ---
>>  hw/arm/mpam.c | 99 +++++++++++++++++++++++++++++++++++++++++++++++++--
>>  1 file changed, 97 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
>> index 50c8a8e..6c93ead 100644
>> --- a/hw/arm/mpam.c
>> +++ b/hw/arm/mpam.c
>> @@ -11,6 +11,7 @@
>>  #include "qemu/timer.h"
>>  #include "qemu/host-utils.h"
>>  #include "qemu/bitops.h"
>> +#include "qemu/units.h"
>>  #include "hw/core/irq.h"
>>  #include "hw/core/qdev-properties.h"
>>  #include "hw/core/registerfields.h"
>> @@ -139,8 +140,20 @@ REG32(MSMON_MBWU_L, 0x0880)         /* 64-bit counter */
>>  REG32(MSMON_MBWU_CAPTURE, 0x0868)
>>  REG32(MSMON_MBWU_CAPTURE_L, 0x0890)
>>  REG32(MSMON_CAPT_EVNT, 0x0808)
>> +
>>  REG32(MSMON_CFG_CSU_FLT, 0x0810)
>> +    FIELD(MSMON_CFG_CSU_FLT, PARTID, 0, 16)
>> +    FIELD(MSMON_CFG_CSU_FLT, PMG, 16, 8)
>> +    FIELD(MSMON_CFG_CSU_FLT, XCL, 31, 1)
>> +
>>  REG32(MSMON_CFG_CSU_CTL, 0x0818)
>> +    FIELD(MSMON_CFG_CSU_CTL, TYPE, 0, 8)
>> +    FIELD(MSMON_CFG_CSU_CTL, MATCH_PARTID, 16, 1)
>> +    FIELD(MSMON_CFG_CSU_CTL, MATCH_PMG, 17, 1)
>> +    FIELD(MSMON_CFG_CSU_CTL, EN, 31, 1)
>> +
>> +REG32(MSMON_CSU, 0x0840)             /* 31-bit value, bit31 NRDY */
>> +REG32(MSMON_CSU_CAPTURE, 0x0848)
>>  
>>  REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
>>  REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
>> @@ -282,6 +295,16 @@ typedef struct MpamMbwuMon {
>>      bool oflow;
>>  } MpamMbwuMon;
>>  
>> +/*
>> + * One CSU monitor instance.  Occupancy is modelled as a snapshot: the
>> + * cache capacity scaled by the CPBM portion fraction of the filtered
>> + * PARTID, so cache-usage readings track the configured CBM.
>> + */
>> +typedef struct MpamCsuMon {
>> +    uint32_t flt;
>> +    uint32_t ctl;
>> +} MpamCsuMon;
>> +
>>  typedef struct Mpamf {
>>      uint64_t idr;
>>      uint32_t iidr;
>> @@ -308,6 +331,7 @@ typedef struct Mpamf {
>>      MpamfPerNrwId *per_nrw_id;
>>  
>>      MpamMbwuMon *mbwu_mons;
>> +    MpamCsuMon *csu_mons;
>>  
>>  } Mpamf;
>>  
>> @@ -326,6 +350,8 @@ typedef struct MPAMMSCState {
>>      uint8_t num_ris;
>>      uint32_t num_mbwu_mon;
>>      uint64_t bw_nominal_bps;
>> +    uint32_t num_csu_mon;
>> +    uint64_t csu_capacity;
>>  
>>      /*
>>       * Wired-interrupt GSIVs the board assigned (INTID = SPI + 32).  Zero
>> @@ -468,6 +494,36 @@ static uint64_t mpam_mbwu_value(MPAMMSCState *s, Mpamf *mf, MpamMbwuMon *m)
>>      return v;
>>  }
>>  
>> +static MpamCsuMon *mpam_csu_mon(MPAMMSCState *s, Mpamf *mf)
>> +{
>> +    unsigned mon = FIELD_EX32(s->mon_sel, MSMON_CFG_MON_SEL, MON_SEL);
>> +
>> +    if (mon >= s->num_csu_mon) {
>> +        qemu_log_mask(LOG_GUEST_ERROR,
>> +                      "MPAM: MON_SEL %d out of range (num-csu-mon %d)\n",
>> +                      mon, s->num_csu_mon);
>> +        mon = 0;
>> +    }
>> +    return &mf->csu_mons[mon];
>> +}
>> +
>> +/*
>> + * Snapshot occupancy: the cache capacity scaled by the fraction of CPBM
>> + * portions the filtered PARTID is allowed to occupy.
>> + */
>> +static uint32_t mpam_csu_value(MPAMMSCState *s, Mpamf *mf, MpamCsuMon *m)
>> +{
>> +    if (FIELD_EX32(m->ctl, MSMON_CFG_CSU_CTL, EN) &&
>> +        FIELD_EX32(m->ctl, MSMON_CFG_CSU_CTL, MATCH_PARTID)) {
>> +        uint32_t partid = FIELD_EX32(m->flt, MSMON_CFG_CSU_FLT, PARTID);
>> +        uint32_t nrw = mpam_nrw_id_for(s, mf, partid);
>> +        uint32_t cpbm = mf->per_nrw_id[nrw].cfg_cpbm[0];
>> +
>> +        return muldiv64(s->csu_capacity, ctpop32(cpbm), MPAM_CACHE_PART);
>> +    }
>> +    return 0;
>> +}
>> +
>>  typedef struct MPAMMSCMemState {
>>      MPAMMSCState parent;
>>  } MPAMMSCMemState;
>> @@ -563,6 +619,21 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
>>          return mpamf->mbwumon_idr;
>>      case A_MSMON_CFG_MON_SEL:
>>          return s->mon_sel;
>> +    case A_MSMON_CFG_CSU_FLT:
>> +        return mpam_csu_mon(s, mpam_mon_ris(s))->flt;
>> +    case A_MSMON_CFG_CSU_CTL:
>> +        return mpam_csu_mon(s, mpam_mon_ris(s))->ctl;
>> +    case A_MSMON_CSU ... (A_MSMON_CSU + 3):
>> +    case A_MSMON_CSU_CAPTURE ... (A_MSMON_CSU_CAPTURE + 3):
>> +    {
>> +        uint32_t v = mpam_csu_value(s, mpam_mon_ris(s),
>> +                                    mpam_csu_mon(s, mpam_mon_ris(s)));
>> +        hwaddr off = (offset >= A_MSMON_CSU_CAPTURE) ?
>> +                     offset - A_MSMON_CSU_CAPTURE : offset - A_MSMON_CSU;
>> +
>> +        /* NRDY (bit 31) is never set: the snapshot is always ready */
>> +        return extract32(v, off * 8, 32 - off * 8);
>> +    }
>>      case A_MSMON_CFG_MBWU_FLT:
>>          return mpam_mbwu_mon(s, mpam_mon_ris(s))->flt;
>>      case A_MSMON_CFG_MBWU_CTL:
>> @@ -879,11 +950,23 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
>>          m->t0 = qemu_clock_get_ns(QEMU_CLOCK_HOST);
>>          return;
>>      }
>> -    case A_MSMON_CAPT_EVNT:
>>      case A_MSMON_CFG_CSU_FLT:
>> +        mpam_csu_mon(s, mpam_mon_ris(s))->flt = value;
>> +        return;
>>      case A_MSMON_CFG_CSU_CTL:
>> +        mpam_csu_mon(s, mpam_mon_ris(s))->ctl = value;
>> +        return;
>> +    case A_MSMON_CSU:
>> +    case A_MSMON_CSU_CAPTURE:
>> +        /*
>> +         * The driver pokes these with MSMON___NRDY to probe whether the
>> +         * counter needs polling.  Ignoring the write leaves the snapshot
>> +         * permanently ready, which is what the emulation models.
>> +         */
>> +        return;
>> +    case A_MSMON_CAPT_EVNT:
>>          qemu_log_mask(LOG_UNIMP,
>> -                      "MPAM: cache-usage monitoring not implemented (write %lx)\n",
>> +                      "MPAM: capture events not implemented (write %lx)\n",
>>                        offset);
>>          return;
>>      case A_MPAMF_ECR:
>> @@ -941,6 +1024,7 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
>>          s->mpamf[i].per_nrw_id = g_new0(MpamfPerNrwId, s->num_int_partid);
>>          s->mpamf[i].cfg_intpartid = g_new0(uint32_t, s->num_partid);
>>          s->mpamf[i].mbwu_mons = g_new0(MpamMbwuMon, s->num_mbwu_mon);
>> +        s->mpamf[i].csu_mons = g_new0(MpamCsuMon, s->num_csu_mon);
>>          /*
>>           * Until resctrl programs the map, wrap each request PARTID onto an
>>           * internal PARTID so the narrowing indirection is always in range.
>> @@ -1088,6 +1172,14 @@ static void mpam_msc_cache_realize(DeviceState *dev, Error **errp)
>>          mpamf->mbwumon_idr = FIELD_DP32(mpamf->mbwumon_idr,
>>                                          MPAMF_MBWUMON_IDR, HAS_RWBW, 1);
>>  
>> +        if (s->num_csu_mon) {
>> +            mpamf->msmon_idr = FIELD_DP32(mpamf->msmon_idr,
>> +                                          MPAMF_MSMON_IDR, MSMON_CSU, 1);
>> +            mpamf->csumon_idr = FIELD_DP32(mpamf->csumon_idr,
>> +                                           MPAMF_CSUMON_IDR, NUM_MON,
>> +                                           s->num_csu_mon);
>> +        }
>> +
>>          /* Cache specific bit */
>>          mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART, 1);
>>          mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART, 1);
>> @@ -1148,6 +1240,9 @@ static const Property mpam_msc_props[] = {
>>      DEFINE_PROP_UINT32("num-mbwu-mon", MPAMMSCState, num_mbwu_mon, 8),
>>      DEFINE_PROP_UINT64("bw-nominal-bps", MPAMMSCState, bw_nominal_bps,
>>                         10000000000ULL),  /* 10 GB/s default bandwidth */
>> +    DEFINE_PROP_UINT32("num-csu-mon", MPAMMSCState, num_csu_mon, 4),
>> +    DEFINE_PROP_UINT64("csu-capacity-bytes", MPAMMSCState, csu_capacity,
>> +                       32 * MiB),
>>      DEFINE_PROP_UINT32("err-gsiv", MPAMMSCState, err_gsiv, 0),
>>      DEFINE_PROP_UINT32("oflow-gsiv", MPAMMSCState, oflow_gsiv, 0),
>>      DEFINE_PROP_UINT16("node", MPAMMSCState, node, UINT16_MAX),
> 


