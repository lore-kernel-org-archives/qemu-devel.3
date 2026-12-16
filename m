Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC90606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FWTTHiN7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxB5-0001ji-FQ; Wed, 16 Dec 2026 17:08:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxB3-0001hB-T4; Wed, 16 Dec 2026 17:08:49 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdxB2-0002UH-4p; Wed, 16 Dec 2026 17:08:49 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUFJA549072; Wed, 16 Dec 2026 22:08:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=y+evkn/2+UK2+AjwB
 Veujy7DgiuHNEZxBWBgWyQDpZw=; b=FWTTHiN74/Yr3vtZQ5XA76k8lQdL8ri0z
 M91gBzf876BBqnKwff8lWDCg9PsKjqIePfG+ssppSQAdcu2netiuAy/ObKvMlDyt
 v7rCCbzYiMIb57oHclD2vYzVMMPX+0cx6oyEn0QwFljR1+dLq1Zc4PNymd7De42u
 NdEhaydmCCp23ZYMLGszkRG8LCYnF6KtxCNkoNcaD9Y6ESx2rB+kZm58YoRpF2rq
 pi154RKmXGLNnHngDsJcM3oE8TR8GfbiUytza4Et6ukhT/KlVcS9wPw6D1Rj0TMT
 5WFB/TeisBJu5R9eKpniAR9igsXfkYOsaONmx+SD6zJrpsB4kD5BA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmqchg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8P6W1504606; Wed, 16 Dec 2026 22:08:42 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h89um-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:08:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM8fOY59900262
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:08:41 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0405E5805A;
 Wed, 16 Dec 2026 22:08:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F00E58056;
 Wed, 16 Dec 2026 22:08:25 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:08:24 +0000 (GMT)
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
Subject: [RFC PATCH 20/20] target/ppc: Drop target_ulong from the vmstate
 unused-field
Date: Thu, 17 Dec 2026 03:31:06 +0530
Message-ID: <20261216220106.1475167-21-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b230beb cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=SdC2vBNBQt3qShdCGKMA:9
X-Proofpoint-ORIG-GUID: soMKh4yqVXWfz0frnmUHvp9pc_bvajCm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX0PQso2wjcB4Q
 vQeHNDIsKdouKoj4lxqiF/VXbeSAd2untdqm+hI7Ts0w1w+e/tNtKzDKOL3T3JBO7yFE+SmTGUd
 tWiOU9qu0BJiY2u0RDx/RwjR98IrTXI=
X-Proofpoint-GUID: rvJEW0oSwPfWB5PYkNvxVOWHe7IfZC2P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX/CTjptz/hZ7b
 YakSDchj6sGoTbwUsYzIGMRz7EvjrNKgdl/gS2uQJkBHGoZX1M+2WBl1cL2YIQtokB05wLT9dDB
 uxcLgVyKihQU64YebZj7Tz50rpBGvmcpYoPBgG6Bw9+QU+02YNptj6Q38Z1d6+9RSezog+3BbeK
 prCULvAiYHSzHTU1V9IVX4DCuqjNXjAW7mHhf8j0Ckvg/eepijrRB/IFL3aIeB21+LGqVljx/mx
 JRIiCH9+kLTlXGigsKDue7RoEKra7OJanQQFvPNtCsDdFzSW5cEXLUeJCpU9WrXGM0OrLAPu+nl
 VdyzZWkiC1yWdxl2Z9wA9Hx17RjNLbfXUOlWV55yxrXhAUICQvKAcMF3sM9PBbl82d+U/voPhYH
 7a2auF1F8/i/uvFGVuGfEMipSVJprMOZuKvY1VuMwuxvDtJrd9H+lTDOMyl2uUsyJjlHVkUmsu9
 cg/11ZEwnIoG9PreQig==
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

Replace the VMSTATE_UNUSED(sizeof(target_ulong)) with pair
VMSTATE_UNUSED_TEST(tl_is_64, 8), VMSTATE_UNUSED_TEST(tl_is_32, 4)
to remove the target_ulong usage by adding the tl_is_64() and tl_is_32()
helper functions, so that only one of the entry is active at a time.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/machine.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 18ebfd1809..4cbbe91036 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -63,6 +63,16 @@ static const VMStateInfo vmstate_info_tl = {
 #define VMSTATE_TL_ARRAY(_f, _s, _n)                              \
     VMSTATE_ARRAY(_f, _s, _n, 0, vmstate_info_tl, uint64_t)
 
+static bool tl_is_64(void *opaque, int version_id)
+{
+    return target_long_bits() == 64;
+}
+
+static bool tl_is_32(void *opaque, int version_id)
+{
+    return target_long_bits() == 32;
+}
+
 static int get_avr(QEMUFile *f, void *pv, size_t size,
                    const VMStateField *field)
 {
@@ -778,7 +788,9 @@ const VMStateDescription vmstate_ppc_cpu = {
     .pre_save = cpu_pre_save,
     .post_load = cpu_post_load,
     .fields = (const VMStateField[]) {
-        VMSTATE_UNUSED(sizeof(target_ulong)), /* was _EQUAL(env.spr[SPR_PVR]) */
+        /* was _EQUAL(env.spr[SPR_PVR]) */
+        VMSTATE_UNUSED_TEST(tl_is_64, 8),
+        VMSTATE_UNUSED_TEST(tl_is_32, 4),
 
         /* User mode architected state */
         VMSTATE_TL_ARRAY(env.gpr, PowerPCCPU, 32),
@@ -792,7 +804,9 @@ const VMStateDescription vmstate_ppc_cpu = {
         VMSTATE_TL_ARRAY(env.spr, PowerPCCPU, 1024),
         VMSTATE_UINT64(env.spe_acc, PowerPCCPU),
 
-        VMSTATE_UNUSED(sizeof(target_ulong)), /* was env.reserve_addr */
+        /* was env.reserve_addr */
+        VMSTATE_UNUSED_TEST(tl_is_64, 8),
+        VMSTATE_UNUSED_TEST(tl_is_32, 4),
 
         /* Supervisor mode architected state */
         VMSTATE_TL(env.msr, PowerPCCPU),
-- 
2.55.0


