Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A292606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lltIMvtZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsT-0005IV-Rw; Thu, 03 Dec 2026 17:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Cn-Es
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006M2-S4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:50 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Bno605336; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4u6Azu9vntE
 cO1EeAcmfcg0bvPVLO8ope5QTmm+tSjY=; b=lltIMvtZwUrsZz+44TPOpcZhLEb
 RxTRzI2ZpalSKe3YFnIKQLhnjW1720noEKh76chJOOjgVjamm3FYqbXSlIOC7PCL
 gnrTXkhmFoEC6cKXFO6W0eWp3QIndGn+Va1jS659qHD92lTcPHnYitECmcgdZK/K
 FGcUCKBg3TmSRteQrcpd1zCaoRbySPqEduMcdspiPUyyv/bD2pgoPQj2CFDdAyoH
 OZ3Q0DnAdxVTPOTc4kZ+N4v7hH5eRN0uxDGOhLp8izNSTQGpf5BSePf2c9VBwPKr
 ZuhqxP4RbkRC29+0gScBpSW655NLAj2hFozYMScS3DglqfAW2/IDeSSg4Sg==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20g5rs-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NBh4159198
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id AFD0A229DB; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 01/13] hw/cxl: Reject any commands with a len_in greater
 than payload_max.
Date: Thu,  3 Dec 2026 14:01:11 -0800
Message-ID: <20261203220123.3082009-2-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=zZOoUUD3w0oU6qw0MKYA:9
X-Proofpoint-ORIG-GUID: -NrARk5vA5qDie7nBi3I1epzmNjLGRzi
X-Proofpoint-GUID: -NrARk5vA5qDie7nBi3I1epzmNjLGRzi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6X0ZsEkzkJR5
 fVHfbfZBYFSNaLDIcBG08Ypi6uQt3Z/EQdlfto73CfRmOm0t6FMfMHDxppRDsuNKjLd3nW/Xn6I
 7pm/5s68AGCuxc70YOMAO1XgHXpjaeE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXxyytOrGfIlqL
 AuF82N9Yz11cWAwlBomPwibf+Bcm4FcKBHSoez5Z42nlIeuOmdzKSzykM0n8KaujfknP10GhwZ2
 rkRld/ELU5rMrB3fvBpYceIkG5jcR0g1ffQVHH17b9A/NE2qRV/9o5WeQSN/8zV2OhSKirnDZTs
 j9XvoFSN+CE/BSMrMpmLfYi03a04JpmkRumZY99/sHxIuwIu3S9TCJ2Y/f7WDdq5JVAtMqZru5L
 ML7vXD0QIWjx+czuiiPNn4ijbUbXCRbhDr4Pi06WyDec8Oypo0h35anoFOYjJuycQ1/AXsP11ms
 VKv6uWrvOkufSZVcfiJCwMeSuiADyzGQxPXr3Vo5NGKz53Vlk1xyjBnxFWK+EjvWF/SgHusbEhe
 HVkUx3ElEGI1SULs6jnBVuy5RgykvD8/7NsRRd/0mfR4PZ/xHmgLIitX/syPaYeF+o+S6Hmxi36
 tuM6Ot2zI0BIHFOTNuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jcameron@qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

Oversized variable length commands are not validated elsewhere so put a top
level limit in place. For the mailbox accessed via OoB interfaces the host
may request a smaller size for traffic being sent to it. Until now the two
values have been identical but this is incorrect as that request should
not affect traffic from host to device. If the host wants that to be
smaller it can just send less!  Fix that by introducing a size that
applies only in the response direction.  For normal inband mailboxes
the two values will always be equal.

Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
Fixes: 1000158f0318 ("hw/cxl: Support get/set mctp response payload size")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c  | 19 ++++++++++++++-----
 include/hw/cxl/cxl_device.h |  1 +
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index f2dfdb9ca4..1bc3c6757a 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -457,7 +457,7 @@ static CXLRetCode cmd_get_response_msg_limit(const struct cxl_cmd *cmd,
     } QEMU_PACKED *get_rsp_msg_limit = (void *)payload_out;
     QEMU_BUILD_BUG_ON(sizeof(*get_rsp_msg_limit) != 1);
 
-    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->payload_max);
+    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->response_payload_max);
 
     *len_out = sizeof(*get_rsp_msg_limit);
     return CXL_MBOX_SUCCESS;
@@ -471,6 +471,7 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
                                              size_t *len_out,
                                              CXLCCI *cci)
 {
+    size_t new_size;
     struct {
         uint8_t rsp_limit;
     } QEMU_PACKED *in = (void *)payload_in;
@@ -484,7 +485,11 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
         return CXL_MBOX_INVALID_INPUT;
     }
 
-    cci->payload_max = 1 << in->rsp_limit;
+    new_size = 1 << in->rsp_limit;
+    if (new_size > cci->payload_max) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
+    cci->response_payload_max = 1 << in->rsp_limit;
     out->rsp_limit = in->rsp_limit;
 
     *len_out = sizeof(*out);
@@ -607,7 +612,7 @@ static CXLRetCode cmd_get_physical_port_state(const struct cxl_cmd *cmd,
         return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
     }
     /* Check if what was requested can fit */
-    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->payload_max) {
+    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->response_payload_max) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
@@ -1192,7 +1197,7 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
 
     get_log = (void *)payload_in;
 
-    if (get_log->length > cci->payload_max) {
+    if (get_log->length > cci->response_payload_max) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
@@ -1610,7 +1615,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
     if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
         return CXL_MBOX_UNSUPPORTED;
     }
-    if (get_feature->offset + get_feature->count > cci->payload_max) {
+    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
@@ -4626,6 +4631,9 @@ int cxl_process_cci_message(CXLCCI *cci, uint8_t set, uint8_t cmd,
     if (len_in != cxl_cmd->in && cxl_cmd->in != ~0) {
         return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
     }
+    if (len_in > cci->payload_max) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
 
     /* Only one bg command at a time */
     if ((cxl_cmd->effect & CXL_MBOX_BACKGROUND_OPERATION) &&
@@ -4785,6 +4793,7 @@ void cxl_init_physical_port_control(CXLPhyPortPerst *perst)
 void cxl_init_cci(CXLCCI *cci, size_t payload_max)
 {
     cci->payload_max = payload_max;
+    cci->response_payload_max = payload_max;
     cxl_rebuild_cel(cci);
 
     cci->bg.complete_pct = 0;
diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 608d05165a..d961f06993 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -208,6 +208,7 @@ typedef struct CXLCCI {
     } fw;
 
     size_t payload_max;
+    size_t response_payload_max;
     /* Pointer to device hosting the CCI */
     DeviceState *d;
     /* Pointer to the device hosting the protocol conversion */
-- 
2.43.0


