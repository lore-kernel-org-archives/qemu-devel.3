Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358EC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N8NE58ze
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxAZ-0007hn-Vi; Wed, 16 Dec 2026 17:08:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAS-0007Qk-Ql; Wed, 16 Dec 2026 17:08:16 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxAP-0001GZ-Vj; Wed, 16 Dec 2026 17:08:11 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUQMC549272; Wed, 16 Dec 2026 22:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=O0FcND/DGaiLdJ7Ri
 szmudPkHhlyGARyJJs4HyNF0xc=; b=N8NE58zeGjWRjFqyrfqKtiShJMo7vULM/
 zkHpXkgSTxkR9BIY88LROZ9EBx6XeV5kQo7ksqspJiE1w5vvjPpHCeSdnXc2v/mh
 yb/OgPSMfSTBCcDUO6hLqsVZw3fe4C0kSzv3Q0YitwJJernaUtEC7SJcjEiwC8t4
 B8zGvS2sBAS5bgo0xgc//pyHlZQtu/QUCGhI2ccBLxttRvGQJx+5q26lC1QNrQwU
 xAHOHqf/GjQsgdi5vlKfbvlM9jR4j+kEkdVkCPWtAWy4Ge8JeV9GDH+vs2bgpviv
 O76FvP7gim3GPL9hodsN+uINFdS1YALO+M6QinLPIZNTHjqGXVFww==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmqcft-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:02 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8P71400097; Wed, 16 Dec 2026 22:08:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725xnqm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM7xwE13894362
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:08:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6BB175803F;
 Wed, 16 Dec 2026 22:07:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9551158056;
 Wed, 16 Dec 2026 22:07:48 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:07:48 +0000 (GMT)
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
Subject: [RFC PATCH 18/20] target/ppc: Change size of bhrb fields to uint64_t
Date: Thu, 17 Dec 2026 03:31:04 +0530
Message-ID: <20261216220106.1475167-19-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b230bc2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=kXIx8uGYoNxqfrAkByYA:9
X-Proofpoint-ORIG-GUID: o_v2Cof3K5ZPNJCvyzhhLjK4mNXaDbiU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX/hxT+Mp2aJ5w
 mBWlQC/cyAuRlFT4TQnCssPA5ZZyzzBMGOgrnHa99BgM3TKuwuhrU8/M7jNI7N8yRJ9RMFk3UKW
 vcZAKuVEp4wykMAXYuTTSQbk50CPdt4=
X-Proofpoint-GUID: PT7QgF71_E5RslIyt81FaHxnYjyhwezx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX6KyKD+Fx7dw4
 zo4rc3D5PPE7HzssVVtpLLpecPmDZ9ziE3ZLjzyF1KvghuyDsBpJcDzxOgiDTOvdNOEqtFxI25B
 bFMyg/YqB5QUWgWKzZ8UESw71QSAVKae+zcZMzLkAPPze/NqrqoNygvv6TJJ/kl/G5Qiez5En4T
 HxrexVeUeTRtPTbDy9L3L5UWgXBTK2hdLnD29VWuL+DLPOJdelVAxey0w6wFruJ3mSwCmPjI3g2
 2a1US4nhBQ7vDQxM4FS3M7Yksjl0k0OaQOV7LnT2jeRiwVEwBkBoNlsAM5plbGUdL5Yo5aSqd8V
 HN4En0gKCSmCrkG3PJ791LtQfGxNN8fNGlptL+87akZ34fSJizs2ZLKpHvrOzsEXvQCUy6yO6P0
 VA1K3qsKJCvjfIGPfvWXzLaq2m7b1oGdS+RLut2oWsUWKlFRndHbyGGBqZHJ8n6hh9bFT+oylEO
 dN6xOqLVb4EYUn98m/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160087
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

Change bhrb_num_entries, bhrb_filter, bhrb_offset and bhrb_offset_mask
from target_ulong to uint64_t so that the same code serves both
qemu-system-ppc and qemu-system-ppc64 (single binary work).

Convert the VMSTATE_UINTTL to VMSTATE_TL to keep the migration format
same for both 32 and 64 bit ppc guests.

Also, use the PPC_TL_OFFSET to fix conversion on big endian hosts.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h       | 8 ++++----
 target/ppc/machine.c   | 2 +-
 target/ppc/translate.c | 8 ++++----
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 5eeb31f649..2723c642e2 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1362,11 +1362,11 @@ struct CPUArchState {
     int icache_line_size;
 
     /* Branch History Rolling Buffer (BHRB) resources */
-    target_ulong bhrb_num_entries;
+    uint64_t bhrb_num_entries;
     intptr_t     bhrb_base;
-    target_ulong bhrb_filter;
-    target_ulong bhrb_offset;
-    target_ulong bhrb_offset_mask;
+    uint64_t bhrb_filter;
+    uint64_t bhrb_offset;
+    uint64_t bhrb_offset_mask;
     uint64_t bhrb[BHRB_MAX_NUM_ENTRIES];
 
     /* These resources are used during exception processing */
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 715f1a7287..eaf91650e5 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -764,7 +764,7 @@ static const VMStateDescription vmstate_bhrb = {
     .minimum_version_id = 1,
     .needed = bhrb_needed,
     .fields = (VMStateField[]) {
-        VMSTATE_UINTTL(env.bhrb_offset, PowerPCCPU),
+        VMSTATE_TL(env.bhrb_offset, PowerPCCPU),
         VMSTATE_UINT64_ARRAY(env.bhrb, PowerPCCPU, BHRB_MAX_NUM_ENTRIES),
         VMSTATE_END_OF_LIST()
     }
diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index 307931771c..cfce1ad5d9 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -2541,7 +2541,7 @@ static inline void gen_update_branch_history(DisasContext *ctx,
     no_update = gen_new_label();
 
     /* check for bhrb filtering */
-    tcg_gen_ld_tl(tmp, tcg_env, offsetof(CPUPPCState, bhrb_filter));
+    tcg_gen_ld_tl(tmp, tcg_env, PPC_TL_OFFSET(bhrb_filter));
     tcg_gen_andi_tl(tmp, tmp, inst_type);
     tcg_gen_brcondi_tl(TCG_COND_EQ, tmp, 0, no_update);
 
@@ -2553,10 +2553,10 @@ static inline void gen_update_branch_history(DisasContext *ctx,
     tcg_gen_ld_ptr(base, tcg_env, offsetof(CPUPPCState, bhrb_base));
 
     /* load current bhrb_offset */
-    tcg_gen_ld_tl(offset, tcg_env, offsetof(CPUPPCState, bhrb_offset));
+    tcg_gen_ld_tl(offset, tcg_env, PPC_TL_OFFSET(bhrb_offset));
 
     /* load a BHRB offset mask */
-    tcg_gen_ld_tl(mask, tcg_env, offsetof(CPUPPCState, bhrb_offset_mask));
+    tcg_gen_ld_tl(mask, tcg_env, PPC_TL_OFFSET(bhrb_offset_mask));
 
     offset = gen_write_bhrb(base, offset, mask, tcg_constant_i64(nip));
 
@@ -2570,7 +2570,7 @@ static inline void gen_update_branch_history(DisasContext *ctx,
     }
 
     /* save updated bhrb_offset for next time */
-    tcg_gen_st_tl(offset, tcg_env, offsetof(CPUPPCState, bhrb_offset));
+    tcg_gen_st_tl(offset, tcg_env, PPC_TL_OFFSET(bhrb_offset));
 
     gen_set_label(no_update);
 #endif
-- 
2.55.0


