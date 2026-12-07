Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D6E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b4wP+rru
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaTno-0006jm-1O; Mon, 07 Dec 2026 03:10:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaTnm-0006jZ-HR; Mon, 07 Dec 2026 03:10:26 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xaTni-0004DE-2F; Mon, 07 Dec 2026 03:10:26 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=peB1AUVE4w6K/3xTK7V2TVjt+3Y8Yly3PJt36R9R4bw=;
 b=b4wP+rruvz6Qo5btnrcATg5fGaz5IHkI5C/1JkTVwdG1nJwZCFf5K4s7WyLmKhVr3qmKIHs38
 xKe8Si80HidwP3DJAKTrpK6dpl+9GIwcYCH7PTDZWIyfK1N8Jsi6jDbM879Ec5YLS2YR4oMwKAS
 rC/ZAarq0eO+zf5x4nB2nzM=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjZVd4dLQzKm4k;
 Mon,  7 Dec 2026 16:08:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id B8E2940561;
 Mon,  7 Dec 2026 16:10:09 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:10:09 +0800
Message-ID: <5cd950a0-a5c5-4b17-b2ff-12391bceed71@huawei.com>
Date: Mon, 7 Dec 2026 16:10:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 26/37] hw/arm/mpam: Implement CMIN/CASSOC storage
To: Jonathan Cameron <jic23@kernel.org>, Jinjie Ruan <2118537295@qq.com>
CC: <anisinha@redhat.com>, <armbru@redhat.com>, <eblake@redhat.com>,
 <imammedo@redhat.com>, <michael.roth@amd.com>, <mst@redhat.com>,
 <pbonzini@redhat.com>, <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>,
 <qemu-arm@nongnu.org>
References: <20261016101058.1900808-1-2118537295@qq.com>
 <tencent_F831FACA6B5AD20402E2C3ED9594C28CD806@qq.com>
 <20261103031424.4096a889@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261103031424.4096a889@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/3 11:14, Jonathan Cameron 写道:
> On Fri, 16 Oct 2026 18:10:46 +0800
> Jinjie Ruan <2118537295@qq.com> wrote:
> 
>> From: Jinjie Ruan <ruanjinjie@huawei.com>
>>
>> MPAMF_CCAP_IDR advertised HAS_CMIN/HAS_CASSOC (since the CCAP
>> patch) but the MPAMCFG_CMIN and MPAMCFG_CASSOC registers had no
>> storage or read/write cases, so L2MIN/L3MIN schemata values were
>> dropped and read back as 0.  Add the per-internal-PARTID storage
>> and read/write handling, both guarded on CCAP support.
> 
> The reference to were and fix don't makes sense in this series.
> Rewrite or indeed move the fix so that it was never broken.

OK, will reorder the patch and update it.

> 
>>
>> Also fix the MBW_MIN write mask check, which referenced the CMIN
>> mask (and logged it as "CMAX") since the device model was
>> introduced.
>>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  hw/arm/mpam.c | 36 ++++++++++++++++++++++++++++++++++--
>>  1 file changed, 34 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
>> index 610ae88..1bd76ba 100644
>> --- a/hw/arm/mpam.c
>> +++ b/hw/arm/mpam.c
>> @@ -260,6 +260,8 @@ typedef struct MpamfPerNrwId {
>>          uint32_t cfg_mbw_pbm[(MPAM_MBW_PART + 31) / 32];
>>          uint32_t cfg_pri;
>>          uint32_t cfg_cmax;
>> +        uint32_t cfg_cmin;
>> +        uint32_t cfg_cassoc;
>>          uint32_t cfg_mbw_min;
>>          uint32_t cfg_mbw_max;
>>          uint32_t cfg_mbw_prop;
>> @@ -635,6 +637,20 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset,
>>              return 0;
>>          }
>>          return mpamf->per_nrw_id[nrw_part_sel].cfg_cmax;
>> +    case A_MPAMF_MPAMCFG_CMIN:
>> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART)) {
>> +            qemu_log_mask(LOG_UNIMP,
>> +                "MPAM: Unexpected read of CMIN with no CCAP support\n");
>> +            return 0;
>> +        }
>> +        return mpamf->per_nrw_id[nrw_part_sel].cfg_cmin;
>> +    case A_MPAMF_MPAMCFG_CASSOC:
>> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART)) {
>> +            qemu_log_mask(LOG_UNIMP,
>> +                "MPAM: Unexpected read of CASSOC with no CCAP support\n");
>> +            return 0;
>> +        }
>> +        return mpamf->per_nrw_id[nrw_part_sel].cfg_cassoc;
>>      case A_MPAMF_MPAMCFG_MBW_MIN:
>>          return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_min;
>>      case A_MPAMF_MPAMCFG_MBW_MAX:
>> @@ -746,12 +762,28 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
>>          }
>>          mpamf->per_nrw_id[nrw_part_sel].cfg_cmax = value;
>>          return;
>> -    case A_MPAMF_MPAMCFG_MBW_MIN:
>> +    case A_MPAMF_MPAMCFG_CMIN:
>>          if (value & ~MPAMF_MPAMCFG_CMIN_WRITE_MASK) {
>>              qemu_log_mask(LOG_UNIMP,
>> -                          "MPAM: Unexpected write to CMAX Mask=%x Value=%lx\n",
>> +                          "MPAM: Unexpected write to CMIN Mask=%x Value=%lx\n",
> Fix in original patch.


OK

>>                            MPAMF_MPAMCFG_CMIN_WRITE_MASK, value);
>>          }
>> +        mpamf->per_nrw_id[nrw_part_sel].cfg_cmin = value;
>> +        return;
>> +    case A_MPAMF_MPAMCFG_CASSOC:
>> +        if (value & ~MPAMF_MPAMCFG_CASSOC_WRITE_MASK) {
>> +            qemu_log_mask(LOG_UNIMP,
>> +                          "MPAM: Unexpected write to CASSOC Mask=%x Value=%lx\n",
>> +                          MPAMF_MPAMCFG_CASSOC_WRITE_MASK, value);
>> +        }
>> +        mpamf->per_nrw_id[nrw_part_sel].cfg_cassoc = value;
>> +        return;
>> +    case A_MPAMF_MPAMCFG_MBW_MIN:
>> +        if (value & ~MPAMF_MPAMCFG_MBW_MIN_WRITE_MASK) {
> 
> Actually mask as well as log for all of these. The hardware
> would do that unless I missed unusual behaviour in the spec.

Thanks — agreed. The MPAMCFG_* write handlers already mask after logging
the unexpected bits (e.g. cfg_mbw_min = value & valid). I also found the
same gap in MPAMF_ECR: bits [31:1] are RES0, but the handler stores the
raw value. I'll apply value & MPAMF_ECR_WRITE_MASK there as well.

> 
>> +            qemu_log_mask(LOG_UNIMP,
>> +                          "MPAM: Unexpected write to MBW_MIN Mask=%x Value=%lx\n",
>> +                          MPAMF_MPAMCFG_MBW_MIN_WRITE_MASK, value);
>> +        }
>>          mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_min = value;
>>          return;
>>      case A_MPAMF_MPAMCFG_MBW_MAX:
> 


