Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D970606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0dAAGlK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsR-0005HL-KB; Thu, 03 Dec 2026 17:02:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Cm-EB
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:02:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Mq-S3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:48 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6IR2449806; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Rd44csm+WQW
 oakdf+I/85U69V49cwOLoduwKl6yKnoU=; b=I0dAAGlKsuGJLHk2lkGi6Y7u7kP
 u+6bYl6hExT8xerVvx3VTRE/wZnMrvKwU9f2MfJHW6YJRjZDQy+Jf+2bWsp1x0i1
 wJPURD2rkxEYUKBIrlBE0iONAymwgzjYzYyOlzOa6gWodhBPkaUwfiRr2+uf1xBX
 D//HkyhZY4XpEQvzHRjusqJHPbax0lZwpn2cDgSp1q3XwAD5/lwRZxaqHvySBUk6
 gFZTblC9oo4xxwUmnn7s36iYVccPSA59djsNtekvjvKK/tyPbw1RYEdrCi9+p5oc
 4Ql5h6UlWKoebP9eDtQTzKgIZwd/daGKiAAhbNwA+VLIdjwFN8fIzPPPSqA==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg22860p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1Nk74159216
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id D2D2824FA3; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 08/13] hw/cxl: Make media status check use correct state.
Date: Thu,  3 Dec 2026 14:01:18 -0800
Message-ID: <20261203220123.3082009-9-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-GUID: BAHOInljN_35yis-OwOGh45ExUNFuodW
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=U59069EoMJQQjH23neYA:9
X-Proofpoint-ORIG-GUID: BAHOInljN_35yis-OwOGh45ExUNFuodW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX7o29idk0aSz/
 UToa+7rXIxwd1FwJIAS39VZ6NuBykXKRgzwap4A2bkdd0LJ0G45B9PSasu1TWWOBiQwm0MNAP8o
 g/6HOqDzupF0KvBZt8d0J+yeRMYSeqM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX5RCvPWJPe8Kw
 AZOw7WULsb730sv4uVo91TIzTaCMcqw99lhmVy8wf/b/BUMtV4g96DxomdomdQSd6nS9K6oZ1KM
 kvv22vxtm438F8NgvshjBuqou2PHjSbEkJ1vce4klFhzACcihmrgUy/++FVtgpKZlm/DUNZa7ai
 1K7jsh/5oViK0CbQq0Vs7f/BVwFvgmMU3hfhLRD2Qu+E/gFIrej7Dpw7yob3vZovjED7XZ6Z4uW
 FmYduBRFKn5qEY7XwD9bzrhoDDnzRjifrfLaoYLC6w5HjDedMlmtfRVuyqC925NoqBH6kkJRlnD
 WmqLGOi6KYvwHMGOjv4oIM1fAaVNu1TFwlrMV/7Jg7vIxL6+8baOKAjKp9F53q1aV0Qdd6nWczg
 QeCqHls+999MPW0krm4MuHq6e66gmJDREDoAqpEBo6+mh96WwDPnU8nAyEllqjWYDhu8GkQNWLQ
 BrG8aTwnhxYaVINfDfg==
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

The check on media status that is used to decide if a mailbox command
can currently be run was not checking the state that we use to build
the equivalent register. Make it do that.

Fixes: 75b800dd3bd8 ("hw/cxl/mbox: replace sanitize_running() with cxl_dev_media_disabled()")
AI-used-for: Test that found the bug, understanding problem.
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 include/hw/cxl/cxl_device.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 3483148d4e..9cee352459 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -429,7 +429,7 @@ static inline void __toggle_media(CXLDeviceState *cxl_dstate, int val)
 
 static inline bool cxl_dev_media_disabled(CXLDeviceState *cxl_dstate)
 {
-    uint64_t dev_status_reg = cxl_dstate->mbox_reg_state64[R_CXL_MEM_DEV_STS];
+    uint64_t dev_status_reg = cxl_dstate->memdev_status;
     return FIELD_EX64(dev_status_reg, CXL_MEM_DEV_STS, MEDIA_STATUS) == 0x3;
 }
 
-- 
2.43.0


