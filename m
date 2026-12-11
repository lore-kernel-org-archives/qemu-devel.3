Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD07606A33C
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZJHY+BHs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrB//8g0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0TV-00017d-2Y; Fri, 11 Dec 2026 08:15:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0TR-00013f-LZ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:15:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0TO-0006hh-Ae
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:15:45 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p8mK1473757
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Qc2XbMXSIA+fdKeAECyEZWbk2FkquYc+tElFgt1IJdc=; b=ZJHY+BHsX+JZWQ8B
 C84nQc+ynrWzMn0mFghGo7i3Dcr/pxoHXLuqI9Kyw9Hug6x8nD1ZiE+BlxN6JMaH
 B00kxdBWMRd8a6g+XKBmH1vFKLuqAzlTAvxA9aisNNMPT7GR/RLXdZaVV629I3yy
 J6wB+bzR9Ez3KQ1MF31DWUGoJiIyApicrwsxRc5VsMxfJ8LoI/7MyftDKBJcYJxR
 1ituS7nliJoOjAJrrI0n6/j5flbY8XU09sdv+ktfg4vbNApn001QrMzlUJnRZgkH
 SvWxxK2vjfJ4PNyKWlXNO1ZeqgaPOnTA/Pgiifm/2Pul4nRsUjlNV6JRh68BqC2q
 IaJQ4A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1cep-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:15:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55db3f05536so27986631cf.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796994937; x=1797599737; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qc2XbMXSIA+fdKeAECyEZWbk2FkquYc+tElFgt1IJdc=;
 b=NrB//8g0rhdz2yT4dzG/WFPxcYw6xvaalhe/IRikiT12w7/K9Ny3Ogp0v8exr0Uyn4
 1sZ4gtqni3vMt8W5GnUiSU6xsUZyvUyNoZGXgUZgJFOaZsNZ2Wq1sJwarREK25BdFZtn
 YmtZZxIKjBiaNzJ5PWevM52N4iHDNGkKncjZrGyjlqYutsz3ygqbgIWLL/+mywSPfaJP
 mqphRvexE5+AjU0RLXoqncgNpQfyt66txwPv/N8VQO7Qa6moRV8/cZMpp0eF6lYsJiGM
 hL7oFGbVlAeyGICAVh2j74S+8KsUINlr6J+2sJ+EhgawxZcpezRrhK+9eKZQCOhYlOXp
 1HjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796994937; x=1797599737;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qc2XbMXSIA+fdKeAECyEZWbk2FkquYc+tElFgt1IJdc=;
 b=pQo6ees3mGwM1V3CHkztZL9uyiP36wWLx8Jrrgsitu5XTuOxqq2nPLalp+4s3E9/di
 13sPGB84cn52gsBQ++1+QyrHSgRNkL0uGMvdHdhIPCj7RTGC+k/HqL/BgJTyfBd2ZpF7
 iya25HtkPbjK7sJKwRP/HXaxSK974zh6b8jyImZ5HIby+3VswYwJnXSjqBPyoDg9FwNu
 snQBKWdpsS8s9hE/+Wz/SCKWJhFx+AA/dDq/HfCFgySHX8oOQ7zQF3/maJRhjiQDrD/k
 WaT+avgqoy3XAao29fqQUvpSzFTabHPJV2utqrdHGCOlgoMwRz6VJH8kNQmEJZbe+OHL
 ixWA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZF9YTOkvBRdok84y9LXnjR0RXMakc2FQRbFMkdgg66bHeN8cJv+TityRn4Q0AArUXV1bn08e+bxjV@nongnu.org
X-Gm-Message-State: APuU4Z8SjujjaX/6xD81+SOFeEC2idOvtHHl/CVmQ8X0CTFvr4PyWcg0
 /KV+FfY/mjmFI5kk8/pen1/5bfke6Yh5mrZIXyUmlFtZnmtPt9oJMKnSR9dW8Hp8vlT+Avfb7Ej
 mFKG2YyAoHEQ7Gh652OA6z0FkaHJ+cO301DJDYtHfWDKs192UhUghpRgoAw==
