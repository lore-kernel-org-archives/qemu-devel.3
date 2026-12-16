Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5330E606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OJjo3Ff9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdncl-0000Fr-Pm; Wed, 16 Dec 2026 06:56:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xdncd-0000Ey-UU; Wed, 16 Dec 2026 06:56:40 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xdncb-0008Bo-3v; Wed, 16 Dec 2026 06:56:39 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8UHXd1941451; Wed, 16 Dec 2026 11:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=gjcXNRCaVX0+0pRzHmmLCPd9dIVNZmSKkTh0fHLpz
 UQ=; b=OJjo3Ff97Po5oiSwfzez4BZRbIFJfEjgu7+HeQ5NVW7G20dEc4bOGkg4h
 jTLX448xzYF4+pDRiJob/Opn4JSUyjZQ6Z2eGDEM3M2tCsRFD+yZka99xPlMUHrT
 eWtfZiuhpyUzYqfoMmHhs/o/W45naG6mRFQgtt8cEiNn5byHEobVsJyjy734uhzc
 W+jXI5VYiwyENc4BYMfhP1WxTyfAcIveo6oIbzSv01pkUX5jWXaw80acjAj+A0Be
 rc4w7oelYd4xJTgWYeGSz+Ed6Th4TNUgA9p3b4t4EmGxMnbOotpzebkBjUItGA1y
 H0FuQ+LiUYTVznPtbGlDaRJtjxHcg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfvt4j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 11:56:34 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBnPir3911203; Wed, 16 Dec 2026 11:56:33 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptd485-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 11:56:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGBuWSr1901180
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 11:56:32 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3FF005805C;
 Wed, 16 Dec 2026 11:56:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2175F58062;
 Wed, 16 Dec 2026 11:56:30 +0000 (GMT)
Received: from li-18a0a34c-33fc-11b2-a85c-d9f1631c5692.ibm.com (unknown
 [9.111.28.6]) by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 11:56:29 +0000 (GMT)
From: Chinmay Rath <rathc@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, harshpb@linux.ibm.com,
 milesg@linux.ibm.com
Subject: [PATCH 0/7] target/ppc: CPU code refactor
Date: Wed, 16 Dec 2026 17:26:08 +0530
Message-ID: <20261216115615.1612422-1-rathc@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: znKa8Lb73PZYAmybuOyfTe3H04_4jThb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwtpjd9nbvYKc
 yhwtzTD07tRDBm8C7BNjaBFiw7/F2wQNVtOlmPHGXVO9BSkMkkX/Bxfc0S52axEeQbMVqnOd80c
 rEx0LBiXVX+vzk0WWg7AvM5nY6s3zQA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX1xc/z6zjyPYS
 szmSFEncODVuE8QltsvmbgveEW4jbKQv4lIKtPa6kTacjbhBrQe7nOP3j30E/CLtFHgM7XLu9CS
 HTugrp29OAf0nWGvSTRm26JLOJamoWd1LyafTTYUC1zbW8MyJpySurigz0bYxDyX5t2dWHpYcAR
 IBIaGU/S4H3GY0ThyyN4uWOGxDpTS0Wy/BRtRAS1JWc65Bd1BxMrnoZ1oYdiNzbHLzc1CPi/oqi
 dZlNcs6JEq3G2HOAr7dIKGuoAX+3i5aonkCgXLOxHTlpXC2e7ZVWM0jncpZYBw5WxLnxge9Zpv2
 +cSsOJKxhDqBanH/xlcSoczWvS25X3YcSE3y88IKeg0yGhmGO2eEB0xLMHmK66QSx4h8V6LCbTp
 X73HeQnbU2zTISPOj8a8MVH8S7wLbLAQNk0eJb3y+CwisEDSrREEIeseJ/ZcGQ3Xx8xXxfuOCYu
 0HgAV3nAYdkfwpxUuSw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b227c72 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=u_I2fJ_vfWwSkHIdSl4A:9
