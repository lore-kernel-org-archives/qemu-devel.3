Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3D8606A6BD
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MiWlOd8v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyws-00065x-QJ; Mon, 30 Nov 2026 05:49:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywo-00065A-Md; Mon, 30 Nov 2026 05:49:26 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywl-0007jM-2n; Mon, 30 Nov 2026 05:49:25 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9Ychx2931965; Mon, 30 Nov 2026 10:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=DuHp2v/otVEdYdhoF
 h4LsmKjWlWOxZjOsWihEAF0VTU=; b=MiWlOd8vyqrTGqrGBKbT/pf1i2IEakJLt
 Br8nlX12A1cm7ZNq7pQril90Di0+bl/r+YvFqO3O27PNIuUU3IIJsp0QghME3bYg
 IZE+ttLSJi9+cEDS2VXujJa2dZbnbPGvXNsS53ZjtzYQrk0FrPJHI7AGAZjmThgk
 91EK+dptxhMfqlQgszlBBKilK6n4BZAWeb5Hz5F2jxQEbWq0Pl8zpr89hZDe8w0q
 N1b8NZOCDxBI9WYCTPatjI5wO/Pw/kgFqZWAV7mr/rOeGKDOUS9G51OMKmQu/b4E
 c6JCsjXAYILfYkwUjXM3RFln1vk3wNYMTXTDo8eRGT6nay8Z6pqDw==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3qdeb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:20 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YK70907018; Mon, 30 Nov 2026 10:49:19 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgmg9b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:19 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUAnIom32375306
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 10:49:18 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7CEA458050;
 Mon, 30 Nov 2026 10:49:18 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 202AB58045;
 Mon, 30 Nov 2026 10:49:15 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 10:49:14 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v2 2/3] spapr: nested: Fix the return codes for H_GUEST_{GET,
 SET}_STATE and H_GUEST_RUN_VCPU
Date: Mon, 30 Nov 2026 16:18:49 +0530
Message-ID: <20261130104850.190510-3-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130104850.190510-1-uverma@linux.ibm.com>
References: <20261130104850.190510-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX4xa+/xi2Fd0h
 1wnMm6kMzzNk/RsNPOr4dgXBgfxPcHS1YFYoq/iBceWVHC+crGiy02dzXnvfikJoMOgTKTnqYpM
 STM7ZXvNSuieDdBTGXW3XSlAa375GUY=
X-Proofpoint-ORIG-GUID: bCMWn6kWU8emR9kZXUbBz4HUcqdP2XbI
X-Proofpoint-GUID: 3Ipr3p_gkQPWye3oAxSLS87LYgBA_S2Y
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0d54b0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8
 a=9Oy9oypOIq1JCmMCLB8A:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+Gv+UaNtesuV
 m62yHUPKpygQEXzg9Peq4oTGnITH/4BrW68NlHNb8vQJjHGV08GQLkYI3A3wyRLD6Zu3FkWUW19
 wzl7xZtuN/XO1KZHFg2JOzGrJUzFHcgnbTglLrznHIGGC2Gi7LhaJE70P6trAPW2Rr+MgKy7l8g
 9FdXYfvXCV/7cgnRG1BRjuItV73ThnUgOpwydt21sV1TKq9VZVsF6Luwye4UkYv/dT2ZHuAPcs7
 AWi7TT71OUIpTMdoA5Dil5jmvUSbncyz0tsXEXKsOfp3wncNK2j/L6HLTG+Zd3BWy8LVWCwp8xp
 haEMiiuvNdBEV2pzF5CG0+k65Wc7cEZA4G4Jmfn+N7Mj9QJN/O6HnFSNFxYcdKJaM3xmc8UDNPN
 PDDtkpyUutRK0a0SqJYN5WxShgf16c//FL/Tr2/ZOZK6UNVUlesggffusVCQuMfiQ8vb1t2nplc
 uv/wNc8YuZqiM80eV+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of returning H_P3 for any kind of error in
H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
code.
Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)

