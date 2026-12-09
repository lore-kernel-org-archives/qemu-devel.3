Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4330606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Fnb0AeYB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOAf-0006Lz-K4; Wed, 09 Dec 2026 15:21:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jdaley@linux.ibm.com>)
 id 1xbOAR-0006Eu-U3; Wed, 09 Dec 2026 15:21:40 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jdaley@linux.ibm.com>)
 id 1xbOAQ-0007eU-04; Wed, 09 Dec 2026 15:21:35 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AUXWs3495326; Wed, 9 Dec 2026 20:21:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FjxGtc
 SRJvilKaeuIr2zDnCewvJ2a0/X+KmM/glYPEc=; b=Fnb0AeYBOcEygnEQN1NLf1
 DZU23PREdKlJCcp6ClC94P3TYQwjI+S7r07XTt3sN06a/+2tyIsSRQDlB03gcVGR
 VczNrq6arG0QZIhjUa7DnjTmnhCmpQzzBY34EXSWpqMqdIj3Wet+X16zOdTpxLfx
 /F0S0ONqGucYSlYJ5Px0Map7ccG/CSscF82lifvTvn4Ej8IBRE5SSdEzJhXBHFWA
 N0M/hb8BYjnRU2hnXnlFuJb2f/vtYTyol0EIeMvDN8DVtSmQwj0uGIfbScj7W50f
 Wh1uPsSsKTJDkEBi4j+55zxxLOPAW2NsRR/KeyKeuCfVQnea8Jcc42lZScHGB/8w
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qj5jh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 20:21:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9GUvfO1803894; Wed, 9 Dec 2026 20:21:27 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6pdvh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 20:21:27 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B9KLQAU47710690
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 20:21:26 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 428EE5805D;
 Wed,  9 Dec 2026 20:21:26 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9BB1458043;
 Wed,  9 Dec 2026 20:21:25 +0000 (GMT)
Received: from [9.57.44.76] (unknown [9.57.44.76])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Dec 2026 20:21:25 +0000 (GMT)
Message-ID: <7390ff9e-bf12-4b0c-ae40-4d428d177cc7@linux.ibm.com>
Date: Wed, 9 Dec 2026 15:21:24 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: jrossi@linux.ibm.com, qemu-devel@nongnu.org, qemu-s390x@nongnu.org,
 cohuck@redhat.com, mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, zycai@linux.ibm.com
References: <20261208010915.3406940-1-jrossi@linux.ibm.com>
Content-Language: en-US
From: Joshua Daley <jdaley@linux.ibm.com>
In-Reply-To: <20261208010915.3406940-1-jrossi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Nm6Z1zq0mji6mWhQVAD97VfZfKOd3ee3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX+a1NlkynBahA
 N/+GrhYizi21qm26t9nXF+GjiwG7ME7f7F53MbbZN5aZFAXvkSCV6mwolvxmYr/V8keZP6xwUvt
 +p8sPi7O9LwYP7SQJc3E5Nws6d2c0yYBaynyIM9uGFFmEvQY2jDiRay/tdp9XoOS2vBolmgwbbx
 sYEYBAmM2xxzdhBq7sE9Gv05xreV2Qo2DYo5gZoZQ1b6N3Ow95vFWrFevdv8Chsa+quMrz2viu1
 ztbFZ98LO/mwBtpK4LrUbGRMUV7sF3fIL2PMDYO+jldUdckW6/63cQmHLQo54a4GmP0ocr+wxHw
 p1vMWdGSu8co6Zc+lLrzbyOOCAHfVUZEW+NEw3CXlsgHnDTb2+UxRv4BR1WM2mrQC4L0MDv9798
 9A9PxlqFbAKcTSl1v1ZRMxP/CFzhNIqLLyEMFsrFFQaxUvU1z2VO79y0UnqVZIjbipX1731Q6WC
 yxFdXzKAGF/5/Fen21g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX+19uIvmcOuHC
 Wlz19ZiyRvpYLoOT4GgzA1ZAoc3k0U1hbB4hZP7Jm+dxOqU04tg476KBgoTT7FW9Ka4jTASCL2z
 VlQ3jxCvRe1H9DmD3AjnbuLnY5fNUCc=