X-Proofpoint-GUID: znKa8Lb73PZYAmybuOyfTe3H04_4jThb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
Received-SPF: pass client-ip=148.163.158.5; envelope-from=rathc@linux.ibm.com;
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cpu_init.c file is about 8000 lines long as of now and consists of
a myriad list of functions that can be categorized into specific types.
This series aims to split/refactor cpu_init.c into multiple smaller files
based on the functionality of routines and the CPU type for better maintainability.

Split details :
1. Routines initializing exception vectors into a new file; ~ 500 lines.
2. Routines registering SPRs for CPUs into 3 new files. One for book3s
   32 bit, book3s 64 bit and embedded cpus each; ~ 500, 1000 and 1000
   lines respectively.
3. Routines initializing processors and CPU family definitions into 3
   files. One for book3s 32 bit, book3s 64 bit and embedded cpus each;
   ~ 2000, 900 and 1000 lines respectively.

New length of cpu_init.c is ~1100 lines.

The series does no functional change.

Since the new files are under target/ppc, there is no need to update the
MAINTAINERS file. They by default fall under the PowerPC TCG CPUs module.

Since the new files are splits from an existing file, I have retained
the license boilerplate header of the original file in all the new
files. SPDX license identifier is added, mentioning LGPL-2.1-or-later,
as indicated in the original file's license boilerplate header.

The checkpatch script judges one ERROR and one WARNING due to this, but
mentions that this is permissible in case of code derived from a source
file with an existing declared license, which is precisely the case in
this series.

Refactor efforts are assisted by AI.

Chinmay Rath (7):
  target/ppc: cpu_init_excp: split out exception vector initializers
  target/ppc: cpu_spr_book3s32: split out classic 32-bit SPR register
    initializers
  target/ppc: cpu_spr_embedded: split out embedded SPR register
    initializers
  target/ppc: cpu_spr_book3s64: split out Book3S 64-bit SPR register
    initializers
  target/ppc: cpu_proc_book3s32: split out classic 32-bit CPU proc
    initializers
  target/ppc: cpu_proc_embedded: split out embedded CPU proc
    initializers
  target/ppc: cpu_proc_book3s64: split out Book3S 64-bit CPU proc
    initializers

 target/ppc/cpu_init.c          | 6667 +-------------------------------
 target/ppc/cpu_init.h          |    5 +
 target/ppc/cpu_init_excp.c     |  498 +++
 target/ppc/cpu_init_excp.h     |   50 +
 target/ppc/cpu_proc_book3s32.c | 1939 ++++++++++
 target/ppc/cpu_proc_book3s64.c |  840 ++++
 target/ppc/cpu_proc_embedded.c |  998 +++++
 target/ppc/cpu_spr_book3s32.c  |  572 +++
 target/ppc/cpu_spr_book3s32.h  |   38 +
 target/ppc/cpu_spr_book3s64.c  |  943 +++++
 target/ppc/cpu_spr_book3s64.h  |   78 +
 target/ppc/cpu_spr_embedded.c  | 1047 +++++
 target/ppc/cpu_spr_embedded.h  |   51 +
 target/ppc/meson.build         |    7 +
 14 files changed, 7084 insertions(+), 6649 deletions(-)
 create mode 100644 target/ppc/cpu_init_excp.c
 create mode 100644 target/ppc/cpu_init_excp.h
 create mode 100644 target/ppc/cpu_proc_book3s32.c
 create mode 100644 target/ppc/cpu_proc_book3s64.c
 create mode 100644 target/ppc/cpu_proc_embedded.c
 create mode 100644 target/ppc/cpu_spr_book3s32.c
 create mode 100644 target/ppc/cpu_spr_book3s32.h
 create mode 100644 target/ppc/cpu_spr_book3s64.c
 create mode 100644 target/ppc/cpu_spr_book3s64.h
 create mode 100644 target/ppc/cpu_spr_embedded.c
 create mode 100644 target/ppc/cpu_spr_embedded.h

-- 
2.56.1


