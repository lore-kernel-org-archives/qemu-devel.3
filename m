Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08132606A690
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B9h8ptuR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx7U-0003Cs-FD; Wed, 16 Dec 2026 17:05:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7O-00039B-Kk; Wed, 16 Dec 2026 17:05:03 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7N-0008Ra-5w; Wed, 16 Dec 2026 17:05:02 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUHvi486640; Wed, 16 Dec 2026 22:04:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=uRtq0MRLDjnKV20WL
 u7jVLYfzFnth3Gdci1vzJbuNj8=; b=B9h8ptuRpU3rPrzsWt72WwTB6LvPqzoLn
 SGuY4s1MwfYKFnQlCGcVEpNQ9oQxgpJ6e1BrYkBf8PwkEloGkSrKmKx8xDtUbNpT
 0t6CpfC89j62tqXQ0PQTJeRbp6S8mvR35vlo3+2lJeMLnAJwvD9dzkdoBQDfEqCy
 /70gFkZT/yzoynly6xAxx7d3JbXmc7nmfBWYykHayAqWDQP/wVUi5cPvCou3Pgp+
 2bJ+bBU9400+TVmHC6OiNLesM0yWziwd0Uq8gZhCEg7YKNSH4ooCASqp5qYhAibo
 XveNbREZqmrlM+rApGA8ODg51rmisBg/aI7qlqPEuk/dTIbJy7scw==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbqbxj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:04:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8QvA1504620; Wed, 16 Dec 2026 22:04:55 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h89a8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:04:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM4srG18743996
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:04:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 037CB5803F;
 Wed, 16 Dec 2026 22:04:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4D34658056;
 Wed, 16 Dec 2026 22:04:45 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:04:44 +0000 (GMT)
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
Subject: [RFC PATCH 03/20] target/ppc/cpu: pick PPC_ELF_MACHINE at run time
Date: Thu, 17 Dec 2026 03:30:49 +0530
Message-ID: <20261216220106.1475167-4-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: q2cIiaHpHCOSKdxLaoxeZqecNYawmq40
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b230b08 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=RwJ7DF94ftMDX_a1_CgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX162O8ZoKFGW2
 zPDZR8AiAM0ZozsTKTyGhyjn22TP4wxey1jageI0DB0AOBTvINu5PI1w/i7J5DuMZCLXynzhDO8
 3bRYnXSV2aPTNbfE9ARzyGzpENbm11CwPQxOJwMGZjNlCz1vK+oovfP1FKjJr0C6GwTvR4j+w20
 k/r7Cp22VlIwx5abEI1nCkmr1pkVhKW8TVZfgU/WvKHSduL6/L/8dpzmvwzycoDj7NPvN16Grnx
 yP8cMbc7hy8iJukbRSNqrjj9M5qjKlHPCbYw8vNi5cZKmoLfyUgphjO9iu2YWgVjphz6ETw1I0w
 XTlzI+JSNeZkDkYMWWdV9DdaI/WxdRdvVS/tkTcK65qFPGPkFAOAGU24eLvoh4QD3t8cOh7dQW5
 DfVz83qsMomlN/mylPArMXZ0SAH+x2tyiDCQM1JjmfHqe9uOtIrV5OlpPDtjXynzmC1W2j6E3qj
 8AxCzP4mAdDa756hZHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXynICdBsZmKH4
 6xfKMtHKOJJvDwYE3z++2usT35aQqFfJ2UYqOzxM4ABUGomE8RGKbq7arun1ApxkigOqt/ZJhuy
 yMfDo8dUQON30sVcIAM79F7tcDkgwwA=
X-Proofpoint-GUID: eV7EMn-Z-F_7xWv8Q2tb0VlEQ82HhkK3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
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

Replace the conditional compilation TARGET_PPC64 with the target_ppc64()
function for selecting the PPC_ELF_MACHINE (used for loading ELF images)
for 32 and 64 bit ppc targets.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 74695d1c66..eeac146fbc 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -20,6 +20,7 @@
 #ifndef PPC_CPU_H
 #define PPC_CPU_H
 
+#include "qemu/target-info.h"
 #include "qemu/int128.h"
 #include "qemu/cpu-float.h"
 #include "exec/cpu-common.h"
@@ -34,11 +35,7 @@
 #define TARGET_PAGE_BITS_64K 16
 #define TARGET_PAGE_BITS_16M 24
 
-#if defined(TARGET_PPC64)
-#define PPC_ELF_MACHINE     EM_PPC64
-#else
-#define PPC_ELF_MACHINE     EM_PPC
-#endif
+#define PPC_ELF_MACHINE     (target_ppc64() ? EM_PPC64 : EM_PPC)
 
 #define PPC_BIT_NR(bit)         (63 - (bit))
 #define PPC_BIT(bit)            (0x8000000000000000ULL >> (bit))
-- 
2.55.0


