Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D03606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=odIi7QWA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsQ-0005H5-4z; Thu, 03 Dec 2026 17:02:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEs8-0005Cd-MP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Ot-RV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:47 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Fjw356740; Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=3MJtOSsXK1t
 oQvUG4KYx+UpQMteoZC+ADLobWvLnaqI=; b=odIi7QWA5kbX8QYyRZkPDOdixeR
 zvRq2tEZi9fDODDRtZJ2WLzNxIUOaMqwoWHrRNrc8eRUa11tCsEfzVLktvaH8kgI
 vif/DpkWr0c1o/ib/FVj4Ya2Q65AmvY/GgmSkqrkei1GQRbWZFnBrGB3GwEQAXlv
 ifIWiQuEjt1HwcmhLBNzVTnDsCS3Zv4hbNww/SRTXUwWgVbqlt4INjoqVZKWF0Y5
 SmGnae5B0UeKxx3SI9kgl+pTTE/sSctMD74cPt1ZUZlonZf91X+niU4OEmIFZoao
 2eIsbS9wbHv/mWmm+8kVS6Q0oaH58BhaDbUV3/A2J/teQdn4fBvvv/ObVGQ==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20060c-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NOS4029320
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id CE08224F9E; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 07/13] hw/cxl: Avoid wrap around detection firing on size
 0 LSA access
Date: Thu,  3 Dec 2026 14:01:17 -0800
Message-ID: <20261203220123.3082009-8-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX8ok85yAN6RKw
 zbgpXTa9huTM935im8Tq/t/SsWTm4LmGtsOb5NdYVHdjDPKY141+fJwRUsYfZyelXzbpJXR/Clb
 gxzGGLoK4G+XX29HtBIDOcZfGRnLsKR7qpwX4cwy0aQqxHp5VswHaRm/9QO1P2kCvEKLSwhOgc6
 2dvR92PZTkLyTgcBBHwWCztAGCTq8h7dx5F26jc4D07yI458mxHYrktQvPWJxeyb6zHaFjETpVo
 ZnKU3ClVH8xd9E0AP7f+DZs3W4A8UKlzlAxGjY1eYV5zGFvUMduvEnnPjD5pPXcAY6Ny8SABC/w
 jd/rIwB4zgHZoxMfA8nCfAHiogRvidXeeztNv/nA1m6sel18i2opjeomkiqrzgmuLtQ/c0Q1Ma1
 muhYyy8Z+sAT7HDl6opYC5soVJPhMrTqb99vyDpFM/emYQ5z1wIgVKI1KdfvBhUvyT3rwZSjBNC
 cfvOeSGFZC/JADtlwWw==
X-Proofpoint-GUID: 2H9SFMm3_iZjlpDX4QufWVHilEPr3O6K
X-Proofpoint-ORIG-GUID: 2H9SFMm3_iZjlpDX4QufWVHilEPr3O6K
X-Authority-Analysis: v=2.4 cv=Ir+L47/g c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=Jdy9EgRrzWbumDX-JiwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX7wFJ+DUxzl2c
 UwQpMZAdxDbu0w/kAZcHBwClfvZsPh9mzl7cWoRt7dAnLB2wUY6f9C7kG/i40kDvTr1EK3uNOp1
 sKWsWUz32VJOR7+TbbxYcb1Be0/jPVA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 clxscore=1011 impostorscore=0
 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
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

Oddly the specification doesn't rule out doing get or set of the Label
Storage Area (LSA) with size 0 and nothing prevented that reaching the
defensive assert that was there to ensure that insane LSA sizes didn't
result in wrap around. Add a specific check for size 0 and let
that through as valid.

Doesn't do anything useful, so OS not expected to issue such a command,
but we still don't want to assert on it should the OS do so.

Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/mem/cxl_type3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
index 1ff01121f8..58c8bde13b 100644
--- a/hw/mem/cxl_type3.c
+++ b/hw/mem/cxl_type3.c
@@ -1435,7 +1435,7 @@ static void validate_lsa_access(MemoryRegion *mr, uint64_t size,
                                 uint64_t offset)
 {
     assert(offset + size <= memory_region_size(mr));
-    assert(offset + size > offset);
+    assert(size == 0 || offset + size > offset);
 }
 
 static uint64_t get_lsa(CXLType3Dev *ct3d, void *buf, uint64_t size,
-- 
2.43.0


