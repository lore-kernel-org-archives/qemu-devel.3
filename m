Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD4D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnylORmd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsQ-0005H3-2l; Thu, 03 Dec 2026 17:02:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Cl-EJ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Op-Rq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:48 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Hr63345918; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=X8EgSCaQitA
 AuESE78ileoT4mHjqfvleogSVZVIXx6k=; b=MnylORmd6x4Uk/eIWiAi8+LdZWO
 9tPol87E2iqV4UhlqKMz2jA1aj1exBj7F6TlA6BogNHP4DxszmO8a/OKooyenZ0w
 kninfOChG8K78anv5gieKft9AsyvTiBrZQaOHYhwjrox99LudRdlTp0Y0H1HhQxh
 JqoiI2My4ye1GSiuxwM6SS6CaiVVoAoWZvsSs7K9ouxgISE0aQ3T0PdZojITMUoI
 1PabFD5CUwq4Ir3RwiYpJN/+50A5jHWWnDnmuI37UhFPxXbWKCuuYZWEsOgq3ARl
 rfv0gUXKN6J1IENT+CjXN340TDxFSQ+LHqQn3aUWhHvsLpBDWQUQ5oc0Opg==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2085u4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1Nkg4067504
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id B920E24DCB; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 03/13] hw/cxl: Reject undersized maintenance commands.
Date: Thu,  3 Dec 2026 14:01:13 -0800
Message-ID: <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=Ibob4cvPvAdotzRw8gAA:9
X-Proofpoint-ORIG-GUID: uuYhvtMRvUwJL3BGBfDkK_a507c9jaJB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyVylcXFgDVyr
 GKNdu+KJUl16ZY76FmLBu4D/cSbPtTLGLQIALUUuG5GH4bxdCKw0I2kOJpICXbjN287Y1WaHg0Z
 hWm+vbGjKgY46RAAR/dScLGpiF1jW04=
X-Proofpoint-GUID: uuYhvtMRvUwJL3BGBfDkK_a507c9jaJB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX8Nd/AlYxKTnw
 ckyPQgqu+FZC8J3splCePBH26yAIM1yhmMJpCjH8ARu6UHejxNQiRDDx5yh+dHfufP/fCl1gUgg
 49RvHbgMJf3UkDia0QjVSftLbvKeTtIVTIAmdwaxG3TfXOs8ArwLVzdqx0PNvhugifrJdPdwoSo
 KuqvYfp5a1e8+6P0gWB3VbnyKQD7LjYrbZjg1lUpf8fovqiYbtMyxtm0D0Kbp7LKg+twzwMo3EZ
 AOpzBfqfbMgvxFoNapsWM6OgKcgrhCaz9FUthBOc3QdT9aiu7DC2u4AnElk6OClcifpsFyPn/bC
 XeDLYMDisj6NkU1QfLicgkMa5rdrejUUCg4dZpDmZl95sx33OfbVHAAGpv8AciEazMgFe+hkDk7
 W4oC2YwOiPzgqiE+tzzl1sbGd35lN3QeZzBaw6lCKC+KqNp0OZmPpzRfhILwlMC8vmpXH8cMgwD
 Hwet2p4g1wYI2HEbfiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 phishscore=0 priorityscore=1501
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

These commands take variable length inputs so the handling code has to do
the consistency checks wrt to length. Result is fairly benine, mostly a
case of failing to return correct error code. Earlier fix prevented
buffer overruns for all variable length input commands.

Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index ff5cee5230..8bf4645762 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -2117,7 +2117,7 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
         uint8_t class;
         uint8_t subclass;
         union {
-            struct {
+            struct CXLPPRMaintInPayload {
                 uint8_t flags;
                 uint64_t dpa;
                 uint8_t nibble_mask[3];
@@ -2127,6 +2127,10 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
     } QEMU_PACKED *maint_in = (void *)payload_in;
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
 
+    if (len_in < 2) { /* At least class and subclass */
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
     if (maintenance_running(cci)) {
         return CXL_MBOX_BUSY;
     }
@@ -2135,6 +2139,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
     case CXL_MEMDEV_MAINT_CLASS_NO_OP:
         return CXL_MBOX_SUCCESS; /* nop */
     case CXL_MEMDEV_MAINT_CLASS_PPR:
+        if (len_in < 2 + sizeof(struct CXLPPRMaintInPayload)) {
+            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+        }
         if (maint_in->ppr.flags & MAINTENANCE_PPR_QUERY_RESOURCES) {
             return CXL_MBOX_SUCCESS;
         }
@@ -2149,6 +2156,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
         }
         break;
     case CXL_MEMDEV_MAINT_CLASS_SPARING:
+        if (len_in < 2 + sizeof(maint_in->mem_sparing_pi)) {
+            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+        }
         if (maint_in->mem_sparing_pi.flags &
             CXL_MEM_SPARING_FLAGS_QUERY_RESOURCES) {
             /*
-- 
2.43.0


