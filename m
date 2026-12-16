Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B797B60A260A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KFaFJ5pc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx9t-0006V4-M4; Wed, 16 Dec 2026 17:07:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9U-0006Ie-4T; Wed, 16 Dec 2026 17:07:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx9R-0000Ma-V6; Wed, 16 Dec 2026 17:07:11 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUX8r627508; Wed, 16 Dec 2026 22:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=1rts8IDJeJ4/f5M9+
 cgceBo3b7mWgjlFCSe7h+yAApg=; b=KFaFJ5pcBxTH9Z/glfHxGf/9OQBsUXXx+
 MrBVjGvf7KhCYyf6kGfAc/rh1xPffGF1ZJH6PbyS1KXds1NVNGPjvg51G8gs1qvW
 QCloiLtleHcdMdGThYvwnanqIXl9M3gL9H/vwol99LIKywsRWbeRlG3S79d0PZlv
 RQXxgwkTQjxGbk2ZAZJDy81oFVkYub0HoS5HSPsOdSV/mrkCNhz3zFlpXirm3ft/
 ossVSbJ+COFa+wRshrTSrhZoNf4ueSiRmkZWH7ioQ4//v8pGoj+OTGH9HaMDcNUu
 n2O8fl+d2vn803F6CG6YaLYyp/X497PWuK55AM7y+cKO7iU8f2vHQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpvk90-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8NVH3864118; Wed, 16 Dec 2026 22:06:58 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfb258-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:06:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM6uhi25035480
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:06:57 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DC7375803F;
 Wed, 16 Dec 2026 22:06:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 817645805A;
 Wed, 16 Dec 2026 22:06:47 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:06:46 +0000 (GMT)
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
Subject: [RFC PATCH 13/20] target/ppc: Change size of reserve* fields in
 CPUArchState to uint64_t
Date: Thu, 17 Dec 2026 03:30:59 +0530
Message-ID: <20261216220106.1475167-14-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: osL6UTO9O_FJbRhvgJVQDkTVWTXpRmX9
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b230b83 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=_80hRH5ziWLbwMlWs60A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX9u6kbzEEK+cP
 B4KGtVpOcI9HOUTCZamXp+NtYenDfOfA/SbaW2pwSPhxQzpQPD4YN8xgG//JcewJS5vLr6VRQRt
 7YAANz0kzKWxBUTM7IYRmj0ly/8tP8M=
X-Proofpoint-ORIG-GUID: 72yD74fjqxFSyMKct5jgARP0ADi5b6mU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX4BnUEwZp1SGH
 u5HcaM+z3E+bWISgx5HsqBJGlRLh/Mz9XDfJ3z3xEWS+PsGzW/pA++8S028NXMP0EA3Dock113j
 TnMI0Ledqolx3f39/P1+6Jp5o8tY1ibXbB0Znq2psz3eugaGyb4o/9i3zIGBoFemC1D7Ei0nwEG
 XEtK3s3jIvZRoiiOKqAqpG0JXnZuDzBDlB6mOH24DyeD12nCYpnWSQARQZNJR4HHxN1VoW0bA+o
 NbSmKKgZ/xTLqDQZFnQUfQUvP+Md5cPc+sZ1l1RcIvZfi/ezbFZzuozHZDpf2Lslvqse3F9Rt/J
 7qpdpBuWSS98wWvyj7jsiL4NVIzXkpT+8FDlOFY7pmgsEkOiU0ZZ5v/FrgXqVfjraIFqzDILaY7
 PWfyzgPrRD252aFqrW4stLec6I0lTInJriDOktCNJZyfx2YJABvB8QqegFUR/M63cT0nA2GJy8j
 hSEYguPVpSsLOulKc8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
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

Change reserve_addr, reserve_length, reserve_val and reserve_val2 in
CPUArchState from target_ulong to uint64_t so that the same code serves
both qemu-system-ppc and qemu-system-ppc64 (single-binary work).

Fix the logging format by converting TARGET_FMT_lx to PRIx64.

Convert the VMSTATE_UINTTL to VMSTATE_TL to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 8 ++++----
 target/ppc/cpu_init.c  | 4 ++--
 target/ppc/machine.c   | 8 ++++----
 target/ppc/translate.c | 9 ++++-----
 4 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 5a5248ec0c..57adf411f8 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1290,10 +1290,10 @@ struct CPUArchState {
     uint64_t ov32;
     uint64_t ca32;
 
-    target_ulong reserve_addr;   /* Reservation address */
-    target_ulong reserve_length; /* Reservation larx op size (bytes) */
-    target_ulong reserve_val;    /* Reservation value */
-    target_ulong reserve_val2;
+    uint64_t reserve_addr;   /* Reservation address */
+    uint64_t reserve_length; /* Reservation larx op size (bytes) */
+    uint64_t reserve_val;    /* Reservation value */
+    uint64_t reserve_val2;
 
     /* These are used in supervisor mode only */
     target_ulong msr;      /* machine state register */
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 05caba35b0..cdd8f4df72 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7650,8 +7650,8 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
         }
         qemu_fprintf(f, " %c%c", a, env->crf[i] & 0x01 ? 'O' : ' ');
     }
-    qemu_fprintf(f, " ]     RES %03x@" TARGET_FMT_lx "\n",
-                 (int)env->reserve_length, env->reserve_addr);
+    qemu_fprintf(f, " ]     RES %03x@%0*" PRIx64 "\n",
+                 (int)env->reserve_length, w, env->reserve_addr);
 
     if (flags & CPU_DUMP_FPU) {
         for (i = 0; i < 32; i++) {
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 1fa6e9e1c4..d9237910de 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -719,11 +719,11 @@ static const VMStateDescription vmstate_reservation = {
     .minimum_version_id = 1,
     .needed = reservation_needed,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINTTL(env.reserve_addr, PowerPCCPU),
-        VMSTATE_UINTTL(env.reserve_length, PowerPCCPU),
-        VMSTATE_UINTTL(env.reserve_val, PowerPCCPU),
+        VMSTATE_TL(env.reserve_addr, PowerPCCPU),
+        VMSTATE_TL(env.reserve_length, PowerPCCPU),
+        VMSTATE_TL(env.reserve_val, PowerPCCPU),
 #if defined(TARGET_PPC64)
-        VMSTATE_UINTTL(env.reserve_val2, PowerPCCPU),
+        VMSTATE_TL(env.reserve_val2, PowerPCCPU),
 #endif
         VMSTATE_END_OF_LIST()
     }
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 55cb71bf6c..faa01241ba 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -155,18 +155,17 @@ void ppc_translate_init(void)
                                   PPC_TL_OFFSET(ca32), "CA32");
 
     cpu_reserve = tcg_global_mem_new(tcg_env,
-                                     offsetof(CPUPPCState, reserve_addr),
+                                     PPC_TL_OFFSET(reserve_addr),
                                      "reserve_addr");
     cpu_reserve_length = tcg_global_mem_new(tcg_env,
-                                            offsetof(CPUPPCState,
-                                                     reserve_length),
+                                            PPC_TL_OFFSET(reserve_length),
                                             "reserve_length");
     cpu_reserve_val = tcg_global_mem_new(tcg_env,
-                                         offsetof(CPUPPCState, reserve_val),
+                                         PPC_TL_OFFSET(reserve_val),
                                          "reserve_val");
 #if defined(TARGET_PPC64)
     cpu_reserve_val2 = tcg_global_mem_new(tcg_env,
-                                          offsetof(CPUPPCState, reserve_val2),
+                                          PPC_TL_OFFSET(reserve_val2),
                                           "reserve_val2");
 #endif
 
-- 
2.55.0


