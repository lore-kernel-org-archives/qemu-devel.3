Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C89606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h95GH91u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsQ-0005HA-Dy; Thu, 03 Dec 2026 17:02:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEs8-0005Cc-F1
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:54 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Om-S5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:47 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Hr73345918; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=llLPqYypdNQ
 rxmfTuDJRh+3Ms+6Of0Kj4JB5xiMrzNI=; b=h95GH91uc4m5KDngXFYArkL/pYr
 uUdNdYPPU+ijbHa5IgPiy27zBiBb0DPe8z9Z/tH4TR8yzm96mahm0ZxIvcn4dr+g
 HGofudK4czL6jFjuxLjpN2DMsIDz3jkxgVad8Yi757ie2OVzpmNARXHRKmcJb4p4
 0Pq/sB7a46QiRWAOJi9YL4/HxbTYA0NfHARBPhw0rRvgTNUYY/XRWUWWrTOJnW5e
 mgot5T2Tt54bK37+hgjfkWlipjKat5qdGitueedWT+jOm54WxPXqGxi/EHf5bPB9
 O8+oQb3ysAnzzx4bSdj2VaZq4fXEN7t+e9z/jjJDev8ytzqnl594PK/CzUw==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2085u7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NHt4029321
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id E175524D9B; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 11/13] hw/cxl: For features check size that would be
 returned not what is requested.
Date: Thu,  3 Dec 2026 14:01:21 -0800
Message-ID: <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=Jxd01IAsoKwg05NN:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KzEJVWhw5SPygDU4PtMA:9
X-Proofpoint-ORIG-GUID: vX46lItoOXjX1AA2jR4Nkqw6dCakNT7e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyatc82+GETF7
 z14U4YIBPDGp1QyiAgb6qpf3U1BkHJj7j5sUTa2McAtcY+50hkSFMldsEiYvzO8XzHKFDDdnOTP
 XRPHONEkigVQPYB4E6Lkm2Y4HVYDbfg=
X-Proofpoint-GUID: vX46lItoOXjX1AA2jR4Nkqw6dCakNT7e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX/ovmot009kDM
 hxrWKZUp527sAD994GzohyvFULk2WTL3AUHKzhvvzQ2WSF/sBD0Nat/ScyQZyoBQO7M5gsfIxnX
 KdG1QahBruvRHxM8B8F/0isRt0YbVN2Ba+ly9W5U7Q7v1EdBgI39FQWy3WMRbIL+kTD9w7Mxkgq
 vY2Ys02TFo6RcqcnsnxJ2A/TmhJE9qD93VvMpBLVxBf+doF1YRKzAHQkYfW0UmZ+wd35sBuQk7M
 UzrlT+BKCzrlLxUxsqZZvQumHC7bbF45dXYKuQWa9SJbpaZKui/XfRNcgNDLQf6/yIXlexV+KIV
 FzZyc2rdNahITY9vNRe+c6UGlWDs5Q2nRyeNBxmMeDGU8BZB2nj3ZA9XqTBJ0ZZBsShMveFtxM6
 P5e+8BpzjLssVwPL90/5OHqnlTcFmWLRR9MzLgzpplgY2NPPJcT63q0d5pBykxZ+PGDbejn9N2g
 vSZq2ULtyRukG3KQ5qQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jcameron@qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Subtle spec point that it is acceptable to issue a request that could not
be satisfied within the response size, as long as the actual smaller amount
of data to satisfy the request is available.  E.g. can request such that size
X is needed for x elements. But there are only y elements, so the device will
only return size Y which does fit.

End result is move the check to after the response size is known and only
fail if that does not fit in the buffer.

In practice Linux doesn't request more than will fit, but maybe other OS
does.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
AI-used-for: Test generation + spec references to understand the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index d443ebb0da..b35113d8b1 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
     if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
         return CXL_MBOX_UNSUPPORTED;
     }
-    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
-        return CXL_MBOX_INVALID_INPUT;
-    }
 
     if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
         if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
@@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         }
         bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
                         get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
                         get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
                bytes_to_copy);
-- 
2.43.0


