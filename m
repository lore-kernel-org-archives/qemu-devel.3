Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0613B606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fnjX/EXj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx9K-0005vR-4X; Wed, 16 Dec 2026 17:07:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9G-0005lC-AB; Wed, 16 Dec 2026 17:06:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9E-0000LD-8d; Wed, 16 Dec 2026 17:06:57 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKURR3484565; Wed, 16 Dec 2026 22:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=yIw8njocYcbme1WO2
 U5/2z0cDPUva8a08A2SDyANRBE=; b=fnjX/EXjfPGhCv5G7AlUae56THt4wjMAW
 sDqinidj0pfU+r2aR9VMqAHqicVnEseabByi8Xy1L4zROmk7UU2Vaku1EvSPROEs
 Br3V2YRTGqMoGNXxjX2Jz86nMD3XbRrodf25QbdEgUHzrP2o94fxIWk/FCHjWzaj
 dNUAZ+QiEEt/Xp17I3f5KYwV/DhWt15IRkOHJ0W0cxQZn7pLSes9/W3gNBydXyil
 PJ5ODQNzCX/UwERnqW4IVBq7TBmtC9nBCPvW1hOwwUyWb5V1GFp1OAq/SoGQOFrN
 ypWSf9q19dAQt6nkvpPAJus+DTTptO5x0l6VpOL75RtUKqWCp8dnw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg27g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8QE93466524; Wed, 16 Dec 2026 22:06:47 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcqxj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM6kEP30016234
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:06:46 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 805EC58056;
 Wed, 16 Dec 2026 22:06:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8DA4058060;
 Wed, 16 Dec 2026 22:06:33 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:06:33 +0000 (GMT)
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
Subject: [RFC PATCH 12/20] target/ppc: Change size of xer, so, ov, ca,
 ov32 and ca32 to uint64_t
Date: Thu, 17 Dec 2026 03:30:58 +0530
Message-ID: <20261216220106.1475167-13-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230b78 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=AXE4b2aPACJ6bDyC4oAA:9
X-Proofpoint-ORIG-GUID: UygDm1IN2QhCQaLpztjBynoviY0BLR8N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX1rJ2zA01mxnW
 T596epK9erClHCdaHGn+ADxy5tijBwR1nTctGq4UbXi8tZF16WWJ8j/1xwMvI+JbwPz9IeYUZFQ
 3Ok5u7Lls/eDd13BK5Degm11ivCcOjk=
X-Proofpoint-GUID: C66PrISsPyYUgxhqc3Wm9MoVHJNe-o1J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXxbzz21FH1oLJ
 KW0FzZM/yG1ru9lx2LU1ZtqsTapYZRrDe5Sp6YEUEHctKXwGm7YqlTDqtEA4vsLAmjTeZKrBkPy
 R7Ge/kBCcVRPVdE219pen6HICCBRHnhyA1kBqhYdUhqWp+hU9eGQcSu2c0ZkGJ/MeacQzuF714/
 E75LtpSyvGB0gnp6My1eEr6ohp7sBQZD26Q21Vm/GIyfeSPZ71kkiCeEnHyeD4CZnTGXBVStG6d
 9ymbMvAmE/FDGkzXb1Y4OBJ/6QJaUXebAH/McuJGuufVTdoGghKfBcNWX3WQvC5WeeMihBrMjFr
 QsxhNYVHQ9noXCmdIjdyrLoYdSGXjczWfFzCZauyRKzoP3ncxYLatqsilR/Fu8zBCre+JXnul8D
 gc1PyyNrMAALS1vuaB5CxstwSitFj7GYZki0WmbGtHj8q29ObhdoRUGv5bHmBQT4N4AP2aqwfSO
 PORO9lcsaepDSjPNaQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change xer, so, ov, ca, ov32 and ca32 from target_ulong to uint64_t so
that the same code serves both qemu-system-ppc and qemu-system-ppc64
(single-binary work).
Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 12 ++++++------
 target/ppc/translate.c | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 87f8e9dba8..5a5248ec0c 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1283,12 +1283,12 @@ struct CPUArchState {
     uint64_t ctr;
     uint32_t crf[8];       /* condition register */
     uint64_t cfar;
-    target_ulong xer;      /* XER (with SO, OV, CA split out) */
-    target_ulong so;
-    target_ulong ov;
-    target_ulong ca;
-    target_ulong ov32;
-    target_ulong ca32;
+    uint64_t xer;      /* XER (with SO, OV, CA split out) */
+    uint64_t so;
+    uint64_t ov;
+    uint64_t ca;
+    uint64_t ov32;
+    uint64_t ca32;
 
     target_ulong reserve_addr;   /* Reservation address */
     target_ulong reserve_length; /* Reservation larx op size (bytes) */
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 4120d99481..55cb71bf6c 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -142,17 +142,17 @@ void ppc_translate_init(void)
 #endif
 
     cpu_xer = tcg_global_mem_new(tcg_env,
-                                 offsetof(CPUPPCState, xer), "xer");
+                                 PPC_TL_OFFSET(xer), "xer");
     cpu_so = tcg_global_mem_new(tcg_env,
-                                offsetof(CPUPPCState, so), "SO");
+                                PPC_TL_OFFSET(so), "SO");
     cpu_ov = tcg_global_mem_new(tcg_env,
-                                offsetof(CPUPPCState, ov), "OV");
+                                PPC_TL_OFFSET(ov), "OV");
     cpu_ca = tcg_global_mem_new(tcg_env,
-                                offsetof(CPUPPCState, ca), "CA");
+                                PPC_TL_OFFSET(ca), "CA");
     cpu_ov32 = tcg_global_mem_new(tcg_env,
-                                  offsetof(CPUPPCState, ov32), "OV32");
+                                  PPC_TL_OFFSET(ov32), "OV32");
     cpu_ca32 = tcg_global_mem_new(tcg_env,
-                                  offsetof(CPUPPCState, ca32), "CA32");
+                                  PPC_TL_OFFSET(ca32), "CA32");
 
     cpu_reserve = tcg_global_mem_new(tcg_env,
                                      offsetof(CPUPPCState, reserve_addr),
-- 
2.55.0