X-Proofpoint-GUID: Nm6Z1zq0mji6mWhQVAD97VfZfKOd3ee3
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b19b848 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=2-5M3cLtALWqS0ajtD0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090075
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jdaley@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

On 12/7/2026 8:09 PM, jrossi@linux.ibm.com wrote:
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
>      Do not print "no device" error if boot target list was truncated
> 
>   hw/s390x/ipl.c              | 2 ++
>   include/hw/s390x/ipl/qipl.h | 3 +++
>   pc-bios/s390-ccw/main.c     | 5 +++++
>   3 files changed, 10 insertions(+)
> 
> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
> index fe107af84d..33f4be1b7b 100644
> --- a/hw/s390x/ipl.c
> +++ b/hw/s390x/ipl.c
> @@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
>       }
>   
>       if (iplb_num > MAX_BOOT_DEVS) {
> +        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
>           warn_report("Excess boot devices defined! %d boot devices found, "
>                       "but only the first %d will be considered.",
>                       iplb_num, MAX_BOOT_DEVS);
> @@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>               }
>           } else {
>               ipl->qipl.chain_len = 0;
> +            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>           }
>       }
>       s390_ipl_set_boot_menu(ipl);
> diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
> index e733c6ce31..c77609f69b 100644
> --- a/include/hw/s390x/ipl/qipl.h
> +++ b/include/hw/s390x/ipl/qipl.h
> @@ -18,6 +18,9 @@
>   #define QIPL_FLAG_BM_OPTS_CMD   0x80
>   #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
>   
> +/* Info flags */
> +#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list truncated */
> +
>   #define QIPL_ADDRESS  0xcc
>   #define LOADPARM_LEN    8
>   #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
> diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
> index b06d67c563..8207f17501 100644
> --- a/pc-bios/s390-ccw/main.c
> +++ b/pc-bios/s390-ccw/main.c
> @@ -439,6 +439,11 @@ void main(void)
>           have_iplb = load_next_iplb();
>       }
>   
> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
> +        printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
> +        panic("Aborting IPL without trying remaining devices\n");
> +    }
> +
>       panic("No suitable device for IPL. Halting...");
>   
>   }

I'm not sure how common this scenario is, but:

The QIPL_FLAG_WARN_TRUNC flag is not cleared on a system_reset. If:

1. the flag is set
2. the boot device list shrinks
3. a system_reset is issued
4. boot fails

then the panic message will be inaccurate because the flag remained set.

---

To reproduce:

1. Start QEMU with a bunch of dummy disk images:

qemu.sh:
     mkdir -p /tmp/stale && cd /tmp/stale
     for i in 1 2 3 4 5 6 7 8 9; do truncate -s 1M d$i.img; done

     Q=<QEMU build dir>

     $Q/qemu-system-s390x -L $Q/pc-bios -bios $Q/pc-bios/s390-ccw/s390-ccw.img \
         -machine s390-ccw-virtio -accel kvm -m 256 -display none -no-shutdown \
         -serial stdio -monitor unix:/tmp/stale/mon,server,nowait \
         $(for i in 1 2 3 4 5 6 7 8 9; do
             echo -drive file=d$i.img,format=raw,if=none,id=d$i \
                 -device virtio-blk-ccw,drive=d$i,id=v$i,bootindex=$i
         done)

(you'll see 8 failures then the descriptive panic message)

2. Connect to the monitor, delete some disks, and issue system_reset:

mon.sh:
     socat -,echo=0,icanon=0 UNIX-CONNECT:/tmp/stale/mon

(qemu) device_del v9
(qemu) device_del v8
(qemu) device_del v7
(qemu) device_del v6
(qemu) device_del v5
(qemu) system_reset
(qemu) cont

You should see the same panic message, now inaccurate.

---

LLM suggests clearing the flag at the beginning of s390_init_all_iplbs():

   ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;

which LGTM.

