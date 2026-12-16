Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAD1606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XDyFeUvb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx63-0002W2-98; Wed, 16 Dec 2026 17:03:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx60-0002Vg-C8; Wed, 16 Dec 2026 17:03:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx5y-0001Ur-GG; Wed, 16 Dec 2026 17:03:36 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUFHM484107; Wed, 16 Dec 2026 22:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=ChDLz8rAGOcnmBDA5BFvIVvNdU3u0nZu4FnTIQxbK
 TA=; b=XDyFeUvbDySjUa9RVRCx645UVixrNyp4owDFN7meuw+nO7hfRnh0yvBKX
 9gTWE8QmA7qJJpyFOHX2DN96SmFRlOw2jXY8Wu74KbF8ZMkPg7SxRmbFMJkGzzHo
 e5p3ldZnFhc8IcHz3EuR6/2apnTOpqsUgH4ZIKhWb2okGfkMJNCmovK/ztHnTXo5
 OzvpKz/BuPsW8NSkZcTe9IeW9NVhB38eGwQwjdpgshAqWqxOJgQ7mYQr8J+y3blK
 eHP8ZkM4MgWZVqMEO80ZTxqCBEbysmcYAle7Wgfc0UeTr8ZLadvxJTRmrmS26IDH
 OF7tnrP7eIfL1zZ/n+zcBifIPpYjA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg1wa-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:03:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8S7c1857868; Wed, 16 Dec 2026 22:03:13 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k37fj1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:03:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM2HZX12583478
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:02:17 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5AE6D58056;
 Wed, 16 Dec 2026 22:03:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 45C5E5803F;
 Wed, 16 Dec 2026 22:02:59 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:02:57 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
Subject: [RFC PATCH 00/20] ppc: make CPUArchState and KVM code compile-once
 (single binary prep)
Date: Thu, 17 Dec 2026 03:30:46 +0530
Message-ID: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230aa2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=sJYSZbPhfVkwtkNzlqgA:9
X-Proofpoint-ORIG-GUID: rG_oUIqLxO1bQweOqK3tRrd5elGLCfx-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXw7lQt1mlrUu3
 atIGl1yBCZo/IQgToqSlzFWn5AlYC4e6OTIaCjcjno7GFJFh8R1//hs0yD7yhwGiMGqG6gYNL3m
 DdlmGi8pKA3aoX3u+zDaD8Zb8dwQN0k=
X-Proofpoint-GUID: UbwOSRqkCcqp4wHWh0cl3AJ7y2A6Xd49
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX8kXHXcu4HC6p
 4QnEFbro/6VYUXrsM40tBucKcO3NXmRqu4SIcNr7eWHkSxMoTzRkdq20P1qtClOIZRrn3mZQYV5
 bTPgm2r3FQxuJDtqHX3gWAgawXth7AHD1owHadqB0Yw6+Iq/5ThWUUWaAjwiUZpdq8bfbM3nu79
 WErV5JA/grBSUttphE9dHY+/eCZW7gcxH4kd5pfbkElQk7XMAT6mi021NoKxVBRnpiohdOrNu5D
 yMFPlT8XTFT8IonnM60YXuBTN0Y19s4Kd1eku3+7aPKBV8KoaMjjBR0mQUj7OG5ixWxZrKhk4+n
 na529nqrnHyuj9Dr2MGzu7gRQS9zPXPmicxcDXHzahA/9oV4B0VqjxLxPNFnR8naeCsJeJKm0Kx
 e7Kb04t93zEc+5WVY33uzgL59CWRjLjiFJBQOquW8SHD5BgJlc0GDYEC3qPmLTb/Aao42joCstD
 hsvZRmUVDH5aXS8Cw+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series is the initial work for supporting a qemu single binary for
PowerPC architecture.

In this patch series:
- Use a single QOM CPU type name for both the ppc and ppc64 binaries.
- Make the CPUArchState struct same for the 32-bit and 64-bit ppc QEMU binaries,
  by removing the TARGET_PPC64 and CONFIG_KVM guards and converting the fields
  from target_ulong to uint64_t.