X-Gm-Gg: AZFdTZdb0lGXZiHk1npyLYB0i9NQUVcXUx3Ihg8KQk+Er1R5eECVt8lavFOdc/QdlBp
 tKBiX9QgZ4ILTbwVkZKW9jOaOHiYaNXQ3iC382zff420k4RD6n0F9eeOnPltEc+8tRAUaC3fDYZ
 1NfCgeyE/1D15oSNDxhzbBN8re699VHYbycOKJ072bAfi6gdbAgpVhjsp9do/Fzo5lDxKUeVdum
 mrjGZ1a0SGZ1eeLPC48Jz1OCXLfxQOSQy7WA0cR6oRD8tdEAPGldIPH0kElfjEnTIRH1Nac4e+a
 bVCpv+wQWn4Ut8tHUnLjCRQ9P2XAU3bieXOLTSa9dOOehHWNRApY4my+g/R16DXDJzidU6ugiEN
 gmZeQ7bxzf5A0kuYi0oMQXbY9+dqao+EuCuGtY5mVxAKgqGU81A2vOJV9g/tETk1PkvORUIyZJ8
 BWs2qujWge/A==
X-Received: by 2002:a05:620a:290a:b0:948:e2fc:177a with SMTP id
 af79cd13be357-94ae6eced64mr344535185a.60.1796994936431; 
 Fri, 11 Dec 2026 05:15:36 -0800 (PST)
X-Received: by 2002:a05:620a:290a:b0:948:e2fc:177a with SMTP id
 af79cd13be357-94ae6eced64mr344526585a.60.1796994935629; 
 Fri, 11 Dec 2026 05:15:35 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f0892sm232287785a.35.2026.12.11.05.15.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:15:35 -0800 (PST)
Message-ID: <de04a531-188b-4b70-b12f-f095c483cfed@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:15:31 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv: fix IOTINVAL.GVMA for nested translation
To: Dmitry Kokorev <domestos48@mail.ru>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "open list:RISC-V TCG CPUs" <qemu-riscv@nongnu.org>
References: <20261129081534.437370-1-domestos48@mail.ru>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261129081534.437370-1-domestos48@mail.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXyDnBwyuOQGyy
 8QYA6sjC5GgV+VXze0guRTTHolkHq9pAKsZggV/GsExlS0O+EuxGhXCA7W66U1SLwTJ6JWh5u+1
 krzK4b4jFkSOTIxcACRe3YgjO982skg=
X-Proofpoint-ORIG-GUID: WwXhjFiiEPgaws70QqqOy07PsUr6ZhIm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXxLFt7CmZRl3o
 njfNkMQGWC+nNr88ooJ6B5c7kIAWlBANGfvZ0OyRbkgI0HG6GjsqeuaSBoDh5TUpWo/WP7RMSP/
 wgmCH59HY+QEvKU/pjCDlwoX0F6ZubUeHEtVO0VO+IvQRVWFF3BPgnN0kYAWInFMQerUdpe64/6
 c5fE3uSnbv4fD4wI2fA74kHJ6Hep2k9NW5pi1+o8a4udslNAfKB6gzlhaMf+qm+vYn6Riqn3xVy
 y4FoWP84djXfOnw0FQYZwJPEjcrWEq1EtqMPd2WNEKuD2pfqaNkIz9iuT8PvsqiLtMZ6smlvgHm
 Hlj0qv0sUddczUCPpFgkymu9CUTM7P5a/W8QHuX7pYz3H7FIfQZlA0oFGorBR8bmHA6WUpFqvnk
 HTV94zHsNdzXJP3sv0N9HJmvsjzdJrItg6df36jgaUsWA8etK4YS5pnJccBr/BTk0khh0AQN9WK
 5avax+SDOFa6TBDYaKg==
