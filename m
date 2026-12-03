Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D810606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LI1NmNMX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsV-0005Ih-3H; Thu, 03 Dec 2026 17:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEs8-0005Ce-Mi
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006MO-RG
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:47 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Gad605739; Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=lWy2DEkIkbb
 VK2Z3FYf18z8tvEmp3PL5A5VYoW+/OEo=; b=LI1NmNMX1RQxxBY2sxOnItd0JA9
 CzYN6lBhTmA0OuzmDeR49FE6ryOzdGzTy9TdGWQpIDjPRTZ0Pm3douhe8IAPeH26
 CvwLPxCbLHOrf6yBLyZsP9F8HTWy2sGDoEmxbFLnm/0cGZFrxYyIrBqcE2TfoAnk
 sNUomLCnUw2iebGZPQOM7tT1Iiaafmi8nqc/xiaRNegzWAWji24oFi5j9GDz12xj
 /3DKLBVdGFz7MMjZzEH3V147wPwNw4C27Xgv1mmVF6Qv6AULbzQpAVzLalIccWQ+
 tcw2YfssmZS/bj/waac0//ybUDVSF6FR8Qk1lwgVNouKYx6Kk6j00yx0VhA==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20g5rt-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NKZ4159215
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id C8F1824F7B; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 06/13] hw/cxl: Implement missing clear all events support.
Date: Thu,  3 Dec 2026 14:01:16 -0800
Message-ID: <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>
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
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=luhEIVIpyAaMNM-pq3wA:9
X-Proofpoint-ORIG-GUID: S-vcH3IrDqHec37_gmJ0WgYzhRuOm-7n
X-Proofpoint-GUID: S-vcH3IrDqHec37_gmJ0WgYzhRuOm-7n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX9QhLHOtCffxO
 oQ15WiyHJrCZhIC7hYIbpKWcdlgP9f64jjpDHILOhdVjtGvBEN3ISNev2n3JhH7aZjTyP/D3DsV
 wyfz6yrPyw/B7qy5DMxq/U57O/AZTn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX4uuW3ABhj7zL
 lOpNpd9xYn5Aua0DHbKBhwY8HaiNROV6eSLBmskaTPyVZxq0XWsbPApWtMHD1OnUSn3Ke/e3wyw
 uHpftwFkqlibtSnl8oCC4MMnqoaxUmprLEAfD1+CNTzeDdrRpPkNDMW5WqhyFDXr8UKKj7zVppq
 ulwdoIbPduErAsm+M6HRjYR6guiJW4YSI7irenI2I+O+TXyH4tmetHGl9y1SpaJfJ3DYX19IFwb
 kf6z3QVup9VNv76VuwHg7AfXpLgDSS4H7ugjRnr0fgypsHMFCRZ1Q0SRRVaiXmKtWd9fKVwq59i
 hKf84Is9Z0FI+pzKSWsWu4JA+E1K6px7zNhkTfqN6Veo0yF4EuhMWogUOQHqh1AVTM0ypodXvjQ
 86L9z3MLsV48O73GjulLptiZsh0JPo+4YRIivKJ8Oz/DZUy6qDU2S+sAeapbrq0VUSXooloSTeN
 s123EWz/Ou20U4SntZQ==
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

When clearing events either they are specified one by one or a flag is set
that indicates they should all be cleared.

That flag is not optional and until now QEMU just ignored it.
Add the rather trivial support for this.

Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
AI-used-for: Tests that found the gap
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-events.c         | 12 ++++++++++++
 include/hw/cxl/cxl_events.h |  1 +
 2 files changed, 13 insertions(+)

diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
index 9302d55321..1e1b230249 100644
--- a/hw/cxl/cxl-events.c
+++ b/hw/cxl/cxl-events.c
@@ -208,6 +208,18 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
     log = &cxlds->event_logs[log_type];
 
     QEMU_LOCK_GUARD(&log->lock);
+
+    if (pl->clear_flags & CXL_CLEAR_EVENT_FLAG_ALL) {
+        if (!log->overflow_err_count) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+        entry = cxl_event_get_head(log);
+        for (nr = 0; entry; nr++) {
+            cxl_event_delete_head(cxlds, log_type, log);
+            entry = cxl_event_get_head(log);
+        }
+        return CXL_MBOX_SUCCESS;
+    }
     /*
      * Must iterate the queue twice.
      * "The device shall verify the event record handles specified in the input
diff --git a/include/hw/cxl/cxl_events.h b/include/hw/cxl/cxl_events.h
index 89f6aad531..784b7423ae 100644
--- a/include/hw/cxl/cxl_events.h
+++ b/include/hw/cxl/cxl_events.h
@@ -81,6 +81,7 @@ typedef struct CXLGetEventPayload {
  * Clear Event Records input payload
  * CXL r3.1 section 8.2.9.2.3; Table 8-54
  */
+#define CXL_CLEAR_EVENT_FLAG_ALL BIT(0)
 typedef struct CXLClearEventPayload {
     uint8_t event_log;      /* CXLEventLogType */
     uint8_t clear_flags;
-- 
2.43.0


