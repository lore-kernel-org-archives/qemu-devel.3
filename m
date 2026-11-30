Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7425606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pz23y13Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXywm-00064Q-II; Mon, 30 Nov 2026 05:49:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywi-00063y-Qv; Mon, 30 Nov 2026 05:49:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywh-0007j3-3t; Mon, 30 Nov 2026 05:49:20 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9Yv1x2756225; Mon, 30 Nov 2026 10:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=sV5v21nZ2Tfz0E9R/
 CLqS8mKa359IfLRT9O4fBr9yPE=; b=pz23y13QSicsGtCmj4qTp0nxQfS+yhHOB
 c7/Vte3mL6zdaK5/eVQ4B4NnTDsO8NvTlBWu4F/6zAZF4Lmizuqu1loCXdtto5NI
 bZF5II4JEl5dP7Ts9W07GtvgeyGSyB6WmKrRMpkeiB5WI0sg5Vh2wgald8UND7Kv
 P606tYJBe9FJ3tNDErqEs0/mD+JDYk9uM151ZGXt7nH2aQAUh65xcx4ag/OQIHQN
 liL74pFm9L0WUGjEUtASKwg3HNERScnTKO809QVl+x2A/hEXTUI/vR2Y4EIWQaUe
 dTWBJdc7u5XT75FJx0ljFjWB5SCZAoeQ0/z4CCwCx3mIAbisUKKlA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7a83-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:16 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YGm54042837; Mon, 30 Nov 2026 10:49:15 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxvadn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:15 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUAnENn41025948
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 10:49:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6597C58054;
 Mon, 30 Nov 2026 10:49:14 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DE81758045;
 Mon, 30 Nov 2026 10:49:10 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 10:49:10 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v2 1/3] spapr: nested: Check guest state buffer len in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 30 Nov 2026 16:18:48 +0530
Message-ID: <20261130104850.190510-2-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130104850.190510-1-uverma@linux.ibm.com>
References: <20261130104850.190510-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyEZ2ZUijShcD
 TOPeVF3R74kCehSiQ/jFfBveMuKJnbBcE8jGA5LMsQavUiB0xM0IoMstjpQ+HbUroKzNzxxe5XW
 ztNoRH4e5ftE2DbifZeIrwoIDrDgsIs=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d54ad cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8
 a=-LYENCFUeqozpo0CPEYA:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwUXUHMAA0QD5
 pB7YJsfguSmGrqp2rIAZWoDWvxZwuxkpur3JbdIvBOSMc8kv9TEu61/+hsoHfkzwdlVOCBSluTE
 /sR42AudLTDhK2eNEDi8xpCeNqiHQ277TWbfIvahBklXWuJtDLP5LDgNJEe/py2ez2LNVh8Oh4W
 AblORw3cDvJojY/EFhgYkGyA1G7Kkn93pxv01wu4p54oy4qo3uheD3PvnBUKu4v/eeaIpbDWecX
 Ymgct3NHFzuLsMupiiG+G/68+1kZLs1sXNcF/oam2pDLyA+KN7ysjir33OkQ0Q+SePtej57tRIB
 LFfotlMqFa7U7g5dj0LefzQckxrIoxedr8d//2danHmSA+u5BfyI7SWyAYAxo+Qhqt4bYTM6MPZ
 CtRlvwny8crtd4GS31iSS2aJ5N/Jd/Hk/UvmHWZ7SmPaIIhiT/7sq5wa/nYylh9bv/Q6gefVGDt
 hod3rNfu8F2nTv3k6fA==
X-Proofpoint-GUID: tYjHqgUSOm8r8XuEuumN6trgNd7q0u2p
X-Proofpoint-ORIG-GUID: FvKaRxw3_kavyaUzQK9zyv3gtwG_RXfz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add validations to check for guest state buffer length before accessing
the element header (id, size) and value fields to avoid out of bound
memory reads. Also, do the similar fix in log_element() function.

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741
Cc: qemu-stable@nongnu.org
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 10cf634da1..35b5ae9785 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1104,7 +1104,11 @@ static void log_element(struct guest_state_element *element,
     qemu_log_mask(LOG_GUEST_ERROR, "h_guest_%s_state id:0x%04x size:0x%04x",
                   gsr->flags & GUEST_STATE_REQUEST_SET ? "set" : "get",
                   be16_to_cpu(element->id), be16_to_cpu(element->size));
-    qemu_log_mask(LOG_GUEST_ERROR, "buf:0x%016"PRIx64" ...\n",
+    if (be16_to_cpu(element->size) < 8) {
+        qemu_log_mask(LOG_GUEST_ERROR, "\n");
+        return;
+    }
+    qemu_log_mask(LOG_GUEST_ERROR, " buf:0x%016"PRIx64" ...\n",
                   be64_to_cpu(*(uint64_t *)element->value));
 }
 
@@ -1117,7 +1121,9 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     uint16_t id, size;
 
     /* gsb->num_elements = 0 == 32 bits long */
-    assert(len >= 4);
+    if (len < (int64_t)sizeof(gsb->num_elements)) {
+        return false;
+    }
 
     num_elements = be32_to_cpu(gsb->num_elements);
     element = gsb->elements;
@@ -1126,6 +1132,9 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     /* Walk the buffer to validate the length */
     while (num_elements) {
 
+        if (len < (int64_t)offsetof(struct guest_state_element, value)) {
+            return false;
+        }
         id = be16_to_cpu(element->id);
         size = be16_to_cpu(element->size);
 
@@ -1133,7 +1142,8 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             log_element(element, gsr);
         }
         /* buffer size too small */
-        if (len < 0) {
+        if (len < (int64_t)(offsetof(struct guest_state_element, value) +
+                            size)) {
             return false;
         }
 
-- 
2.55.0