X-Proofpoint-GUID: WwXhjFiiEPgaws70QqqOy07PsUr6ZhIm
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf779 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=RgBw9RmQAAAA:8 a=QRbWs0Ksye3dlkT5XXcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/2026 5:15 AM, Dmitry Kokorev wrote:
> The IOTINVAL.GVMA command with GV=1 and AV=1 expects a Guest Physical
> Address to invalidate cache entries. But the IOATC cache only stores
> IOVA and the final physical address, not the GPA in between. So when
> QEMU tries to match the GPA from the command, it compares it against
> IOVA in the cache, which never matches. The cache entry stays valid,
> and DMA keeps using the old physical address even after the guest
> updates its G-stage page tables. This is issue #3574.
> 
> The fix adds a GPA field to the cache entry. For nested translation,
> the GPA is saved when switching from S-stage to G-stage. For G-stage
> only translation, the GPA is just the IOVA since they are the same.
> Now IOTINVAL.GVMA with GV=1 and AV=1 matches entries by GSCID and
> GPA instead of IOVA. The invalidation applies to both VG and VN tags,
> so both G-stage only and nested entries are cleared. IOTINVAL.VMA
> still uses IOVA as before.

Hmmm what if we have a VN case with a VS stage remap?  Let's say that we have
a VS leaf PTE with gpa "A".  IOMMU translates that to SPA "P".  The cache
entry will be:

{iova=X, gpa=A, phys=P, tag=VN}

Later on the hypervisor remaps P to a new page with gpa "B".  IOTINVAL will
have GV=1,AV=1,ADDR=B.  Down there we would do:

iot->gpa == B,  But iot->gpa = A, so we won't invalidate the entry.

Can't we just invalidate everything if GV=1,AV=1, i.e. handle it as if
GV=1,AV=0?  The spec doesn't forbid over invalidation of entries, at least
afaik, and carrying additional entries can eventually lead to an IOT cache
flush in riscv_iommu_iot_update().  Or maybe we're okay with leaving these
entries in the cache because the invalidation cost for a valid entry is
bigger than doing a full cache flush ...


One more thing:

