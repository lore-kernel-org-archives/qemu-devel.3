Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8438C606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PGDGP+wj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlya-0006Ha-J1; Wed, 16 Dec 2026 05:11:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdlyB-0006BQ-Kf; Wed, 16 Dec 2026 05:10:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdly8-0002PT-B3; Wed, 16 Dec 2026 05:10:46 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8UP7S1533901; Wed, 16 Dec 2026 10:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=L+5lb+
 vUlgdgjueG/ZoFrymyrplEbYJfaaEwMxFpGdo=; b=PGDGP+wjTRWojrCX9dRPpd
 y//PoQD5Ftlq8g5hWqBRwljKKcn9CuvN/zGZe+ZpaFjVc8uUbDbyI9hYOv3bRl0e
 SCtRbBQcwVfp2/2cmUm/SF0iNm6Ai4VB0NRwgXSlqs5i2x14Nbf1xSo23JSGdmwc
 Kv8fu5Pg6WFHmgZhPCDj4RcJwPXij/cUu3lP0shAlqE/McUqLB90WwPIsp/IQ924
 TgpkEA/+3R7zC2w5WqXzsSfn+lfWEVUbY+/wPSm6PTsZbf+x691UBqAh4M8J7ubo
 tTI31O5atNLu5MYV674+0cV4IDhVbZ09uX4FWQkqXoUifD5J0OyKNqUucQXfFoww
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemn7yp-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 10:10:41 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8JJpS714840; Wed, 16 Dec 2026 10:10:40 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h5ufm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 10:10:40 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGAAcoj24117782
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 10:10:38 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7C4105805E;
 Wed, 16 Dec 2026 10:10:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 38E9D58065;
 Wed, 16 Dec 2026 10:10:36 +0000 (GMT)
Received: from [9.123.0.66] (unknown [9.123.0.66])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 10:10:35 +0000 (GMT)
Message-ID: <f1dbf5f1-c33e-409b-90ad-16eca563ad81@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:40:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] hw/pci-host/pnv: Reject a PHB not matching the
 machine or chip
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 Harsh Prateek Bora <harshpb@linux.ibm.com>
References: <20261215214043.72103-1-philmd@oss.qualcomm.com>
 <20261215214043.72103-3-philmd@oss.qualcomm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <20261215214043.72103-3-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX8tZP1T8z3JtM
 1DCDAkohf1Or/seIlYI8oBtFdaLvLPKZIIbot9p+albBWnWfaKOtZS936O0VLIyapPES9/5/QVZ
 /PV94ObhGKbUU/Ut7819j+EYDDEQ1DE=
X-Proofpoint-GUID: 6F5msZuBSfYW9DPGcfWi3lAbgaqgHcaD
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2263a1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=EUspDBNiAAAA:8
 a=5ju_grJCOfDVV3UbtpUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: NW-pNdWYag5UU3P4WNom6cfygARgXzLJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX8wRjebXwO80T
 d7XVSIlJKJ2e1j/7Lx7U0PmifOE2QAffKC/G1/8w3r8Nolfv60XD4qbAMHfp1JK95ooQJKaKOWs
 7vOgmOp/vtyliup/KXEUKvhQEyneTp+psRrZV0/GoUr5oPB9CoA05fYLvFnf5XNQk/zSMhU7HJc
 Q0cXqWfdxpizmPMoaXYxHpRAY7+hXMzkgByG7+wJbVLmQtOv1LqdKxf0T2U9/9cOYwlS0A7RHjc
 olOKaYiZln/sxrLi2Y5vFSsmIulQqfkoOPKpDyISkUbHem9Veah53ORK+vv1Jmb64SbrlE73GDF
 C71O2xA+sb8Nm2+mZm1WMP3aTfNmaBqFsjKn0EJ4bPHZ42Fcwfpp9ZBdfg0GpHB6IQPtn5SdXjd
 R6O8fJgbjtciSGz643LEffdeGURN11b0UVSRy6QEUAnFvvpJJMFt/HaC4n0qTpiz1j27yGg0NQA
 q009bz+vKH2gYQbPoqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe Mathieu-Daudé,

