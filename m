Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633E7606A339
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUyGpSw2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsU-0005IZ-6J; Thu, 03 Dec 2026 17:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEsA-0005Cg-B2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Ir-Sc
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:48 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Uk81683043; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dwmdGkzWN+l
 cAUSzBYKtk7LLiswL3qQVmBXDIhqXVmg=; b=FUyGpSw2gyp0l9DP57fqlBsEkZs
 HDkYIeQ/sHlTnfNb2aYQTPo6LxeP0w+731QIzvd7Da/b1NIIxoeXIQV17pSrZNer
 RWYALhyHkQtnGy2Nr/ea7lZE/RSLXX8jUup92d9aFe1iADneQ787agvXHoeGK1J0
 SRJnfy4KGW77le5UnIWVg9ZNnOB9KcitP0Bvdn+ugz8pczdySGSCqIjrJoCmaXY0
 5k6498LitV7KxzRW1/owNKUXpyHc44GwBJxCgpR513zHNQcAbSxGU4gJ+r3ixKjC
 s8mZEDjF4q+2eVN7PZypOLMlQAYC/GyNHtAtOIau3nyn7LZHEwPJ+cKH8Hw==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21r5qf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NjG2174775
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:24 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id D74D924FA5; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 09/13] hw/cxl: Stop GET_LSA trying to return more than
 the max response size
Date: Thu,  3 Dec 2026 14:01:19 -0800
Message-ID: <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6g2b7lfgphSq
 ad9cKpT1RIT2ZcSnfpDQJobwIl0zQzjcoY9e5q2QnYhlu0tkV38r/2mU1X4DRT8GRPifi9msMU7
 CULh+HJBZmiIlI16LeuXHvli6vqt/CQ2OYeQ9Y3CNY6oyYEKYMGovrFVczAbDyyW3wNsQ8qG3bf
 QZIQ5JRQ4jWdYfokrWj6Xnsc25u06HdrfBjWbAdEmL+/MGwm+tHkcxwE+pWGt1zIgAwFFImIsGf
 eros8AB8QApom4X4tm8HaB06uYmUX/0GdPy33d1KnOoa3IDEVGB1gcRbJLPSmS5+N+sgTBVUy3O
 lUQ0sHJDsCx1vctrpkJ5Ol/FnVWTjFO/h03XuckFZPWcuggMkHw140KZ7fjam5AAN6q5JFYv3N+
 Tptd6gPI6naI2QJ9BpvPUdVzH4I/B5Qq66u9jndI1vLHMKzauJlw/KDHIcSh6cn71BK4hl3Q0OV
 COScwCiDPVpcEf4aOAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXwCBcftDSf1ut
 QMQ69+jZgCVv7DTUEUXsk2aThctnZBrUPq1nlzlCvvNZYsuPuZ3I2Ofp/nK1suX768lMvDHiZaa
 zgCYyBNDa9oq8A1lS+hUwcuHHmqSTcY=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=Zt9Hj6pL_bFGiPQa:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=NuPi4hOa14oFXJLxaSEA:9
X-Proofpoint-GUID: MU4ph_5uvDzSDptbi4V7IUb6QB6wRfby
X-Proofpoint-ORIG-GUID: MU4ph_5uvDzSDptbi4V7IUb6QB6wRfby
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 impostorscore=0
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

This command has a variable length response and was missing a check for
when more data was asked for than can sent in one go.  A well behaved OS
would know that limit and not issue a GET_LSA that didn't fit but we need
to defined against resulting buffer overrun if it did.

Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 9ec9d7e808..49e25ee1f0 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -2311,6 +2311,9 @@ static CXLRetCode cmd_ccls_get_lsa(const struct cxl_cmd *cmd,
         *len_out = 0;
         return CXL_MBOX_INVALID_INPUT;
     }
+    if (length > cci->response_payload_max) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
 
     *len_out = cvc->get_lsa(ct3d, payload_out, length, offset);
     return CXL_MBOX_SUCCESS;
-- 
2.43.0