> 
> A new test `gvma-nested` sets up nested translation, runs DMA to fill
> the cache, changes the G-stage page table so the same GPA points to a
> new physical address, sends IOTINVAL.GVMA with GV=1 and AV=1, then
> runs DMA again and checks that the new physical address is used.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3574
> Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>
> ---
>   hw/riscv/riscv-iommu.c         |  88 +++++++++++++-----------
>   tests/qtest/iommu-riscv-test.c | 118 +++++++++++++++++++++++++++++++++
>   2 files changed, 168 insertions(+), 38 deletions(-)
> 
> diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> index 0e6970773a..74c5234bff 100644
> --- a/hw/riscv/riscv-iommu.c
> +++ b/hw/riscv/riscv-iommu.c
> @@ -56,19 +56,20 @@ struct RISCVIOMMUSpace {
>   };
>   
>   typedef enum RISCVIOMMUTransTag {
> -    RISCV_IOMMU_TRANS_TAG_BY,  /* Bypass */
> -    RISCV_IOMMU_TRANS_TAG_SS,  /* Single Stage */
> -    RISCV_IOMMU_TRANS_TAG_VG,  /* G-stage only */
> -    RISCV_IOMMU_TRANS_TAG_VN,  /* Nested translation */
> +    RISCV_IOMMU_TRANS_TAG_BY = 0,  /* Bypass */
> +    RISCV_IOMMU_TRANS_TAG_SS = 1,  /* Single Stage */
> +    RISCV_IOMMU_TRANS_TAG_VG = 2,  /* G-stage only */
> +    RISCV_IOMMU_TRANS_TAG_VN = 3,  /* Nested translation */
>   } RISCVIOMMUTransTag;
>   
>   /* Address translation cache entry */
>   struct RISCVIOMMUEntry {
> -    RISCVIOMMUTransTag tag;     /* Translation Tag */
> -    uint64_t iova:44;           /* IOVA Page Number */
> -    uint64_t pscid:20;          /* Process Soft-Context identifier */
> +    RISCVIOMMUTransTag tag:2;   /* Translation Tag */


I don't mind this change but I prefer if you make it on a separated patch before
this one.  I suppose the idea here is to spare some bytes in the cache entry (an
enum occupies 4 bytes I guess, now it would be just 2 bits).  That's fair, but
it doesn't have much to do with the invalidate fix and should be another patch.


Thanks,
Daniel

>       uint64_t phys:44;           /* Physical Page Number */
>       uint64_t gscid:16;          /* Guest Soft-Context identifier */
> +    uint64_t iova:44;           /* IOVA Page Number */
> +    uint64_t pscid:20;          /* Process Soft-Context identifier */
> +    uint64_t gpa:44;            /* Guest Physical Page Number */
>       uint64_t perm:2;            /* IOMMU_RW flags */
>   };
>   
> @@ -279,7 +280,7 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr ppn, hwaddr addr, hwaddr *out)
>    * @return   : success or fault cause code.
>    */
>   static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
> -    IOMMUTLBEntry *iotlb)
> +    IOMMUTLBEntry *iotlb, hwaddr *gpa)
>   {
>       IOMMUAccessFlags trans_perm = IOMMU_NONE;
>       dma_addr_t addr, base;
> @@ -563,6 +564,7 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>   
>               /* Continue with G-Stage translation? */
>               if (!pass && en_g) {
> +                *gpa = PPN_DOWN(base);
>                   pass = G_STAGE;
>                   addr = base;
>                   base = gatp;
> @@ -1646,7 +1648,6 @@ static gboolean riscv_iommu_iot_inval_gscid_pscid(gpointer key,
>   }
>   
>   /* GV: 1 AV: 1 PSCV: 0 GVMA: 0 */
> -/* GV: 1 AV: 1 GVMA: 1 */
>   static gboolean riscv_iommu_iot_inval_gscid_iova(gpointer key,
>                                                    gpointer value,
>                                                    gpointer data)
> @@ -1658,6 +1659,18 @@ static gboolean riscv_iommu_iot_inval_gscid_iova(gpointer key,
>              iot->iova == arg->iova;
>   }
>   
> +/* GV: 1 AV: 1 GVMA: 1 */
> +static gboolean riscv_iommu_iot_inval_gscid_gpa(gpointer key,
> +                                                gpointer value,
> +                                                gpointer data)
> +{
> +    RISCVIOMMUEntry *iot = (RISCVIOMMUEntry *) value;
> +    RISCVIOMMUEntry *arg = (RISCVIOMMUEntry *) data;
> +    return iot->tag == arg->tag &&
> +           iot->gscid == arg->gscid &&
> +           iot->gpa == arg->gpa;
> +}
> +
>   /* GV: 1 AV: 1 PSCV: 1 GVMA: 0 */
>   static gboolean riscv_iommu_iot_inval_gscid_pscid_iova(gpointer key,
>                                                          gpointer value,
> @@ -1702,17 +1715,10 @@ static void riscv_iommu_iot_update(RISCVIOMMUState *s, RISCVIOMMUEntry *iot)
>   }
>   
>   static void riscv_iommu_iot_inval(RISCVIOMMUState *s, GHRFunc func,
> -    uint32_t gscid, uint32_t pscid, hwaddr iova, RISCVIOMMUTransTag transtag)
> +                                  RISCVIOMMUEntry *key)
>   {
> -    RISCVIOMMUEntry key = {
> -        .tag = transtag,
> -        .gscid = gscid,
> -        .pscid = pscid,
> -        .iova  = PPN_DOWN(iova),
> -    };
> -
>       qemu_mutex_lock(&s->iot_lock);
> -    g_hash_table_foreach_remove(s->iot_cache, func, &key);
> +    g_hash_table_foreach_remove(s->iot_cache, func, key);
>       qemu_mutex_unlock(&s->iot_lock);
>   }
>   
> @@ -1739,6 +1745,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>       bool enable_pid;
>       bool enable_pri;
>       hwaddr phys = 0;
> +    hwaddr gpa = PPN_DOWN(iotlb->iova);
>       int fault;
>   
>       riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_URQ);
> @@ -1776,7 +1783,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>       riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_TLB_MISS);
>   
>       /* Translate using device directory / page table information. */
> -    fault = riscv_iommu_spa_fetch(s, ctx, iotlb);
> +    fault = riscv_iommu_spa_fetch(s, ctx, iotlb, &gpa);
>   
>       if (!fault && iotlb->target_as == &s->trap_as) {
>           /* Do not cache trapped MSI translations */
> @@ -1797,6 +1804,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
>           iot->pscid = get_field(ctx->ta, RISCV_IOMMU_DC_TA_PSCID);
>           iot->perm = iotlb->perm;
>           iot->tag = transtag;
> +        iot->gpa = gpa;
>           qemu_mutex_lock(&s->iot_lock);
>           riscv_iommu_iot_update(s, iot);
>           qemu_mutex_unlock(&s->iot_lock);
> @@ -2014,11 +2022,14 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
>               bool gv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_GV);
>               bool av = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_AV);
>               bool pscv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_PSCV);
> -            uint32_t gscid = get_field(cmd.dword0,
> -                                       RISCV_IOMMU_CMD_IOTINVAL_GSCID);
> -            uint32_t pscid = get_field(cmd.dword0,
> -                                       RISCV_IOMMU_CMD_IOTINVAL_PSCID);
> -            hwaddr iova = (cmd.dword1 << 2) & TARGET_PAGE_MASK;
> +            RISCVIOMMUEntry key = {
> +                .tag = RISCV_IOMMU_TRANS_TAG_VG,
> +                .gscid = get_field(cmd.dword0,
> +                                   RISCV_IOMMU_CMD_IOTINVAL_GSCID),
> +                .pscid = get_field(cmd.dword0,
> +                                   RISCV_IOMMU_CMD_IOTINVAL_PSCID),
> +                .gpa   = PPN_DOWN((cmd.dword1 << 2) & TARGET_PAGE_MASK),
> +            };
>   
>               if (pscv) {
>                   /* illegal command arguments IOTINVAL.GVMA & PSCV == 1 */
> @@ -2028,15 +2039,15 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
>               iot_func = riscv_iommu_iot_inval_all;
>   
>               if (gv) {
> -                iot_func = (av) ? riscv_iommu_iot_inval_gscid_iova :
> +                iot_func = (av) ? riscv_iommu_iot_inval_gscid_gpa :
>                                 riscv_iommu_iot_inval_gscid;
>               }
>   
> -            riscv_iommu_iot_inval(
> -                s, iot_func, gscid, pscid, iova, RISCV_IOMMU_TRANS_TAG_VG);
> +            riscv_iommu_iot_inval(s, iot_func, &key);
> +
> +            key.tag = RISCV_IOMMU_TRANS_TAG_VN;
> +            riscv_iommu_iot_inval(s, iot_func, &key);
>   
> -            riscv_iommu_iot_inval(
> -                s, iot_func, gscid, pscid, iova, RISCV_IOMMU_TRANS_TAG_VN);
>               break;
>           }
>   
> @@ -2046,15 +2057,16 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
>               bool gv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_GV);
>               bool av = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_AV);
>               bool pscv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_PSCV);
> -            uint32_t gscid = get_field(cmd.dword0,
> -                                       RISCV_IOMMU_CMD_IOTINVAL_GSCID);
> -            uint32_t pscid = get_field(cmd.dword0,
> -                                       RISCV_IOMMU_CMD_IOTINVAL_PSCID);
> -            hwaddr iova = (cmd.dword1 << 2) & TARGET_PAGE_MASK;
> -            RISCVIOMMUTransTag transtag;
> +            RISCVIOMMUEntry key = {
> +                .gscid = get_field(cmd.dword0,
> +                                   RISCV_IOMMU_CMD_IOTINVAL_GSCID),
> +                .iova = PPN_DOWN((cmd.dword1 << 2) & TARGET_PAGE_MASK),
> +                .pscid = get_field(cmd.dword0,
> +                                   RISCV_IOMMU_CMD_IOTINVAL_PSCID),
> +            };
>   
>               if (gv) {
> -                transtag = RISCV_IOMMU_TRANS_TAG_VN;
> +                key.tag = RISCV_IOMMU_TRANS_TAG_VN;
>                   if (pscv) {
>                       iot_func = (av) ? riscv_iommu_iot_inval_gscid_pscid_iova :
>                                     riscv_iommu_iot_inval_gscid_pscid;
> @@ -2063,7 +2075,7 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
>                                     riscv_iommu_iot_inval_gscid;
>                   }
>               } else {
> -                transtag = RISCV_IOMMU_TRANS_TAG_SS;
> +                key.tag = RISCV_IOMMU_TRANS_TAG_SS;
>                   if (pscv) {
>                       iot_func = (av) ? riscv_iommu_iot_inval_pscid_iova :
>                                     riscv_iommu_iot_inval_pscid;
> @@ -2073,7 +2085,7 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
>                   }
>               }
>   
> -            riscv_iommu_iot_inval(s, iot_func, gscid, pscid, iova, transtag);
> +            riscv_iommu_iot_inval(s, iot_func, &key);
>               break;
>           }
>   
> diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-test.c
> index 1cd753c4f2..09b7024e1c 100644
> --- a/tests/qtest/iommu-riscv-test.c
> +++ b/tests/qtest/iommu-riscv-test.c
> @@ -15,6 +15,7 @@
>   #include "hw/misc/iommu-testdev.h"
>   #include "hw/riscv/riscv-iommu-bits.h"
>   #include "libqos/qos-riscv-iommu.h"
> +#include "libqos/qos-iommu-testdev.h"
>   #include "libqos/riscv-iommu.h"
>   
>   #define DMA_LEN           4
> @@ -328,6 +329,119 @@ static void test_riscv_iommu_nested(void)
>       run_riscv_iommu_translation(&cfg);
>   }
>   
> +static void riscv_iommu_iotinval_gvma(RiscvIommuTestState *state,
> +                                      uint64_t gscid, uint64_t gpa)
> +{
> +    struct riscv_iommu_command iot_inval = { 0 };
> +    struct riscv_iommu_command iofence = { 0 };
> +
> +    uint64_t cq_base = QRIOMMU_SPACE_OFFS + QRIOMMU_CQ_BASE_ADDR;
> +    uint32_t cq_mask = QRIOMMU_QUEUE_ENTRIES - 1;
> +    uint32_t cqt;
> +    uint32_t cqh;
> +    uint32_t new_cqt;
> +    uint32_t iofence_index;
> +
> +    gint64 deadline;
> +
> +    cqt = qtest_readl(state->qts,
> +                      state->iommu_base + RISCV_IOMMU_REG_CQT) & cq_mask;
> +    cqh = qtest_readl(state->qts,
> +                      state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
> +    g_assert_cmpuint(cqh, ==, cqt);
> +
> +    new_cqt = (cqt + 2) & cq_mask;
> +
> +    iot_inval.dword0 =
> +        RISCV_IOMMU_CMD_IOTINVAL_OPCODE |
> +        (RISCV_IOMMU_CMD_IOTINVAL_FUNC_GVMA << 7) |
> +        RISCV_IOMMU_CMD_IOTINVAL_AV |
> +        RISCV_IOMMU_CMD_IOTINVAL_GV |
> +        (gscid << 44);
> +    iot_inval.dword1 = (gpa >> 12) << 10;
> +
> +    qtest_bufwrite(state->qts,
> +                   cq_base + (uint64_t)cqt * QRIOMMU_CQ_ENTRY_SIZE,
> +                   &iot_inval,
> +                   QRIOMMU_CQ_ENTRY_SIZE);
> +
> +    iofence.dword0 =
> +        RISCV_IOMMU_CMD_IOFENCE_OPCODE |
> +        RISCV_IOMMU_CMD_IOFENCE_FUNC_C << 7;
> +
> +    iofence_index = (cqt + 1) & cq_mask;
> +
> +    qtest_bufwrite(state->qts,
> +                   cq_base + iofence_index * QRIOMMU_CQ_ENTRY_SIZE,
> +                   &iofence,
> +                   QRIOMMU_CQ_ENTRY_SIZE);
> +
> +    qtest_writel(state->qts, state->iommu_base + RISCV_IOMMU_REG_CQT, new_cqt);
> +
> +    deadline = g_get_monotonic_time() + 2 * G_TIME_SPAN_SECOND;
> +
> +    for (; cqh != new_cqt;) {
> +        qtest_clock_step(state->qts, 100);
> +        g_assert_cmpuint(g_get_monotonic_time(), <, deadline);
> +
> +        cqh = qtest_readl(state->qts,
> +                          state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
> +    }
> +}
> +
> +static void test_riscv_iommu_gvma_nested(void)
> +{
> +    RiscvIommuTestState state = { 0 };
> +
> +    uint32_t result;
> +    uint64_t iova = QRIOMMU_IOVA;
> +    uint64_t gpa = QRIOMMU_L2_PTE_VAL;
> +    uint64_t offset = iova & 0xfff;
> +    uint64_t old_spa = QRIOMMU_SPACE_OFFS + QRIOMMU_L2_PTE_VAL + offset;
> +    uint64_t new_spa = QRIOMMU_SPACE_OFFS +
> +                       QRIOMMU_L2_PTE_VAL + 0x5000 + offset;
> +
> +    uint64_t pte_index = (gpa >> 12) & 0x1ff;
> +    uint64_t pte_addr = QRIOMMU_SPACE_OFFS + QRIOMMU_G_L1_PTE_VAL +
> +        pte_index * sizeof(uint64_t);
> +    uint64_t new_pte_val = ((new_spa >> 12) << 10) | QRIOMMU_LEAF_PTE_RW_MASK;
> +
> +    if (!riscv_iommu_test_setup(&state)) {
> +        return;
> +    }
> +
> +    riscv_iommu_check(state.qts, state.iommu_base, QRIOMMU_TM_NESTED);
> +
> +    result = qriommu_build_translation(
> +                       state.qts, QRIOMMU_TM_NESTED,
> +                       state.testdev->devfn);
> +    g_assert_cmpuint(result, ==, 0);
> +
> +    qriommu_program_regs(state.qts, state.iommu_base);
> +
> +    qtest_memset(state.qts, old_spa, 0, DMA_LEN);
> +    qtest_memset(state.qts, new_spa, 0, DMA_LEN);
> +
> +    result = qos_iommu_testdev_trigger_dma(
> +            state.testdev, state.testdev_bar,
> +            iova, old_spa, DMA_LEN, 0
> +    );
> +    g_assert_cmpuint(result, ==, 0);
> +
> +    qtest_writeq(state.qts, pte_addr, new_pte_val);
> +    g_assert_cmphex(qtest_readq(state.qts, pte_addr), ==, new_pte_val);
> +
> +    riscv_iommu_iotinval_gvma(&state, 0, gpa);
> +
> +    result = qos_iommu_testdev_trigger_dma(
> +            state.testdev, state.testdev_bar,
> +            iova, new_spa, DMA_LEN, 0
> +    );
> +    g_assert_cmpuint(result, ==, 0);
> +
> +    riscv_iommu_test_teardown(&state);
> +}
> +
>   static void riscv_iommu_dbg_map_leaf(QTestState *qts, uint64_t l1_pa,
>                                       uint64_t l2_pa, uint64_t va, uint64_t pa,
>                                       uint64_t page_size)
> @@ -462,6 +576,10 @@ int main(int argc, char **argv)
>                      test_riscv_iommu_g_stage_only);
>       qtest_add_func("/iommu-testdev/translation/ns-nested",
>                      test_riscv_iommu_nested);
> +
> +    qtest_add_func("/iommu-testdev/invalidation/gvma-nested",
> +                   test_riscv_iommu_gvma_nested);
> +
>       for (unsigned i = 0; i < G_N_ELEMENTS(debug_tests); i++) {
>           g_autofree char *path = g_strdup_printf("/iommu-testdev/debug/%s",
>                                                  debug_tests[i].name);