On 16/12/26 3:10 AM, Philippe Mathieu-Daudé wrote:
> pnv_phb_user_device_init() casts the machine to PnvMachineState
> and the chip to the PHB3/4/5 parent chip type without checking.
> Creating a pnv-phb on a non-powernv machine, or one whose version
> does not match the chip, aborts on the QOM cast. Report an error
> instead.
> 
I tested the PHB version and chip combinations across powernv8,
powernv9 and powernv10. The valid combinations work as expected,
and the mismatched versions are rejected gracefully.
> Before:
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
>    include/hw/ppc/pnv_chip.h:78:PNV9_CHIP: Object 0x128470000 is not an instance of type pnv9-chip
>    Abort trap: 6
> 
> After:
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
>    PHB version 4 does not match chip 0 (power10_v2.0-pnv-chip).
> 
> Fixes: ba47c3a4f888 ("ppc/pnv: add helpers for pnv-phb user devices")
> Signed-off-by: Philippe Mathieu-Daudé<philmd@oss.qualcomm.com>
> ---
>   hw/pci-host/pnv_phb.c | 21 +++++++++++++++++++--
>   1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/pci-host/pnv_phb.c b/hw/pci-host/pnv_phb.c
> index 8695254c0607..70de5fc4ed84 100644
> --- a/hw/pci-host/pnv_phb.c
> +++ b/hw/pci-host/pnv_phb.c
> @@ -16,6 +16,7 @@
>   #include "hw/pci-host/pnv_phb4.h"
>   #include "hw/pci-host/pnv_phb5.h"
>   #include "hw/ppc/pnv.h"
> +#include "hw/ppc/pnv_chip.h"
>   #include "hw/core/qdev-properties.h"
>   #include "qom/object.h"
>   #include "system/system.h"
> @@ -80,15 +81,31 @@ static Object *pnv_phb_user_get_parent(PnvChip *chip, PnvPHB *phb, Error **errp)
>    */
>   static bool pnv_phb_user_device_init(PnvPHB *phb, Error **errp)
>   {
> -    PnvMachineState *pnv = PNV_MACHINE(qdev_get_machine());
> -    PnvChip *chip = pnv_get_chip(pnv, phb->chip_id);
> +    Object *machine = qdev_get_machine();
> +    const char *chip_type;
> +    PnvChip *chip;
>       Object *parent = NULL;
>   
> +    if (!object_dynamic_cast(machine, TYPE_PNV_MACHINE)) {
> +        error_setg(errp, "%s requires a powernv machine", TYPE_PNV_PHB);
> +        return false;
> +    }
Is this check necessary?

I tried creating a pnv-phb on both pseries and none machines.
Both fail with:
	Parameter 'driver' expects a dynamic sysbus device type for the machine

AFAIU, qdev already checks whether the machine allows the dynamic
sysbus device before calling the device's realize callback.

Is there another path through which we can reach
pnv_phb_user_device_init() on a non-powernv machine? Otherwise,
I think we can drop this check and the corresponding statement
in the commit message.
> +
> +    chip = pnv_get_chip(PNV_MACHINE(machine), phb->chip_id);
>       if (!chip) {
>           error_setg(errp, "invalid chip id: %d", phb->chip_id);
>           return false;
>       }
>   
> +    chip_type = phb->version == 3 ? TYPE_PNV8_CHIP :
> +                phb->version == 4 ? TYPE_PNV9_CHIP : TYPE_PNV10_CHIP;
POWER11 also uses PHB5, but TYPE_PNV11_CHIP does not inherit
from TYPE_PNV10_CHIP.

I tried the following as well:
  $ qemu-system-ppc64 -M powernv11 -device pnv-phb,version=5
  Parameter 'driver' expects a dynamic sysbus device type for the machine

Since powernv11 currently doesn't allow user-created PHBs, this
is not an issue with this patch. Perhaps a comment documenting
this assumption would be useful when enabling user-created PHBs
on POWER11 in the future.

> +    if (!object_dynamic_cast(OBJECT(chip), chip_type)) {
> +        error_setg(errp, "PHB version %u does not match chip %d (%s)",
> +                   phb->version, phb->chip_id,
> +                   object_get_typename(OBJECT(chip)));
> +        return false;
> +    }
Minor nit: phb->chip_id is uint32_t, so should we use %u here?
The existing invalid chip ID error above could use %u as well.

It would also be good to have negative test cases in
tests/qtest/pnv-phb-test.c for an invalid PHB version and a
version/chip mismatch, to ensure that we don't regress into
the assertion failures.

Thanks,
Narayana Murty.
> +
>       parent = pnv_phb_user_get_parent(chip, phb, errp);
>       if (!parent) {
>           return false;
> -- 2.55.0


