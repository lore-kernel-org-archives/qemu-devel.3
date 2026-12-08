Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1812606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I+vM+zgw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxgz-0004Dj-Q4; Tue, 08 Dec 2026 11:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xaxgy-0004DQ-1U; Tue, 08 Dec 2026 11:05:24 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xaxgw-0005Nt-75; Tue, 08 Dec 2026 11:05:23 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8F08SY3700690; Tue, 8 Dec 2026 16:05:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Tuyxib
 uG0c5xp5hm33llExx0jFKr+4PCd6x0S1u3CzI=; b=I+vM+zgws6GVENT7rLwv0y
 FVblb0uzK31wzkCLVtqHYdcyN7RPgWtiAWD19quD0R0jM7lx1EzMzYRGoESPDI02
 LUOu2t1ErnWG75G15vDzJ73c+xNlTpP0jQCQtOzNL7jW2EciLAoyMq079//EvWCM
 td4iHpnuUqgPaf9HOW/6vzFPaFvZv7cmwD/S6aWjluZU2oLDuTFW3LVc8v6KbVWY
 +yNd3dm8U4etmPp+3EGSY4tBEKJkACNlkqpKyhUbCHfS5lrD2aXXTS8kTQSfQ3jg
 VEYMVNoW1AdTMYoEEMk4KPz6bbi9Y5oYQUwJkAd1/lzG4MI3jO3eDsxw4OQ3bb1Q
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpwry-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 16:05:19 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EnFTB113276; Tue, 8 Dec 2026 16:05:19 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6gy3q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 16:05:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B8G5H7i11273042
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Dec 2026 16:05:17 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 38E6B5805A;
 Tue,  8 Dec 2026 16:05:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B755C58051;
 Tue,  8 Dec 2026 16:05:16 +0000 (GMT)
Received: from [9.61.94.82] (unknown [9.61.94.82])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Dec 2026 16:05:16 +0000 (GMT)
Message-ID: <a1eeb4b8-300e-439a-8f5d-9c4208b2384c@linux.ibm.com>
Date: Tue, 8 Dec 2026 11:05:16 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: jrossi@linux.ibm.com, qemu-devel@nongnu.org, qemu-s390x@nongnu.org,
 cohuck@redhat.com, mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, jdaley@linux.ibm.com
References: <20261208010915.3406940-1-jrossi@linux.ibm.com>
Content-Language: en-US
From: Zhuoying Cai <zycai@linux.ibm.com>
In-Reply-To: <20261208010915.3406940-1-jrossi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vZ7Un5REaM-GbR4Nuw1OCWERq9bWJNOx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfXwj0XN85V6Nuy
 GOd7RqvYB+S1A4L43HYAYVwJP3uKoD+g2SNq5BIWrhDhTrhQQJjvZ+Kke5RQXp8EafX2zorSsez
 U+Y+Rg0i1revJocHWAfh/fjddbS1hJg3UVYLN8d+ajq3BCvihJE2VLi/LJqXB+lNRUYElIK7tJ8
 4Kq7fw2TvV3XrR1gmOwTOa68qXxqFt0YmokibE7rxkV4oa3mzGdqRFbiiDCnkjZG/M9hzavDn7x
 YR6mhNivsNqfAq+ThbB/B4Kv/KtFlE2BoUzZuLUXvswvfaSE1wi8fQ2/5QFCY+GegG9IdCUc1QO
 T9Duujp29zax4n5FHqLxA2tQQr9bTxg0aPibz4OULCrEHBeEwC0W7Fu60hsD7ejCT1NrLmSTXIc
 6TpV9JVidOtJRPjZaS570OHKD46LUNbuzH+702CWOb6h0gKi/+gJZMqOqFYKugZItihyrIUpC7X
 r9at2hSYz2letRpTDzQ==
X-Proofpoint-ORIG-GUID: vZ7Un5REaM-GbR4Nuw1OCWERq9bWJNOx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX5eqtwpI1vZgd
 YGpI+y3kjWI3No6QhH72+/xBHGQIgX/8Ibt0Cp8CAM3LWHlIwb00pv+AS8tb1rt/KiL7GDzB9au
 TFtG9XwTiqSau3vEaDRuFaGtHMzC+PQ=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b182abf cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=fw7wRsoIf99GxEsksA4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080056
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

On 12/7/26 8:09 PM, jrossi@linux.ibm.com wrote:
> From: Jared Rossi <jrossi@linux.ibm.com>
> 
> On s390x, a maximum of 8 boot devices are tried before unconditionally
> aborting the IPL, but there is no indication that this is the expected
> behavior at error time.
> 
> Add a message clarifying that any device with boot order greater than 8 is
> ignored if all previous devices failed to IPL.
> 
> Signed-off-by: Jared Rossi <jrossi@linux.ibm.com>
> ---
> v1 -> v2
>     Do not print "no device" error if boot target list was truncated
> 
>  hw/s390x/ipl.c              | 2 ++
>  include/hw/s390x/ipl/qipl.h | 3 +++
>  pc-bios/s390-ccw/main.c     | 5 +++++
>  3 files changed, 10 insertions(+)
> 
> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
> index fe107af84d..33f4be1b7b 100644
> --- a/hw/s390x/ipl.c
> +++ b/hw/s390x/ipl.c
> @@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
>      }
>  
>      if (iplb_num > MAX_BOOT_DEVS) {
> +        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
>          warn_report("Excess boot devices defined! %d boot devices found, "
>                      "but only the first %d will be considered.",
>                      iplb_num, MAX_BOOT_DEVS);
> @@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>              }
>          } else {
>              ipl->qipl.chain_len = 0;
> +            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>          }
>      }
>      s390_ipl_set_boot_menu(ipl);
> diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
> index e733c6ce31..c77609f69b 100644
> --- a/include/hw/s390x/ipl/qipl.h
> +++ b/include/hw/s390x/ipl/qipl.h
> @@ -18,6 +18,9 @@
>  #define QIPL_FLAG_BM_OPTS_CMD   0x80
>  #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
>  
> +/* Info flags */
> +#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list truncated */
> +
>  #define QIPL_ADDRESS  0xcc
>  #define LOADPARM_LEN    8
>  #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
> diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
> index b06d67c563..8207f17501 100644
> --- a/pc-bios/s390-ccw/main.c
> +++ b/pc-bios/s390-ccw/main.c
> @@ -439,6 +439,11 @@ void main(void)
>          have_iplb = load_next_iplb();
>      }
>  
> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
> +        printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
> +        panic("Aborting IPL without trying remaining devices\n");

Small nit: remove the trailing \n from the panic().

> +    }
> +

This is an edge case and may never happen in practice, but I just wanted
to mention it.

If 9 boot devices are configured, QIPL_FLAG_WARN_TRUNC is set. If the
first device fails to jump in jump_to_IPL_code(), it sets qipl.chain_len
= 0, and the new code prints the above error messages even though only
one device was actually attempted.

Should we also check that all MAX_BOOT_DEVS devices were tried before
printing this message? For example:

if ((qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) &&
    qipl.index == MAX_BOOT_DEVS - 1) {
    printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
    panic("Aborting IPL without trying remaining devices");
}

>      panic("No suitable device for IPL. Halting...");
>  
>  }