Cc: qemu-stable@nongnu.org
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/spapr_nested.c         | 64 ++++++++++++++++++++++++++---------
 include/hw/ppc/spapr.h        |  4 +++
 include/hw/ppc/spapr_nested.h |  1 +
 3 files changed, 53 insertions(+), 16 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 35b5ae9785..b636da8dd0 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1112,17 +1112,23 @@ static void log_element(struct guest_state_element *element,
                   be64_to_cpu(*(uint64_t *)element->value));
 }
 
-static bool guest_state_request_check(struct guest_state_request *gsr)
+static target_ulong guest_state_request_check(struct guest_state_request *gsr)
 {
     int64_t num_elements, len = gsr->len;
     struct guest_state_buffer *gsb = gsr->gsb;
     struct guest_state_element *element;
     struct guest_state_element_type *type;
     uint16_t id, size;
+    target_ulong rc;
 
     /* gsb->num_elements = 0 == 32 bits long */
     if (len < (int64_t)sizeof(gsb->num_elements)) {
-        return false;
+        if (gsr->hcall == H_GUEST_RUN_VCPU) {
+            rc = H_INPUT_BUFFER_TOO_SMALL;
+        } else {
+            rc = H_P5;
+        }
+        return rc;
     }
 
     num_elements = be32_to_cpu(gsb->num_elements);
@@ -1133,7 +1139,12 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     while (num_elements) {
 
         if (len < (int64_t)offsetof(struct guest_state_element, value)) {
-            return false;
+            if (gsr->hcall == H_GUEST_RUN_VCPU) {
+                rc = H_INPUT_BUFFER_TOO_SMALL;
+            } else {
+                rc = H_P5;
+            }
+            return rc;
         }
         id = be16_to_cpu(element->id);
         size = be16_to_cpu(element->size);
@@ -1144,14 +1155,19 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
         /* buffer size too small */
         if (len < (int64_t)(offsetof(struct guest_state_element, value) +
                             size)) {
-            return false;
+            if (gsr->hcall == H_GUEST_RUN_VCPU) {
+                rc = H_INPUT_BUFFER_TOO_SMALL;
+            } else {
+                rc = H_P5;
+            }
+            return rc;
         }
 
         type = guest_state_element_type_find(id);
         if (!type) {
             qemu_log_mask(LOG_GUEST_ERROR, "Element ID %04x unknown\n", id);
             log_element(element, gsr);
-            return false;
+            return H_INVALID_ELEMENT_ID;
         }
 
         if (id == GSB_HV_VCPU_IGNORED_ID) {
@@ -1162,14 +1178,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             qemu_log_mask(LOG_GUEST_ERROR, "Size mismatch. Element ID:%04x."
                           "Size Exp:%i Got:%i\n", id, type->size, size);
             log_element(element, gsr);
-            return false;
+            return H_INVALID_ELEMENT_SIZE;
         }
 
         if ((type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_READ_ONLY) &&
             (gsr->flags & GUEST_STATE_REQUEST_SET)) {
             qemu_log_mask(LOG_GUEST_ERROR, "Trying to set a read-only Element "
                           "ID:%04x.\n", id);
-            return false;
+            return H_INVALID_ELEMENT_ID;
         }
 
         if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_HOST_WIDE) {
@@ -1177,14 +1193,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             if (!(gsr->flags & GUEST_STATE_REQUEST_HOST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a host wide "
                               "Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         } else  if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_GUEST_WIDE) {
             /* guest wide element type */
             if (!(gsr->flags & GUEST_STATE_REQUEST_GUEST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a guest wide "
                               "Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         } else {
             /* thread wide element type */
@@ -1192,14 +1208,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
                               GUEST_STATE_REQUEST_HOST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a thread wide"
                             " Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         }
 next_element:
         element = guest_state_element_next(element, &len, &num_elements);
 
     }
-    return true;
+    return H_SUCCESS;
 }
 
 static bool is_gsr_invalid(struct guest_state_request *gsr,
@@ -1470,11 +1486,13 @@ static target_ulong getset_state(SpaprMachineState *spapr,
     struct guest_state_element *element;
     struct guest_state_element_type *type;
     int64_t lenleft, num_elements;
+    target_ulong rc;
 
     lenleft = gsr->len;
 
-    if (!guest_state_request_check(gsr)) {
-        return H_P3;
+    rc = guest_state_request_check(gsr);
+    if (rc != H_SUCCESS) {
+        return rc;
     }
 
     num_elements = be32_to_cpu(gsr->gsb->num_elements);
@@ -1526,12 +1544,20 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
     gsr->gsb = address_space_map(CPU(cpu)->as, gsr->buf, (uint64_t *)&len,
                                  is_write, MEMTXATTRS_UNSPECIFIED);
     if (!gsr->gsb) {
-        rc = H_P3;
+        if (gsr->hcall == H_GUEST_RUN_VCPU) {
+            rc = H_INPUT_BUFFER_NOT_DEFINED;
+        } else {
+            rc = H_P4;
+        }
         goto out1;
     }
 
     if (len != gsr->len) {
-        rc = H_P3;
+        if (gsr->hcall == H_GUEST_RUN_VCPU) {
+            rc = H_INPUT_BUFFER_TOO_SMALL;
+        } else {
+            rc = H_P5;
+        }
         goto out1;
     }
 
@@ -1556,7 +1582,9 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     SpaprMachineStateNestedGuest *guest = NULL;
 
     gsr.buf = buf;
-    assert(buflen <= GSB_MAX_BUF_SIZE);
+    if (buflen > GSB_MAX_BUF_SIZE) {
+        return H_P5;
+    }
     gsr.len = buflen;
     gsr.flags = 0;
 
@@ -1567,11 +1595,13 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     }
 
     if (set) {
+        gsr.hcall = H_GUEST_SET_STATE;
         if (flags & ~H_GUEST_SET_STATE_FLAGS_MASK) {
             return H_PARAMETER;
         }
         gsr.flags |= GUEST_STATE_REQUEST_SET;
     } else {
+        gsr.hcall = H_GUEST_GET_STATE;
         /*
          * No reserved fields to be set in flags nor both
          * GUEST/HOST wide bits
@@ -1742,6 +1772,7 @@ static void exit_process_output_buffer(SpaprMachineState *spapr,
     gsr.gsb = gsb;
     gsr.len = VCPU_OUT_BUF_MIN_SZ;
     gsr.flags = 0; /* get + never guest wide */
+    gsr.hcall = H_GUEST_RUN_VCPU;
     getset_state(spapr, guest, vcpuid, &gsr);
 
     address_space_unmap(CPU(cpu)->as, gsb, len, true, len);
@@ -1882,6 +1913,7 @@ static target_ulong h_guest_run_vcpu(PowerPCCPU *cpu,
     gsr.buf = vcpu->runbufin.addr;
     gsr.len = vcpu->runbufin.size;
     gsr.flags = GUEST_STATE_REQUEST_SET; /* Thread wide + writing */
+    gsr.hcall = H_GUEST_RUN_VCPU;
     rc = map_and_getset_state(cpu, spapr,  guest, vcpuid, &gsr);
     if (rc == H_SUCCESS) {
         nested_papr_run_vcpu(cpu, lpid, vcpu);
diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 98a9099b8a..f35716311a 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -359,7 +359,11 @@ struct SpaprMachineState {
 #define H_OVERLAP         -68
 #define H_STATE           -75
 #define H_IN_USE          -77
+#define H_INVALID_ELEMENT_ID               -79
+#define H_INVALID_ELEMENT_SIZE             -80
 #define H_INVALID_ELEMENT_VALUE            -81
+#define H_INPUT_BUFFER_NOT_DEFINED         -82
+#define H_INPUT_BUFFER_TOO_SMALL           -83
 #define H_UNSUPPORTED_FLAG -256
 #define H_MULTI_THREADS_ACTIVE -9005
 
diff --git a/include/hw/ppc/spapr_nested.h b/include/hw/ppc/spapr_nested.h
index f7be0d5a95..91edaf5c92 100644
--- a/include/hw/ppc/spapr_nested.h
+++ b/include/hw/ppc/spapr_nested.h
@@ -400,6 +400,7 @@ struct guest_state_request {
     int64_t buf;
     int64_t len;
     uint16_t flags;
+    uint64_t hcall;
 };
 
 /*
-- 
2.55.0


