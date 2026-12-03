Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880E0606A335
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nldz8WbE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEsT-0005IU-Er; Thu, 03 Dec 2026 17:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZEs8-0005Ca-F0
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcameron@qualcomm.com>)
 id 1xZErv-0006Ni-RW
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 17:01:45 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6J6r449810; Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=YwwgrM/FFXH
 yIu7yT5FmzdbyelNRl/p5CXItcUEiLcc=; b=nldz8WbEBNK8uN6cGx/RPnNxTa/
 nPoUNRgXCPqNJu8IFcXb0gZoIC+y3ECMbWmQ0R3ej8tDysC7IRDeVucNsltssTId
 suMRDhDH0OwprzN86IsqX/pAFWdNEcc0DFn+1oibxgCjmMXzhIZ0xZcPGA2KjLft
 zjGleYZ8B+9QEYftSD8BQ4rYlLmpBOL7axICMZ6V8n2c4Yg6o5faqb2PCjRINKZ5
 SonynNDhlB9MRM+Mx8B2kKXw9PcRNEWTRmir0i94wBKe3jbTsYXoOSnss21ZP8Iz
 Mfq5gt8simIJ0qoEMNgaYuTJizxk3gzagGmcxroeWVtHbE+3nr+WEH3Fyag==
Received: from nalasppmta04.qualcomm.com (Global_NAT1.qualcomm.com
 [129.46.96.20])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg22860n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com
 [10.81.84.69])
 by NALASPPMTA04.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id
 6B3M1NBj4050263
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
 id B43FE24DC0; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: [QEMU PATCH 02/13] hw/cxl: Allow request for Get Supported Features
 starting at index == size.
Date: Thu,  3 Dec 2026 14:01:12 -0800
Message-ID: <20261203220123.3082009-3-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QCInternal: smtphost
X-Proofpoint-GUID: QZNeEzqcNwgzAzezZ-VH38rVWR1qOoEH
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=EFFQT1PXQ8xJvObRxYoA:9
X-Proofpoint-ORIG-GUID: QZNeEzqcNwgzAzezZ-VH38rVWR1qOoEH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXzRWBzdR16H+j
 EbnU4an1SwuugjjDEHZ8/F/HMKLT/ejSEEJolDeQRbHhX6nFfdAdNm87MRL01JxKWyfy30V2URI
 MxEl5YpxKbW6hbzh+fLUEqc0NZyPBDg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX5Vx5SJfy+VAn
 miWnjHyUs5giYMyq2lYTIGuHrt88r0lPkxvdM3lloptzFzVvqmmUoI8a9PAhBP5LOoFMuwFtYXz
 HVDmuEJ/mBcQDrG+qqDpa/DKy5wezRoF/0swQN+cMBXWLkyYnNEHk0J06KIx55FddvfiLuAcuEf
 3GM5L//T9Rv52ABouHEVh4fmStjAB4Z4SCkM8vf4UEjTvQYojqnhXJyfzDfcSqJn8lMhpVYQmWQ
 5tnkgTUgs0YNiPXcP2KD8uOhPEmGWSvlZV4uog+P1Ofcan/zusYS9ilow8C63lVt7VIcn8MnLTu
 FTFri4YGW76jrfv8YtiFj6rRAtjBr7rYHSZDYwTBS6RCkAqDErFOBKxOQbQpSBOOrx4xNX7yig1
 Brfm3hRgH6sY8lIn51cVBMn2e5xzrgWlYnWm31JodLtssZX8ifFoXxLbjdXdNgRhOXxQVLl3X6S
 FzRS4PSx5lQ0aVA6lDg==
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

The specification specifically rules out greater than size, but not
equal to it. Today Linux won't hit this as it requests the lot in one
go.

Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 1bc3c6757a..ff5cee5230 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1431,7 +1431,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
         return CXL_MBOX_UNSUPPORTED;
     }
     if (get_feats_in->count < sizeof(CXLSupportedFeatureHeader) ||
-        get_feats_in->start_index >= CXL_FEATURE_MAX) {
+        get_feats_in->start_index > CXL_FEATURE_MAX) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
-- 
2.43.0


