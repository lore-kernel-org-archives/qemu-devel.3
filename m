Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBA0606A336
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWXQO/HF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsT-0005IR-7b; Thu, 03 Dec 2026 17:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Ck-EC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006ME-SY
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:49 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6VAx450148; Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=TzYmZXY/BlG
 zeSYcyeej6Vd8F0o9QqJG8cB+kWDCOmA=; b=NWXQO/HFY1BkGOY8wdDqZjdu7bw
 h/gnnrv1Bmzf+QoOltqB4V5xYxIhpYl59L1qqT2e9oRkFzvtqLTqlSyqMK0Cz/Ol
 ILafwsx/RQDwl/P4igZCTzfzgBvkmTl+JvWo4nMrLod16RoE6GXBs3gKz4QNwgM8
 d6a2Za7D90TeQrm1rlo4oO28xvnWj5gwM9VmO+mG3cOcsDnskYfHus6tLkNjgVTk
 SxagqJKNOU12/3wo93mCIsgFsfFWH/6znT4F1174dN5fSrBwtVKFNe4jAniJ9C9c
 TPzSIV2iwOJzp176mly1jnjrm2hFzCQAwVrpDtPEriOgX3BgpwXPFZEj0bg==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg22860q-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NeU4067512
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:24 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id ED10424DB7; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 13/13] hw/cxl: Fixes for multipart set feature
Date: Thu,  3 Dec 2026 14:01:23 -0800
Message-ID: <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-GUID: xO-YcsHpWhOo2fJXMJ22mAin30W56eD6
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=VoiLvOrikwrOPNCf7twA:9
X-Proofpoint-ORIG-GUID: xO-YcsHpWhOo2fJXMJ22mAin30W56eD6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6Wa9fWDn9L3T
 aJxcxLDgjlk96MT8d8O8sYxAkAQT32LJwsqVeXDBNAoMgpum2sOoUkl/b3LWJRVjjbQYAn8wsCT
 +5KOorI5qgBLvRrE9C8VeRXr5LUqtOI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX9X2GRSMypYIL
 7u0M6PaxQ+tJX/e77LFyGbTl7vYMQpA+6upD8xlcJ2BdwiY9JWoRy68ELe4kKxGZvGV/PZJiFuD
 jC37F8yDbCt+Yn/R2wVkkGDS4/fv7jFs4edXK0+jIKlqPMYhaHSOegeWWITfmqYYkzhAzcDz32X
 01vOqbwmempeH6EGjGNuByoak3kmUXKcQ7INnGQaTNZFxWAObQTzB99fD+kvxsTASwWS257q5J3
 ktjIUj3RNkOQEhN6FCUARyfMctqb0VF4RpyUUGGEqC5XowEftrMJHNhyf9O+iT3cINOkyoI2u1s
 6DtAFFFe0gcrQI98UOizfMVAZFubOjdgPJlgppjsE2hnl1zIUSpLxiYhJaJRoCn3/Yv731/pms/
 dDC2p5tF+k/Zq1pTbUuxIMDe/uvIOm+mTkjdqwNO12U/P5YVFdTzfStmKvzi9Is4MKKhMflfwAu
 h0DubMLxPAxKR3P60RA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 spamscore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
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

The flow for these commands when using multiple messages to send the
full comamnd is initiate, continue x n, finish.

There are two bugs around deviations from this ordering.
- If initiate is called before either an abort or finish has cleaned
  up the previous multipart message, then should return
  CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS error code.
- If an abort happens, then everything should be reset similarly to
  what happens on finalize. That then needs to return success.

Make those two cases work as expected.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 3187adc311..129f238587 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1768,7 +1768,19 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
 
     data_transfer_flag =
               hdr->flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
+    if (data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
+        memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
+        set_feat_info->data_transfer_flag = 0;
+        set_feat_info->data_saved_across_reset = false;
+        set_feat_info->data_offset = 0;
+        set_feat_info->data_size = 0;
+        return CXL_MBOX_SUCCESS;
+    }
+
     if (data_transfer_flag == CXL_SET_FEATURE_FLAG_INITIATE_DATA_TRANSFER) {
+        if (set_feat_info->data_size) {
+            return CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS;
+        }
         set_feat_info->uuid = hdr->uuid;
         set_feat_info->data_size = 0;
     }
@@ -1972,8 +1984,7 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
     }
 
     if (data_transfer_flag == CXL_SET_FEATURE_FLAG_FULL_DATA_TRANSFER ||
-        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER ||
-        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
+        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER) {
         memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
         if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
             memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
-- 
2.43.0


