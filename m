Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0AF606A330
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pDAkaRp3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJDu-000762-L9; Wed, 09 Dec 2026 10:04:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy0x48@linux.ibm.com>)
 id 1xbJDt-00074u-1B; Wed, 09 Dec 2026 10:04:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy0x48@linux.ibm.com>)
 id 1xbJDr-0004JQ-2G; Wed, 09 Dec 2026 10:04:48 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AUOYi3503149; Wed, 9 Dec 2026 15:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=LNfCxMtfsH7PupAnF4YhJyeFFCnM6+lEt5frq0vdX
 d4=; b=pDAkaRp3h4rJfU4SIc4rJOlxpz2EHE19OKy9Qsg9jxx5eBM1PMs9kb3Wf
 8imeHV6IgbQOM+mq8bxXt0P45TMKrwXECoKno4L5hABx70UwnZT+pCZsl0mypmUT
 bA/EpSVsDB6EZ55Q0GWsvY6RlS4u0ZG9PBNV9SJ428cPRIzv4CH7dbH8m6x9LLWc
 +SDuVN/Z64S4wXI8HGA07dcHCrG6PFRyRArMXYR0quBX7TmZBV1smIn3+fWhlhJ8
 RKHaTdQnLA/yB/BfGfIdL1iLZo3yYKnqvlQ5LXaAgH9iNgocaAJYvjsjYhGsMGnj
 JG1WLIvERsBY7IouPZ8PlverVPZkQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab447k3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:04:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AYLnl1413755; Wed, 9 Dec 2026 15:04:40 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6n9tf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:04:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B9F4chq33358510
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 15:04:39 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8E58958076;
 Wed,  9 Dec 2026 15:04:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 737F258071;
 Wed,  9 Dec 2026 15:04:36 +0000 (GMT)
Received: from work.ibm.com (unknown [9.111.52.10])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Dec 2026 15:04:36 +0000 (GMT)
From: Andrew Holden <andy0x48@linux.ibm.com>
To: qemu-devel@nongnu.org, iii@linux.ibm.com, freude@linux.ibm.com
Cc: qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com,
 Andrew Holden <andy0x48@linux.ibm.com>
Subject: [PATCH v3 0/3] Fix AES/PAES CPACF register update on faults
Date: Wed,  9 Dec 2026 15:04:31 +0000
Message-ID: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXytXkkOUIb52h
 eldfaY3VNNmgs7OxmoCU1mxffhd+wdUdRbg+Q8+xfCwHapuWV4ZXLxZ49tjxXSabmqpRvPsHHQU
 UT6yMd1qfq3ArfLYY7x4yReD25TaOA6sjVBFWN3a0B7SmFCwQh2Q/Iy1gKaBJxOZL9Gg9RYD4BJ
 ZZx/NsLuKn89Ft1VTZmhVfc7EZ8aTqlR4UPeNNh7r08XwsgWaktOn6X1H4RzmmjpSXZMouEy75v
 mm3yZ2/58Rx6Isk+jySIIt+f5t7zTpBUSU/fPHdhGZExPpaMEUaQ5YXZxsS/FBpmNezTuxu3V6r
 NhqKZu+Ouw20GgTY0cXlAQbSmWF3uymRsn7aOdCfS48PokVIMef3ziUvVmoKr/RnokXV72V2AoQ
 P5cIopkI+zJG/XFtmr2+ETpxo4Pi4DBtG42KnyMNUMpjz6Hh5uVv0j8CUOGvDrvwMFynxoaDA00
 yJMUkIaEPYs6vpvYdLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyTZEWmqLy9o3
 s/SxWOJ93089UOUeE2IYIeDsEI3oS7ywCNiINOJOfWE8p9g8hnHOmqS2x5nKYKGloRQbQXpwXl9
 VejfG8ECXhUftgRO57dx4ur/QRBIsDg=