- Convert VMSTATE_UINTTL* to new custom VMSTATE_TL* helpers, so that the
  migration format stays the same for 32-bit and 64-bit ppc guests.
- Fix the uint64_t conversion on big-endian hosts for CPUArchState fields.
- Fix the logging format by converting TARGET_FMT_lx to PRIx64.
- Remove all the CONFIG_KVM usages from the ppc C source files, by creating a
  new kvm-stub.c file in which the KVM prototypes are declared unconditionally,
  and by moving the other KVM functions and inline asm into kvm.c.

Patches 9-20 convert CPUArchState fields from target_ulong to uint64_t.
On ppc32, the translator still accesses these fields as 32-bit values, so the
upper 32 bits can hold stale data if C code stores a sign-extended or wider
value (e.g. a negative constant). I fixed the cases I found (pegasos hypercalls,
KVM register reads via kvm_ppc_tl()), but I have not verified every use of the
converted fields, so there may be more. Will thoroughly verify it in later
versions, but first wanted to get some feedback on the current approach.

Note: I shall be on vacation till year end, so please expect a delayed response.

Utkarsh Verma (20):
  target/ppc/cpu-qom: use single QOM CPU type name
  target/ppc/cpu: make CPUArchState field target independent
  target/ppc/cpu: pick PPC_ELF_MACHINE at run time
  target/ppc: add kvm-stub.c file for non-KVM stubs
  hw/ppc/pef: move KVM SVM code into kvm.c/kvm-stub.c
  target/ppc/cpu: Register "host" CPU core type dynamically at runtime
  ppc: Replace remaining CONFIG_KVM checks with kvm_enabled()
  target/ppc/kvm: set SPR ONE_REG ids from a table in kvm.c
  target/ppc: Change size of gpr and gprh to uint64_t
  target/ppc: Change size of tgpr and tm_gpr to uint64_t
  target/ppc: Change size of nip, lr, ctr and cfar to uint64_t
  target/ppc: Change size of xer, so, ov, ca, ov32 and ca32 to uint64_t
  target/ppc: Change size of reserve* fields in CPUArchState to uint64_t
  target/ppc: Change size of msr fields in CPUArchState to uint64_t
  target/ppc: Change size of spr and ppc_spr_t default_value to uint64_t
  target/ppc: Change size of segment registers, BATs and TLB entries
  target/ppc: Change size of exception vector related fields to uint64_t
  target/ppc: Change size of bhrb fields to uint64_t
  target/ppc: Change size of fpscr to uint64_t
  target/ppc: Drop target_ulong from the vmstate unused-field

 hw/ppc/e500.c            |   6 -
 hw/ppc/pef.c             |  54 +-----
 hw/ppc/pegasos.c         |  13 +-
 hw/ppc/ppce500_spin.c    |   2 -
 hw/ppc/spapr_cpu_core.c  |  10 +-
 target/ppc/cpu-qom.h     |   4 -
 target/ppc/cpu.h         | 106 +++++------
 target/ppc/cpu_init.c    | 207 ++++++++++++---------
 target/ppc/excp_helper.c |  14 +-
 target/ppc/helper_regs.c |  10 +-
 target/ppc/int_helper.c  |   6 +-
 target/ppc/internal.h    |   2 +-
 target/ppc/kvm-stub.c    | 385 ++++++++++++++++++++++++++++++++++++++
 target/ppc/kvm.c         | 218 +++++++++++++++++++---
 target/ppc/kvm_ppc.h     | 389 ++-------------------------------------
 target/ppc/machine.c     | 100 +++++++---
 target/ppc/meson.build   |   2 +-
 target/ppc/misc_helper.c |   4 +-
 target/ppc/mmu-booke.c   |   2 +-
 target/ppc/mmu-hash32.c  |   8 +-
 target/ppc/mmu-radix64.c |   4 +-
 target/ppc/mmu_common.c  |  30 ++-
 target/ppc/mmu_helper.c  |  18 +-
 target/ppc/spr_common.h  |  20 +-
 target/ppc/translate.c   |  86 +++++----
 25 files changed, 949 insertions(+), 751 deletions(-)
 create mode 100644 target/ppc/kvm-stub.c

-- 
2.55.0


