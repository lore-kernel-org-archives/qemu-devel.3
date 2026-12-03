Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B4606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aa6a/wxZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsV-0005JX-Ox; Thu, 03 Dec 2026 17:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Cj-DB
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006OY-SX
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:49 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6JCY1262684; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=l2BXS96+rJ2
 E7wQkbc2wqix+ZAIsNGDtThK8C2dr5iQ=; b=Aa6a/wxZRf0rUkzPD25iJ3JvIUn
 269/8xQLGYtoo8qR1GmwRSlv8//sJVmTCnoLnyumMunYneW8grck0IR7hwPIqALx
 Sr4I5b5at8s9CaPpZ5XitKC9npy6RZcGabWby4ncNb973xGsegNQbpZXkvHo24aX
 47cPQkPv7qL6iHlR1YFhJo0uvMzWf+HaSVaK3tR/xrDlfXhaVsK9tlJdO5VY50DM
 0OGjS11flCdTojq8p7demJvB/efz/nrdILwWA+SbTd0sUwF+uLevt/Xxt9fzCYq2
 XWxSbkt3AnNRdEJNFOD1gCYGXCJQXj2UwsaezO/f7U0StfePHKRJrTu3SIA==
Received: from nalasppmta04.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2285p3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA04.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1Nrp4050265
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id C3B4824E45; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 05/13] hw/cxl: Fix wrong error code for out of order
 event clear.
Date: Thu,  3 Dec 2026 14:01:15 -0800
Message-ID: <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX/dcbzOSaLTDr
 EHEToy+ijBWFjvOPdEAOgNk8WZhBidmVhOaPxiuiKiKaZKWT7Y4ueYAbGeWQN8MIW7V8J3yOWcw
 EzgKBztV5FhJ6XYlCKRXVug/mDO1nNA=
X-Proofpoint-GUID: OWJ8uR5pTVmxWKAqN5h3zhSUvXzKVDW_
X-Proofpoint-ORIG-GUID: OWJ8uR5pTVmxWKAqN5h3zhSUvXzKVDW_
X-Authority-Analysis: v=2.4 cv=ROwmjIi+ c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=kNMklCSsGeWFALDI-EQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX68XDP0JeN1mf
 WSXBwYYfPDNFDrhZJ2dQKOhRE9RPuQ1+EHVB2iENE3fpc1b05NnAj6oMTzeEWxKO7NeM9xxbmJ8
 LEJHwIN5HxmxVenE1ITRczBijNgU3I/3o8qtqec6kYCVpDGfePG+4mG3iIr9xpEIVpYDW1qDiCs
 XnesFE+vCAqZiSh8PZc+ee/4q7YJN/NQXNaI3Y525xecVYHjs12QJibB8I6kmxfJxZGEElY6hjF
 FFrr8i9iBgPsUaA/dBHwalS8Q1xE5NHRxk4VepOkyadDcQtv3m42e9g2VHRTXGWOqILQ+B0rzbh
 KDY6N+P638d81dsNmSoGBrBEPmucYgpPsu7UPBVtGYFb1MAdARXYzD1Dp+dZDadfwlPryURh2Ya
 Yc3nYcl9YFPV+Ed9ajeRjg9P04VVJ0SIV3p9lihTH60BkiklK1X7hyvERhpUqCrEtl1F7w6QEvi
 FXGyVy1WE5D65XGJoWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1011 priorityscore=1501 adultscore=0 suspectscore=0
 impostorscore=0 phishscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0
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

Minor issue of wrong error code returned.

Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
index 5356dfb5b3..9302d55321 100644
--- a/hw/cxl/cxl-events.c
+++ b/hw/cxl/cxl-events.c
@@ -223,7 +223,7 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
 
         /* NOTE: Both handles are little endian. */
         if (handle == 0 || entry->data.hdr.handle != handle) {
-            return CXL_MBOX_INVALID_INPUT;
+            return CXL_MBOX_INVALID_HANDLE;
         }
         entry = cxl_event_get_next(entry);
     }
-- 
2.43.0