X-Proofpoint-GUID: q5gwi3F5dThuZESJEsxReTLrE_u0lTfI
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b196e08 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=woak3cZVeigv11IYnT8A:9
X-Proofpoint-ORIG-GUID: q5gwi3F5dThuZESJEsxReTLrE_u0lTfI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=andy0x48@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes how the CPACF AES helpers (ECB, CBC, CTR, XTS, with
both clear key and protected keys) behave when a guest memory access
faults in the middle of an instruction. A fault could leave a block
partially written, and the registers, CBC IV and XTS tweak not matching
the completed blocks, so the instruction would not continue where it
stopped.

Each block is now probed with access_prepare() before anything is 
written, which applies to the source, destination, and IV/tweak. The
registers are now updated last, so a fault leaves the block unwritten
and a re-invocation redoes it. Block copying is handled by
aes_read_block() and aes_write_block(), shared by the clear-key and
prot-key functions. 

The IV/tweak range is probed before the block is written, so a fault on
this is unlikely. The data and IV stores are still two separate steps
however. If the IV/tweak store fails after the data store, e.g. because
another thread changed the page post-probe, a re-invocation would not
redo the block cleanly when the source and destination overlap.
Currently, I can't make the two stores a single operation.

Testing:
qemu-s390x and qemu-system-s390x build, with current cpacf tests
passing, along with four fault tests written by Harald Freudenberger -
these were built and excercised in linux-user mode, targeting the
relevant instructions.

Notes:
  - Prot-key functions are covered by existing cpacf tests, but no fault
    test currently exist. 

---
Changelog:
v3:
  - Add two access_memcpy_[to/from]_buf() to mem_helper.c, which
    copies chunks of memory between guest/host buffers using memcpy with
    a slow fallback.
  - Export access_memmove().
  - Remove verbose comments around set_helper_retaddr() calls.
  - Include testcase updates in this series.

v2:
  - Probe src, dst, and IV/tweak ranges with access_prepare() before
    writing, so a fault leaves block unwritten, incl. block that crosses
    page boundary.
  - Share AES w/r block helper for all functions.
  - Extend fix to prot-key functions.
  - Squash each cipher mode fix commits into one.
  - Include testcases in this series.

Links:
v1: https://lore.kernel.org/qemu-devel/20261008154455.369004-1-andy0x48@linux.ibm.com/
v2: https://lore.kernel.org/qemu-devel/20261120131443.61606-1-andy0x48@linux.ibm.com/

---

Andrew Holden (2):
  target/s390x: export access_prepare, access_memmove, and add memcpy
    helpers
  target/s390x/tcg: update regs and IV/tweak per block in CPACF AES/PAES

Harald Freudenberger (1):
  tests/s390x/tcg: Add cpacf clear key register update tests

 target/s390x/s390x-internal.h           |  31 ++
 target/s390x/tcg/cpacf_aes.c            | 342 +++++++++------
 target/s390x/tcg/mem_helper.c           |  89 ++--
 tests/tcg/s390x/cpacf-km-ecb-fault.c    | 378 +++++++++++++++++
 tests/tcg/s390x/cpacf-km-xts-fault.c    | 525 ++++++++++++++++++++++++
 tests/tcg/s390x/cpacf-kmc-cbc-fault.c   | 484 ++++++++++++++++++++++
 tests/tcg/s390x/cpacf-kmctr-ctr-fault.c | 430 +++++++++++++++++++
 tests/tcg/s390x/cpacf.h                 | 103 +++--
 tests/tcg/s390x/meson.build             |   4 +
 9 files changed, 2212 insertions(+), 174 deletions(-)
 create mode 100644 tests/tcg/s390x/cpacf-km-ecb-fault.c
 create mode 100644 tests/tcg/s390x/cpacf-km-xts-fault.c
 create mode 100644 tests/tcg/s390x/cpacf-kmc-cbc-fault.c
 create mode 100644 tests/tcg/s390x/cpacf-kmctr-ctr-fault.c

-- 
2.56.1


