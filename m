Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148B6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mRkAzACm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx7z-0003h3-HM; Wed, 16 Dec 2026 17:05:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7y-0003gd-RX; Wed, 16 Dec 2026 17:05:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7x-0008VZ-0w; Wed, 16 Dec 2026 17:05:38 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUuCJ627830; Wed, 16 Dec 2026 22:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=oXmga/eHDNP851Np0
 5bnyYxY6YwVHVgnRKhtp6NSDpw=; b=mRkAzACmDgva+LLE7tcAzwMLSlRD0Vmua
 lhrqt8TnWyywNyBUwR8BMHoIzS54ANOF+EK5smUedCwgPt/3G4k2JlQiUnvZNGXy
 S9Tj5zdQ4UP3w0qMEnXRz3ulvyLlCUBldgRiPW3cDthYN34yuTMZsFAxAkYAhbUH
 EBavfgv6a0E16T6u6YKzOzuYXe/4k12CVIicHMSMKkSmayVCojIby+UMerNk8m1r
 CQfRdin09JdXPl+PhevlM2vzBPq9gGLjmbmezvBlDGM+hwXzUkXwfiWDwJneh0ic
 W8S+PDV6Q+MlQhJxuUnFbPRb3idGnDUB3/iqi3r02ciuzGoK641/A==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpvk5p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8PqW1857847; Wed, 16 Dec 2026 22:05:29 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k37ft3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:29 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM5SO718940490
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:05:28 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0D96A58063;
 Wed, 16 Dec 2026 22:05:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9EDC958056;
 Wed, 16 Dec 2026 22:05:18 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:05:18 +0000 (GMT)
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
Subject: [RFC PATCH 06/20] target/ppc/cpu: Register "host" CPU core type
 dynamically at runtime
Date: Thu, 17 Dec 2026 03:30:52 +0530
Message-ID: <20261216220106.1475167-7-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: p8NrFTOSfPxGcICk_LSHsAMLGueKyDFU
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b230b2a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=acJgQWDZBH2he4BCEEMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX28nE9MPg48Md
 2UUxWk+q5kmqMWIUL2/wBFy1Px1GKWdwb22FKpD+esiVdpORYOBdECyd19YZjNAoehTUvaJ2Q/D
 I433yyIc3rykQ1Kh/4tr+jk+/xQDcSc=
X-Proofpoint-ORIG-GUID: iJ6SJBL0fzo3S36MuY_UvrUrzOeqB0A6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX6KYr4htq72l8
 p2ZQYeKFvFEv1Bp8kKskDZq0nL6Wb40wRKykV7BA7PGU2zX5YJ3XFQJeioT4SicDuFaQsNY7W/G
 hHgUiVL18BQB20zTO3rJs+CE4U20Quw6bsZ0olWDGiNzaBOh/yD3TWC2gi46GqaP5Lv0xwg2Bi7
 D8nKjELukXs8c6AT0SApvtAwo9NN51ksBG6s9+MhJr+jawO/EZMhQ7cY0MPyxQOYQ4Lp2SJvZdo
 hp49Fvcquvor4ZzUMssBLufdJHHP8ijUTlaeziwB/S4mpO5jMbhY17TphbsewwdX/f+To39aTcA
 /Q997wKx/f6kkV+E4WM6SCpirnQK9KXp/nDKinEo9zlRrmMVE/WK6/nH97DkYtDKd0V5TjiRzKZ
 q40uXg2H8wXNJiLN4AMzEYc5tCnjIry23r2i1NJPNd9fGHeDEepZuIYHZOhbIjXaOTzlG9XbOOt
 eGVhFN0w2k6B6RExabQ==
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

The "host" core type was statically registered under CONFIG_KVM.
To remove the CONFIG_KVM ifdef, register it dynamically via new
kvmppc_host_cpu_type_available() callback function in is_available field
in CPU core TypeInfo.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/spapr_cpu_core.c | 10 +++++++---
 target/ppc/cpu_init.c   |  8 +++++---
 target/ppc/kvm-stub.c   |  5 +++++
 target/ppc/kvm.c        |  5 +++++
 target/ppc/kvm_ppc.h    |  2 ++
 5 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a9351991c..31fa962528 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -412,9 +412,13 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
     DEFINE_SPAPR_CPU_CORE_TYPE("power9_v2.2"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power10_v2.0"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power11_v2.0"),
-#ifdef CONFIG_KVM
-    DEFINE_SPAPR_CPU_CORE_TYPE("host"),
-#endif
+    {
+        .parent = TYPE_SPAPR_CPU_CORE,
+        .class_data = POWERPC_CPU_TYPE_NAME("host"),
+        .class_init = spapr_cpu_core_class_init,
+        .name = SPAPR_CPU_CORE_TYPE_NAME("host"),
+        .is_available = kvmppc_host_cpu_type_available,
+    },
 };
 
 DEFINE_TYPES(spapr_cpu_core_type_infos)
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903..be99322294 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7185,9 +7185,11 @@ static void ppc_cpu_list(void)
     g_slist_foreach(list, ppc_cpu_list_entry, NULL);
     g_slist_free(list);
 
-#ifdef CONFIG_KVM
-    qemu_printf("\n");
-    qemu_printf("  %s\n", "host");
+#ifndef CONFIG_USER_ONLY
+    if (kvmppc_host_cpu_type_available()) {
+        qemu_printf("\n");
+        qemu_printf("  %s\n", "host");
+    }
 #endif
 }
 
diff --git a/target/ppc/kvm-stub.c b/target/ppc/kvm-stub.c
index 1dd2549e54..4e99f96cc2 100644
--- a/target/ppc/kvm-stub.c
+++ b/target/ppc/kvm-stub.c
@@ -368,3 +368,8 @@ int kvmppc_svm_off(Error **errp)
 {
     g_assert_not_reached();
 }
+
+bool kvmppc_host_cpu_type_available(void)
+{
+    return false;
+}
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index 23f8e22a9f..de11a75578 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -2683,6 +2683,11 @@ uint32_t kvm_ppc_host_compat_pvr(void)
 }
 #endif /* TARGET_PPC64 */
 
+bool kvmppc_host_cpu_type_available(void)
+{
+    return true;
+}
+
 PowerPCCPUClass *kvm_ppc_get_host_cpu_class(void)
 {
     uint32_t host_pvr = mfpvr();
diff --git a/target/ppc/kvm_ppc.h b/target/ppc/kvm_ppc.h
index 5e2dbd0077..bf1a4ab629 100644
--- a/target/ppc/kvm_ppc.h
+++ b/target/ppc/kvm_ppc.h
@@ -80,6 +80,8 @@ int kvmppc_enable_hwrng(void);
 int kvmppc_put_books_sregs(PowerPCCPU *cpu);
 PowerPCCPUClass *kvm_ppc_get_host_cpu_class(void);
 
+bool kvmppc_host_cpu_type_available(void);
+
 uint32_t kvm_ppc_host_compat_pvr(void);
 void kvmppc_check_papr_resize_hpt(Error **errp);
 int kvmppc_resize_hpt_prepare(PowerPCCPU *cpu, target_ulong flags, int shift);
-- 
2.55.0


