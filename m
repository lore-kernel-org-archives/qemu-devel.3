Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CB5606A68A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/XqR3Ze
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx9E-0005SX-6J; Wed, 16 Dec 2026 17:06:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8o-0004ss-5y; Wed, 16 Dec 2026 17:06:35 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx8l-0000Jc-J8; Wed, 16 Dec 2026 17:06:28 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUH7f486643; Wed, 16 Dec 2026 22:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=fhSPv70fNwuIwFjJz
 9BFz1ZzMkCwyH35Ex90rEwyGbU=; b=c/XqR3Ze4AzLCis43eYQ693YQfJHaBhhg
 92WS5Jp1UOgA6mM8L4DeUeS9ysJB9ajKeSN/NyO6SJ+Hj7J1dLgdsDvlBF7EMw1c
 LihB0ZwK3IXjzLl9wNCgOWQ93A2ObqU9obYcPepVVdOGSup9fhTgnQzRujFTerg3
 Sdbv41w4dttDzlU3PywK/Gh5RRIDJz+EEd2NKWsK8EVUqF+K+J1a7gdSWxucGaZO
 4Yu+Qnxjtb9jZNG7skgBYp4k/FlGKDWkDUuEsU8u4HKT4Lgx2HYlrOW+5o4/6qx3
 yGCpQUtplnrb/t7xC4DO8I89jaxIzrzoEWVIyWTKO+XRVuxux9r6w==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqc32-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8Q9T278872; Wed, 16 Dec 2026 22:06:21 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptf9rs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:21 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM6KXx31589018
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:06:20 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CF4D95805A;
 Wed, 16 Dec 2026 22:06:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C79F58056;
 Wed, 16 Dec 2026 22:06:12 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:06:11 +0000 (GMT)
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
Subject: [RFC PATCH 10/20] target/ppc: Change size of tgpr and tm_gpr to
 uint64_t
Date: Thu, 17 Dec 2026 03:30:56 +0530
Message-ID: <20261216220106.1475167-11-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: e_nsVwsLW8414s4lXjj_HDb2Qlf_zKvj
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230b5f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=aE2YLWQkIuPOxU2tzuUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXwqEbz1rLuvZf
 F305yW1rJ59M4FW+iuXkI8xUB6tTvTGRTOYtu6AGbrIJ45iXf7xQXhm/SBrocNnYHGgzh61Ugel
 /43Dldec9YD18h0jN3tu1+liT+nkO/vC2bs/A/5u+mVGvAgYi9JMRfxNu/rDvo7Z13z6x29su4Y
 dkx4DS+S76qPGhhDr3Q6IIn0a7ZpsTF2isgGf8dU9SMaOe+G4vtMUbdrk6LqXAt0PMAEnaK9SZn
 CHTilndg+eiRyLDZsde14ZYqV6MBpOvUN/L3JCP1GytVfl1bm7HZYDm5/zOvjNnA+OMiry/09Ny
 Ba9jHOJpFQRIiFZwhUqRIaztacT8JO9EhculjeZ45f2yitSD7I/c2HMk5vYBRXXouXNgm+S0niv
 bOrw3qofqht4Gr3+LiiUl8fEzecUJ7PNqUdLI0c90mv+6UJvz7NP3YCWfSL9W3xxHwaF8PyZPiM
 MO+sR68FLOZ/YhRtPXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX/iqBi/5oo6D8
 igfaNQEPk2Yfk5yoi5+FRe4XWtcWMlvwoyEJnW0EnsSWVfZQK/kaMEXH7zLJ59Qj7L+w9KnGVLq
 d8f+y0QwPZnkxHXM1ASCjRhkeeE8ii0=
X-Proofpoint-GUID: my1XGmgppqw81NJrr9AGpdqyOkX7T54J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change tgpr and tm_gpr from target_ulong to uint64_t so that the same
code serves both qemu-system-ppc and qemu-system-ppc64 (single-binary
work).
Also, use the VMSTATE_TL_ARRAY migration helper to keep the migration
format same for both 32 and 64 bit ppc guests.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h     | 4 ++--
 target/ppc/machine.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 4b43379bce..16b0675c3a 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1297,7 +1297,7 @@ struct CPUArchState {
 
     /* These are used in supervisor mode only */
     target_ulong msr;      /* machine state register */
-    target_ulong tgpr[4];  /* temporary general purpose registers, */
+    uint64_t tgpr[4];  /* temporary general purpose registers, */
                            /* used to speed-up TLB assist handlers */
 
     target_ulong nip;      /* next instruction pointer */
@@ -1445,7 +1445,7 @@ struct CPUArchState {
     uint8_t wdt_period[4];
 
     /* Transactional memory state */
-    target_ulong tm_gpr[32];
+    uint64_t tm_gpr[32];
     ppc_avr_t tm_vsr[64];
     uint64_t tm_cr;
     uint64_t tm_lr;
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 35b4559300..d2b329d583 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -465,7 +465,7 @@ static const VMStateDescription vmstate_tm = {
     .minimum_version_id = 1,
     .needed = tm_needed,
     .fields = (const VMStateField []) {
-        VMSTATE_UINTTL_ARRAY(env.tm_gpr, PowerPCCPU, 32),
+        VMSTATE_TL_ARRAY(env.tm_gpr, PowerPCCPU, 32),
         VMSTATE_AVR_ARRAY(env.tm_vsr, PowerPCCPU, 64),
         VMSTATE_UINT64(env.tm_cr, PowerPCCPU),
         VMSTATE_UINT64(env.tm_lr, PowerPCCPU),
@@ -610,7 +610,7 @@ static const VMStateDescription vmstate_tlb6xx = {
                                             env.nb_tlb,
                                             vmstate_tlb6xx_entry,
                                             ppc6xx_tlb_t),
-        VMSTATE_UINTTL_ARRAY(env.tgpr, PowerPCCPU, 4),
+        VMSTATE_TL_ARRAY(env.tgpr, PowerPCCPU, 4),
         VMSTATE_END_OF_LIST()
     }
 };
-- 
2.55.0


