Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903DC606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgrSsAAZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsU-0005IY-2T; Thu, 03 Dec 2026 17:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEs8-0005CZ-Ej
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:54 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006M3-RV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:47 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6BSa605299; Thu, 3 Dec 2026 22:01:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=rWNhdc3JAgN
 U2ywxFTg10I2bCdPE0nGsemKu4DPx/KY=; b=IgrSsAAZ8uzXsXWtWoNDmdImkM+
 g/Mtfu+afPq6Wg7kNl9z4Z69WG/PnTlKOAOdt0rBcC8MJfLBh3fYGS15a46vDZYY
 DswBMahP9vQCnlKyaqVLoKaSEIFW23LenEtX+aRO8mjc/9GvsMdX8luKxCKV76aT
 RnRHukSpe/3MofL/UU/hR6Dr5d5Ie7iw9t/EjmJNmjuZWDnKLBT7O6fTvbnBB81G
 tN52GF1Vd7ee1yiZlKZObScsn2NzJ2Y1oCb3xj7M0M2foyVcLy1JgnGRvfj5nWqn
 yFko2/IcVgI469JoYDUyZ8JyysXKZQl1Vqkr3LyieCKUKmPWgicb36tCiRA==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20g5s2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:25 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NJ84067505
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id BE54324DF8; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 04/13] hw/cxl: Check poison list command lengths + avoid
 pagination.
Date: Thu,  3 Dec 2026 14:01:14 -0800
Message-ID: <20261203220123.3082009-5-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b11e6b5 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=ukIinvptd2gis0Tj_FgA:9
X-Proofpoint-ORIG-GUID: dpA26lWTTj37bFDn_jOZ6_5wrOlbdNh0
X-Proofpoint-GUID: dpA26lWTTj37bFDn_jOZ6_5wrOlbdNh0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX0VU0a9u4/SVn
 62BZ3Qc9+USjLbYsDQ8oXEA7A38BnYKniMgB5dcC+zpJ6nvSVoh+5JiPzv8yx75//XyMLjdtzld
 MBj5wDfKQYGcZ35t4ARLVWITYJaOb30=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX0cK06eWMyEcl
 ej8kA6LdilMFyUEpGUo3jYfYZueAE9pqMPs9f9QX8B8Y3H4++KegUoNMzbndb2pCv/GOk6JqBG/
 nwfOxF8VqWbEF2ZhBeGD6JXg75HOn0twH4ECTK26jp5UMqKQjesnA0OzGmaEzowksU6pYCHitKS
 tbOcdy/YaFJPseEKVk25mk0n5armHpsmLidO+gkLwijS8vaYzD7ingFBerUWMsGUobtBUwCt0HJ
 3G3f6CUuNgwXtsElivzb/h0qG3aAPJ6i6JnWKSMo+CbJyIl06L/2UR8lzsy8K3lrT/McuLZXs0I
 EwBKXyhv6g2P0QEiMGOb3y/gBxG1K8x4Sj0ttr+KxDKRGQkXmzXxg37HBW4JtDmgZT4Wla7127v
 J1vLhK4QZ/k+Rx99/6aomDoCXT+ZpCz0sKdBd6wyILpjZsG/CLdCCg8vb/0W0429M147YBqJ2KO
 cC4Gyuy0s6NzAur02qQ==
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

Two aspects to this one but both concern poison lists that are longer than
currently handled.  Firstly there is no support for 'more' in poison lists,
so until that is added reduce the list length so what we have always fits
in the in band mailbox.

Secondly this is a variable input length command and necessary consistency
checks for sizing were missing or incorrect. The bottom bits are masked to
64bytes, so just change that test to not included the length of the poison
entry (which is 64 bytes). Simplifies the test and avoids a bug due to
wrong comparison.

Fixes: 9547754f40ee ("hw/cxl: QMP based poison injection support")
Fixes: ff04b207a052 ("hw/cxl: Add poison injection via the mailbox.")
Fixes: 6bda41a69bdc ("hw/cxl: Add clear poison mailbox command support.")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c  | 8 ++++++--
 include/hw/cxl/cxl_device.h | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 8bf4645762..9ec9d7e808 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -2984,6 +2984,7 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
                                           CXLCCI *cci)
 {
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
+    CXLDeviceState *cxl_dstate = &ct3d->cxl_dstate;
     CXLPoisonList *poison_list = &ct3d->poison_list;
     CXLPoison *ent;
     struct inject_poison_pl {
@@ -2993,6 +2994,10 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
     uint64_t dpa = ldq_le_p(&in->dpa);
     CXLPoison *p;
 
+    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
+        return CXL_MBOX_INVALID_PA;
+    }
+
     QLIST_FOREACH(ent, poison_list, node) {
         if (dpa >= ent->start &&
             dpa + CXL_CACHE_LINE_SIZE <= ent->start + ent->length) {
@@ -3052,8 +3057,7 @@ static CXLRetCode cmd_media_clear_poison(const struct cxl_cmd *cmd,
     struct clear_poison_pl *in = (void *)payload_in;
 
     dpa = ldq_le_p(&in->dpa);
-    if (dpa + CXL_CACHE_LINE_SIZE > cxl_dstate->static_mem_size +
-        ct3d->dc.total_capacity) {
+    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
         return CXL_MBOX_INVALID_PA;
     }
 
diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index d961f06993..3483148d4e 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -478,7 +478,7 @@ typedef struct CXLPoison {
 } CXLPoison;
 
 typedef QLIST_HEAD(, CXLPoison) CXLPoisonList;
-#define CXL_POISON_LIST_LIMIT 256
+#define CXL_POISON_LIST_LIMIT 32
 
 /* CXL memory maintenance operation */
 /*
-- 
2.43.0


